import 'dart:io';

class Product{
  String name;
  double price;
  int quantity;

  Product(this.name, this.price, this.quantity);
}

void main() {
  List<Product> inventory = [];

  while (true) {
    print("==========================");
    print("     Inventory System     ");
    print("==========================");
    print("1. Add Product");
    print("2. View Products");
    print("3. Sell Product");
    print("4. Exit");
    stdout.write("\nEnter your choice: ");
    

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        addProduct(inventory);
        break;

      case '2':
        viewProducts(inventory);
        break;

      case '3':
        sellProduct(inventory);
        break;

      case '4':
        print("Exiting program...");
        return;

      default:
        print("Invalid choice. Please try again.");
    }
  }
}

void addProduct(List<Product> inventory){
  stdout.write("Enter product name: ");
  String? name = stdin.readLineSync();
  stdout.write("Enter price: ");
  double? price = double.parse(stdin.readLineSync()!);
  stdout.write("Enter quantity: ");
  int? quantity = int.parse(stdin.readLineSync()!);

  inventory.add(Product(name!, price, quantity));
  print("\nProduct added successfully!\n");
}

void viewProducts(List<Product> inventory){
  if (inventory.isEmpty) {
    print("No products available\n");
    return;
  }
  print("======================================================");
  print("                   Inventory System                   ");
  print("======================================================");
  print("|     Product     |     Price     |     Quantity     |");
  print("======================================================");
  for (var product in inventory) {
    print(
      "   ${product.name.padRight(20)}"
      "${product.price.toStringAsFixed(2).padRight(20)}"
      "${product.quantity.toString()}"
    );
  }
  print("");
}

void sellProduct(List<Product> inventory) {
  if (inventory.isEmpty) {
    print("No products available\n");
    return;
  }

  List<Map<String, dynamic>> cart = [];
  double totalSales = 0.0;

  while (true) {
    // Show available products
    print("\nAvailable Products:");
    for (int i = 0; i < inventory.length; i++) {
      print("${i + 1}. ${inventory[i].name} "
          "(Price: ${inventory[i].price.toStringAsFixed(2)}, "
          "Stock: ${inventory[i].quantity})");
    }

    stdout.write("\nEnter product number to sell: ");
    int productChoice = int.parse(stdin.readLineSync()!);
    int index = productChoice - 1;

    if (index < 0 || index >= inventory.length) {
      print("Invalid product selection.\n");
      continue;
    }

    stdout.write("Enter quantity to sell: ");
    int sellQuantity = int.parse(stdin.readLineSync()!);

    if (sellQuantity <= 0 ||
        sellQuantity > inventory[index].quantity) {
      print("Invalid quantity or insufficient stock.\n");
      continue;
    }

    double amount = inventory[index].price * sellQuantity;

    cart.add({
      "index": index,
      "name": inventory[index].name,
      "price": inventory[index].price,
      "quantity": sellQuantity,
      "amount": amount
    });

    totalSales += amount;

    // ===== DISPLAY RECEIPT =====
    print("\n===================================================================");
    print("|     Product     |     Price     |   Quantity   |     Amount     |");
    print("===================================================================");

    for (var item in cart) {
      print(
        "  ${item['name'].toString().padRight(20)}"
        "${item['price'].toStringAsFixed(2).padRight(19)}"
        "${item['quantity'].toString().padRight(13)}"
        "${item['amount'].toStringAsFixed(2)}"
      );
    }

    print("-------------------------------------------------------------------");
    print("                                     Total Sales:     ${totalSales.toStringAsFixed(2)}");

    // Ask confirmation
    if (cart.length == 1) {
      stdout.write("\nProceed to Sell Product? (Yes/No): ");
    } else {
      stdout.write("\nProceed to Sell Products? (Yes/No): ");
    }

    String? confirm = stdin.readLineSync();

    if (confirm!.toLowerCase() == "yes") {
      // Deduct stock
      for (var item in cart) {
        int index = item["index"] as int;
        int quantity = item["quantity"] as int;

        inventory[index].quantity -= quantity;  
      }

      if (cart.length == 1) {
        print("\nProduct has been sold !!\n");
      } else {
        print("\nProducts have been sold !!\n");
      }
      break;
    } else {
      print("\nYou can add more products to sell.\n");
    }
  }
}