import 'package:flutter/material.dart';
import 'package:prac5_state_management_monday/main.dart';
import 'package:provider/provider.dart';
import 'cart_provider.dart';
import 'package:prac5_state_management_monday/cart.dart';
import 'package:prac5_state_management_monday/item.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('cart'),
      ),
      body: const Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CartListWidget(),
        ],
      ),
    );
  }
}

class CartListWidget extends StatefulWidget {
  const CartListWidget({super.key});

  @override
  State<CartListWidget> createState() => _CartListWidgetState();
}

class _CartListWidgetState extends State<CartListWidget> {
  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(builder: (context, cart, child){
      return cart.itemList.isNotEmpty ?
          ListView.separated(
            padding: EdgeInsets.all(8.0),
              scrollDirection: Axis.vertical,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index){
              return CartItem(index: index, item: cart.itemList[index]);
              },
              separatorBuilder: (BuildContext context, int index) => Divider(),
              itemCount: cart.itemList.length)
      :const Center(child: Text('Cart is Empty'),);
    } );
  }
}

class CartItem extends StatelessWidget {
  final int index;
  final Item item;
  const CartItem({super.key, required this.index, required this.item});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('$item'),
        Expanded(child: SizedBox()),
        Consumer<CartProvider>(builder : (context, cart, child){
          return TextButton(
              onPressed: (){
                cart.remove(item);
                ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$item Removed from cart'))
                );
              },
              child: Text('Remove'));
        })
      ]
    );
  }
}

