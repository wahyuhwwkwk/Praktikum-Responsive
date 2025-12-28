import 'package:flutter/material.dart';

void main() {
  runApp(const Praktikum25MiniProject());
}

/// ===============================
/// DATA GLOBAL (CRUD ASLI)
/// ===============================
List<Map<String, String>> customers = [];
List<Map<String, String>> products = [];
List<Map<String, String>> orders = [];

/// ===============================
/// ROOT APP
/// ===============================
class Praktikum25MiniProject extends StatelessWidget {
  const Praktikum25MiniProject({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

/// ===============================
/// HOME / MENU
/// ===============================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mini Project"),
        backgroundColor: Colors.red,
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          menuCard(
            context,
            title: "Dashboard",
            icon: Icons.dashboard,
            color: Colors.blue,
            page: const DashboardPage(),
          ),
          menuCard(
            context,
            title: "Products",
            icon: Icons.shopping_bag,
            color: Colors.green,
            page: const ProductsPage(),
          ),
          menuCard(
            context,
            title: "Orders",
            icon: Icons.shopping_cart,
            color: Colors.orange,
            page: const OrdersPage(),
          ),
          menuCard(
            context,
            title: "Customers",
            icon: Icons.people,
            color: Colors.purple,
            page: const CustomersPage(),
          ),
        ],
      ),
    );
  }

  Widget menuCard(BuildContext context,
      {required String title,
      required IconData icon,
      required Color color,
      required Widget page}) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => page),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}

/// ===============================
/// DASHBOARD
/// ===============================
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            dashCard("Products", products.length, Colors.green),
            dashCard("Orders", orders.length, Colors.orange),
            dashCard("Customers", customers.length, Colors.purple),
          ],
        ),
      ),
    );
  }

  Widget dashCard(String title, int value, Color color) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.bar_chart, color: color),
        title: Text(title),
        trailing: Text(
          value.toString(),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

/// ===============================
/// CUSTOMERS CRUD
/// ===============================
class CustomersPage extends StatefulWidget {
  const CustomersPage({super.key});

  @override
  State<CustomersPage> createState() => _CustomersPageState();
}

class _CustomersPageState extends State<CustomersPage> {
  void addCustomer() {
    final name = TextEditingController();
    final email = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Tambah Customer"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: name, decoration: const InputDecoration(labelText: "Nama")),
            TextField(controller: email, decoration: const InputDecoration(labelText: "Email")),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              if (name.text.isNotEmpty && email.text.isNotEmpty) {
                setState(() {
                  customers.add({"name": name.text, "email": email.text});
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Simpan"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Customers"), backgroundColor: Colors.purple),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple,
        onPressed: addCustomer,
        child: const Icon(Icons.add),
      ),
      body: customers.isEmpty
          ? const Center(child: Text("Belum ada data customer"))
          : ListView.builder(
              itemCount: customers.length,
              itemBuilder: (_, i) => Card(
                child: ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(customers[i]['name']!),
                  subtitle: Text(customers[i]['email']!),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      setState(() {
                        customers.removeAt(i);
                      });
                    },
                  ),
                ),
              ),
            ),
    );
  }
}

/// ===============================
/// PRODUCTS CRUD
/// ===============================
class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  void addProduct() {
    final name = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Tambah Product"),
        content: TextField(controller: name, decoration: const InputDecoration(labelText: "Nama Produk")),
        actions: [
          ElevatedButton(
            onPressed: () {
              if (name.text.isNotEmpty) {
                setState(() {
                  products.add({"name": name.text});
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Simpan"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Products"), backgroundColor: Colors.green),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: addProduct,
        child: const Icon(Icons.add),
      ),
      body: products.isEmpty
          ? const Center(child: Text("Belum ada produk"))
          : ListView.builder(
              itemCount: products.length,
              itemBuilder: (_, i) => ListTile(
                title: Text(products[i]['name']!),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    setState(() {
                      products.removeAt(i);
                    });
                  },
                ),
              ),
            ),
    );
  }
}

/// ===============================
/// ORDERS CRUD
/// ===============================
class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  void addOrder() {
    setState(() {
      orders.add({"order": "Order #${orders.length + 1}"});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Orders"), backgroundColor: Colors.orange),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: addOrder,
        child: const Icon(Icons.add),
      ),
      body: orders.isEmpty
          ? const Center(child: Text("Belum ada order"))
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (_, i) => ListTile(
                leading: const Icon(Icons.shopping_cart),
                title: Text(orders[i]['order']!),
              ),
            ),
    );
  }
}
