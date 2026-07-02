import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'models/cart_model.dart';

class CartFirebaseService  {

  FirebaseFirestore firestore = FirebaseFirestore.instance;
  Future<void> addToCart(CartModel item)async{
    //Reference للمكان اللي هنخزن فيه المنتج
    DocumentReference <Map<String,dynamic>> docRef =
    firestore.collection("users") //هنروح للفايربيز عند الكولكشن اللي اسمه users
        .doc(FirebaseAuth.instance.currentUser!.uid) //هنروح للـ Document بتاع المستخدم اللي عامل Login دلوقتي
        .collection("cart") //هنروح ع الكولكشن اللي اسمها cart ولو مش موجودة هينشئها
        .doc(item.id.toString());//هنعمل Document اسمه برقم المنتج.

        DocumentSnapshot <Map<String,dynamic>> snapshot =await docRef.get();

        if(snapshot.exists){

          //البيانات الموجودة داخل الـ Document
          final data = snapshot.data()!;
          await docRef.update(
            {
              "quantity" : data["quantity"] + 1,
            }
          );
        }
        else
          {

            await docRef.set(item.toJson());
          }
  }
  Future<List<CartModel>> getCart()async{
    QuerySnapshot <Map<String,dynamic>> snapshot =
    await firestore.collection("users")
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection("cart")
        .get();
    List<CartModel> cartItems = [];
    for(var doc in snapshot.docs){
      cartItems.add(
        CartModel.fromJson(doc.data())
      );
    }
    return cartItems;
  }
  Future<void> removeFromCart(CartModel item)async{
    await firestore.collection("users")
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection("cart")
        .doc(item.id.toString())
        .delete();
  }
  Future<void> increaseQuantity(CartModel item)async{
    DocumentReference <Map<String,dynamic>> docRef =
    firestore.collection("users") //هنروح للفايربيز عند الكولكشن اللي اسمه users
        .doc(FirebaseAuth.instance.currentUser!.uid) //هنروح للـ Document بتاع المستخدم اللي عامل Login دلوقتي
        .collection("cart") //هنروح ع الكولكشن اللي اسمها cart ولو مش موجودة هينشئها
        .doc(item.id.toString());//هنعمل Document اسمه برقم المنتج.

    DocumentSnapshot <Map<String,dynamic>> snapshot =await docRef.get();

      //البيانات الموجودة داخل الـ Document
      final data = snapshot.data()!;
      await docRef.update(
          {
            "quantity" : data["quantity"] + 1,
          }
      );


  }
  Future<void> decreaseQuantity(CartModel item)async{
    DocumentReference <Map<String,dynamic>> docRef =
    firestore.collection("users") //هنروح للفايربيز عند الكولكشن اللي اسمه users
        .doc(FirebaseAuth.instance.currentUser!.uid) //هنروح للـ Document بتاع المستخدم اللي عامل Login دلوقتي
        .collection("cart") //هنروح ع الكولكشن اللي اسمها cart ولو مش موجودة هينشئها
        .doc(item.id.toString());//هنعمل Document اسمه برقم المنتج.

    DocumentSnapshot <Map<String,dynamic>> snapshot =await docRef.get();
    final data = snapshot.data()!;
    if(data["quantity"] > 1){

      //البيانات الموجودة داخل الـ Document
      await docRef.update(
          {
            "quantity" : data["quantity"] - 1,
          }
      );
    }
    else
    {

      // await docRef.delete();
      await removeFromCart(item);
    }
  }
  Future<void> clearCart()async{
    // ده بردو صح بس الطريقة التانية ككود أقل
    // DocumentReference <Map<String,dynamic>> docRef =
    // firestore.collection("users") //هنروح للفايربيز عند الكولكشن اللي اسمه users
    //     .doc(FirebaseAuth.instance.currentUser!.uid) //هنروح للـ Document بتاع المستخدم اللي عامل Login دلوقتي
    //     .collection("cart") //هنروح ع الكولكشن اللي اسمها cart ولو مش موجودة هينشئها
    //     .doc(item.id.toString());//هنعمل Document اسمه برقم المنتج
    //
    // QuerySnapshot <Map<String,dynamic>> snapshot =
    // await firestore.collection("users")
    //     .doc(FirebaseAuth.instance.currentUser!.uid)
    //     .collection("cart")
    //     .get();
    // for (var doc in snapshot.docs) {
    //   DocumentReference<Map<String, dynamic>> docRef = doc.reference;
    //   await docRef.delete();
    // }


    QuerySnapshot <Map<String,dynamic>> snapshot =
    await firestore.collection("users")
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .collection("cart")
        .get();
    for(var doc in snapshot.docs){
      await doc.reference.delete();//الـ Reference بتاع المنتج ده
    }

  }

  double calculateTotal(List<CartModel> cartItems){
    double total = 0;
    for(var item in cartItems){
      total += (item.price * item.quantity);
    }
    return total;
  }

}