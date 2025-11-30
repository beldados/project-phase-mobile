import 'dart:io';

class Product {
  String _name;
  String _description;
  double _price;

  Product(this._name, this._description, this._price);

  String get name => _name;
  String get description => _description;
  double get price => _price;

  set name(String newName) {
    if (newName.isNotEmpty) {
      _name = newName;
    }
  }

  set description(String newDescription) {
    if (newDescription.isNotEmpty) {
      _description = newDescription;
    }
  }

  set price(double newPrice) {
    if (newPrice > 0) {
      _price = newPrice;
    }
  }

  void display() {
    print("  Name: $_name");
    print("  Description: $_description");
    print("  Price: \$${_price.toStringAsFixed(2)}");
  }
}

class ProductManager {
  final List<Product> _products = [];

  void addProduct(Product product) {
    _products.add(product);
    print("\n✅ Product '${product.name}' added successfully!");
  }

  void viewAllProducts() {
    if (_products.isEmpty) {
      print("\nℹ️ No products available.");
      return;
    }

    print("\n--- All Products ---");
    for (int i = 0; i < _products.length; i++) {
      print("Product ID: ${i + 1}");
      _products[i].display();
      print("--------------------");
    }
  }

  void viewSingleProduct(int id) {
    int index = id - 1;
    if (index < 0 || index >= _products.length) {
      print("\n❌ Error: Invalid Product ID.");
    } else {
      print("\n--- Product Details (ID: $id) ---");
      _products[index].display();
      print("------------------------------");
    }
  }

  void editProduct(
    int id,
    String newName,
    String newDescription,
    double newPrice,
  ) {
    int index = id - 1;
    if (index < 0 || index >= _products.length) {
      print("\n❌ Error: Invalid Product ID. Cannot edit.");
    } else {
      _products[index].name = newName;
      _products[index].description = newDescription;
      _products[index].price = newPrice;
      print("\n✅ Product ID $id updated successfully!");
    }
  }

  void deleteProduct(int id) {
    int index = id - 1;
    if (index < 0 || index >= _products.length) {
      print("\n❌ Error: Invalid Product ID. Cannot delete.");
    } else {
      String removedProductName = _products[index].name;
      _products.removeAt(index);
      print("\n✅ Product '$removedProductName' deleted successfully!");
    }
  }
}

void main() {
  final manager = ProductManager();

  while (true) {
    print("\n===== eCommerce Command-Line App =====");
    print("1. Add a new product");
    print("2. View all products");
    print("3. View a single product");
    print("4. Edit a product");
    print("5. Delete a product");
    print("6. Exit");
    print("====================================");
    stdout.write("Enter your choice: ");

    String? choice = stdin.readLineSync();

    switch (choice) {
      // bin/product_2.dart

      // ... inside the main function's switch statement ...

      case '1':
        stdout.write("Enter product name: ");
        String name = stdin.readLineSync()!;
        if (name.isEmpty) {
          print("\n❌ Error: Product name cannot be empty.");
          continue; // Skips the rest and restarts the loop
        }

        stdout.write("Enter product description: ");
        String description = stdin.readLineSync()!;
        if (description.isEmpty) {
          print("\n❌ Error: Product description cannot be empty.");
          continue; // Skips the rest and restarts the loop
        }

        stdout.write("Enter product price: ");
        double? price = double.tryParse(stdin.readLineSync()!);

        if (price == null || price <= 0) {
          print("\n❌ Invalid price. Please enter a positive number.");
          continue;
        }

        manager.addProduct(Product(name, description, price));
        break;
      case '2':
        manager.viewAllProducts();
        break;
      case '3':
        stdout.write("Enter the Product ID to view: ");
        int? id = int.tryParse(stdin.readLineSync()!);
        if (id == null) {
          print("\n❌ Invalid ID. Please enter a number.");
        } else {
          manager.viewSingleProduct(id);
        }
        break;
      case '4':
        stdout.write("Enter the Product ID to edit: ");
        int? id = int.tryParse(stdin.readLineSync()!);
        if (id == null) {
          print("\n❌ Invalid ID. Please enter a number.");
          continue;
        }

        stdout.write("Enter new product name: ");
        String newName = stdin.readLineSync()!;
        stdout.write("Enter new product description: ");
        String newDescription = stdin.readLineSync()!;
        stdout.write("Enter new product price: ");
        double? newPrice = double.tryParse(stdin.readLineSync()!);

        if (newPrice == null || newPrice <= 0) {
          print("\n❌ Invalid price. Please enter a positive number.");
          continue;
        }

        manager.editProduct(id, newName, newDescription, newPrice);
        break;
      case '5':
        stdout.write("Enter the Product ID to delete: ");
        int? id = int.tryParse(stdin.readLineSync()!);
        if (id == null) {
          print("\n❌ Invalid ID. Please enter a number.");
        } else {
          manager.deleteProduct(id);
        }
        break;
      case '6':
        print("Exiting application. Goodbye!");
        return;
      default:
        print("\n❌ Invalid choice. Please enter a number between 1 and 6.");
    }
  }
}
