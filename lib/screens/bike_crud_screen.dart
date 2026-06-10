import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:http/http.dart' as http;
import '../models/bike_model.dart';
import '../services/notification_service.dart';

class BikeCrudScreen extends StatefulWidget {
  const BikeCrudScreen({super.key});

  @override
  State<BikeCrudScreen> createState() => _BikeCrudScreenState();
}

class _BikeCrudScreenState extends State<BikeCrudScreen> {
  // Using JSONPlaceholder - highly stable "original" testing API
  final String baseUrl = "https://jsonplaceholder.typicode.com/posts";

  List<Bike> bikes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchBikes();
  }

  Future<void> fetchBikes() async {
    if (!mounted) return;
    setState(() => isLoading = true);
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        if (mounted) {
          setState(() {
            // We'll take first 10 items and map them to Bike models
            bikes = data.take(10).map((item) => Bike.fromJson(item)).toList();
            isLoading = false;
          });
        }
      } else {
        throw Exception("Failed to load: ${response.statusCode}");
      }
    } catch (e) {
      if (mounted) {
        setState(() => isLoading = false);
        _showError("Fetch Failed: $e");
      }
    }
  }

  Future<void> addBike(String name, String price) async {
    try {

      final tempBike = Bike(id: 1, name: name, price: price);
      
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {"Content-Type": "application/json"},
        body: json.encode(tempBike.toJson()),
      );
      
      if (response.statusCode == 201) {

        final newBike = Bike.create(
          id: 101, 
          name: name,
          price: price,
        );
        if (mounted) {
          setState(() {
            bikes.insert(0, newBike); // Add to top
          });
          _showSnackBar("Bike Added Successfully");
          
          NotificationService.showLocalNotification(
            title: "New Bike Added",
            body: "The bike '$name' has been successfully added to the system.",
          );
        }
      }
    } catch (e) {
      _showError("Add Failed: $e");
    }
  }

  Future<void> updateBike(int id, String name, String price, int index) async {
    try {
      final updatedModel = Bike.create(id: id, name: name, price: price);
      
      final response = await http.put(
        Uri.parse("$baseUrl/$id"),
        headers: {"Content-Type": "application/json"},
        body: json.encode(updatedModel.toJson()),
      );
      
      if (response.statusCode == 200) {
        if (mounted) {
          setState(() {
            bikes[index] = updatedModel;
          });
          _showSnackBar("Bike Updated");
        }
      }
    } catch (e) {
      _showError("Update Failed: $e");
    }
  }

  Future<void> deleteBike(int id, int index) async {
    try {
      final response = await http.delete(Uri.parse("$baseUrl/$id"));
      if (response.statusCode == 200) {
        if (mounted) {
          setState(() {
            bikes.removeAt(index);
          });
          _showSnackBar("Bike Deleted");
        }
      }
    } catch (e) {
      _showError("Delete Failed: $e");
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void showBikeDialog({int index = -1}) {
    final nameController = TextEditingController();
    final priceController = TextEditingController();

    if (index != -1) {
      nameController.text = bikes[index].name;
      priceController.text = bikes[index].price;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(index == -1 ? "Add New Bike" : "Edit Bike Details"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Bike Name"),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: priceController,
                decoration: const InputDecoration(labelText: "Price"),
                keyboardType: TextInputType.number,
              )
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isEmpty) return;
                Navigator.pop(context);
                if (index == -1) {
                  addBike(nameController.text, priceController.text);
                } else {
                  updateBike(
                    bikes[index].id,
                    nameController.text,
                    priceController.text,
                    index,
                  );
                }
              },
              child: Text(index == -1 ? "Add" : "Update"),
            )
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bike Management"),
        actions: [
          IconButton(
            onPressed: fetchBikes,
            icon: const Icon(Icons.refresh),
          )
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : bikes.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.asset(
                        "assets/animations/gaali.json",
                        height: 200,
                        errorBuilder: (context, e, s) => const Icon(Icons.motorcycle, size: 100),
                      ),
                      const Text("No bikes found"),
                      TextButton(onPressed: fetchBikes, child: const Text("Refresh"))
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(15),
                  itemCount: bikes.length,
                  itemBuilder: (_, index) {
                    final bike = bikes[index];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(bike.name.isNotEmpty ? bike.name[0] : "?"),
                        ),
                        title: Text(bike.name),
                        subtitle: Text("Price: ₹${bike.price}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => showBikeDialog(index: index),
                              icon: const Icon(Icons.edit, color: Colors.blue),
                            ),
                            IconButton(
                              onPressed: () => deleteBike(bike.id, index),
                              icon: const Icon(Icons.delete, color: Colors.red),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showBikeDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
