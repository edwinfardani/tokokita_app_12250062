import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/produk.dart';

class ApiServices {
  // Untuk emulator/device
  // Android Emulator: gunakan 10.0.2.2
  // iOS Simulator: gunakan localhost atau 127.0.0.1
  // Device fisik: gunakan IP komputer Anda
  // final String baseUrl = "http://10.0.2.2:8000/api"; // Android Emulator
  final String baseUrl = "http://127.0.0.1:8000/api"; // iOS Simulator/Web
  // final String baseUrl = "http://192.168.1.100:8000/api"; // Device fisik (ganti dengan IP komputer Anda)

  // Method untuk mengambil semua produk
  Future<List<Produk>> fetchProduk() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/produk'));

      print("GET Status: ${response.statusCode}");
      print("GET Response: ${response.body}");

      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);
        return data.map((item) => Produk.fromJson(item)).toList();
      } else {
        throw Exception("Gagal memuat produk. Status: ${response.statusCode}");
      }
    } catch (e) {
      print('Error fetch produk: $e');
      throw Exception("Terjadi kesalahan: $e");
    }
  }

  // Method untuk menambahkan produk baru
  Future<bool> addProduk(Map<String, dynamic> data) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/produk'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );

      print("POST Status: ${response.statusCode}");
      print("POST Response: ${response.body}");

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      print('Error add produk: $e');
      return false;
    }
  }

  // Method untuk update produk
  Future<bool> updateProduk(Produk produk) async {
    try {
      print("Updating produk ID: ${produk.id}");
      print("Data: ${produk.toJson()}");

      final response = await http.put(
        Uri.parse('$baseUrl/produk/${produk.id}'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'kode_produk': produk.kodeProduk,
          'nama_produk': produk.namaProduk,
          'harga': produk.harga,
        }),
      );

      print("PUT Status: ${response.statusCode}");
      print("PUT Response: ${response.body}");

      return response.statusCode == 200;
    } catch (e) {
      print('Error update produk: $e');
      return false;
    }
  }

  // Method untuk delete produk
  Future<bool> deleteProduk(int id) async {
    try {
      print("Deleting produk ID: $id");

      final response = await http.delete(Uri.parse('$baseUrl/produk/$id'));

      print("DELETE Status: ${response.statusCode}");
      print("DELETE Response: ${response.body}");

      return response.statusCode == 200;
    } catch (e) {
      print('Error delete produk: $e');
      return false;
    }
  }

  // Method untuk mendapatkan detail produk (optional)
  Future<Produk?> getProdukById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/produk/$id'));

      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        return Produk.fromJson(data);
      }
      return null;
    } catch (e) {
      print('Error get produk by id: $e');
      return null;
    }
  }
}
