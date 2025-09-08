import 'package:flutter/material.dart';

import 'shoe.dart';

class Cart extends ChangeNotifier {
  //list of shoes for sale
  List<Shoe> shoeShop = [
    Shoe(
      name: 'Travis Scott low 1',
      price: '234',
      imagePath: 'lib/images/travis-brown.jpg',
      description:
          'Travis Scott—hip-hop artist, record label founder, and Houston, Texas native—continues to remix the AJ1 Low',
    ),
    Shoe(
      name: 'NIKE DUNCK',
      price: '234',
      imagePath: 'lib/images/nike-shoes6.jpg',
      description: 'the Best Shoes of all time',
    ),
    Shoe(
      name: 'Air Jordan 1',
      price: '234',
      imagePath: 'lib/images/nike.shose9.jpg',
      description: 'The Air Jordan 1 Retro High remakes the classic sneaker',
    ),
    Shoe(
      name: 'Travis Scott 3',
      price: '234',
      imagePath: 'lib/images/nike.shose7.jpg',
      description: 'the Best Shoes of all time',
    ),
  ];

  //list of items in user chart
  List<Shoe> userCart = [];

  //list of shoes for sale
  List<Shoe> getShoeList() {
    return shoeShop;
  }

  // get Cart
  List<Shoe> getUserCart() {
    return userCart;
  }

  //add items to cart
  void addItemToCart(Shoe shoe) {
    userCart.add(shoe);
    notifyListeners();
  }

  //remove items for cart
  void removeItemFromCart(Shoe shoe) {
    userCart.remove(shoe);
    notifyListeners();
  }
}
