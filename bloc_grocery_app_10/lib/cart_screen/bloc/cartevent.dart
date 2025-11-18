abstract class Cartevent {}

class CartInitialEvent extends Cartevent {}

class CartInitialSucessEvent extends Cartevent {}

class CartItemRemovedEvent extends Cartevent {
  final String id; // pass id instead of whole item

  CartItemRemovedEvent({required this.id});
}
