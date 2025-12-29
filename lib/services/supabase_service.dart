import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  // =============================
  //  SETUP SUPABASE
  // =============================
  static const String supabaseUrl =
      'https://axlnnwbikymewrfwxkli.supabase.co';

  static const String supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImF4bG5ud2Jpa3ltZXdyZnd4a2xpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQyNjI4MzUsImV4cCI6MjA3OTgzODgzNX0.N8CcGh9KOY2hiblfvgpwPilqZAJER7uW-oFrfXGNO7w';

  static SupabaseClient get client => Supabase.instance.client;

  // =============================
  //  INITIALIZE
  // =============================
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }

  // =============================
  //  AUTH
  // =============================
  static Future<AuthResponse> signUp(
      String email, String password) async {
    return await client.auth.signUp(
      email: email,
      password: password,
    );
  }

  static Future<AuthResponse> signIn(
      String email, String password) async {
    return await client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  static Future<void> signOut() async {
    await client.auth.signOut();
  }

  static User? getCurrentUser() {
    return client.auth.currentUser;
  }

  static Stream<AuthState> authStateChanges() {
    return client.auth.onAuthStateChange;
  }

  // =============================
  //  PRODUCTS
  // =============================
  static Future<List<Map<String, dynamic>>> getProducts() async {
    try {
      final response = await client.from('products').select();
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('❌ Error fetching products: $e');
      return [];
    }
  }

  static Future<Map<String, dynamic>?> getProductById(String id) async {
    try {
      final response = await client
          .from('products')
          .select()
          .eq('id', id)
          .single();
      return response;
    } catch (e) {
      print('❌ Error fetching product: $e');
      return null;
    }
  }

  // =============================
  //  STORAGE - PRODUCT IMAGE ✅ (INI YANG KAMU BUTUHKAN)
  // =============================
  static String getProductImageUrl(String imageName) {
    if (imageName.isEmpty) return '';

    return client.storage
        .from('product-images') // NAMA BUCKET
        .getPublicUrl(imageName);
  }

  // =============================
  //  CART
  // =============================
  static Future<void> addToCart(
      String userId, String productId, int quantity) async {
    try {
      await client.from('cart_items').insert({
        'user_id': userId,
        'product_id': productId,
        'quantity': quantity,
      });
    } catch (e) {
      print('❌ Error adding to cart: $e');
    }
  }

  static Future<List<Map<String, dynamic>>> getCart(
      String userId) async {
    try {
      final response = await client
          .from('cart_items')
          .select()
          .eq('user_id', userId);

      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('❌ Error fetching cart: $e');
      return [];
    }
  }

  static Future<void> removeFromCart(String cartItemId) async {
    try {
      await client
          .from('cart_items')
          .delete()
          .eq('id', cartItemId);
    } catch (e) {
      print('❌ Error removing cart item: $e');
    }
  }

  static Future<void> clearCart(String userId) async {
    try {
      await client
          .from('cart_items')
          .delete()
          .eq('user_id', userId);
    } catch (e) {
      print('❌ Error clearing cart: $e');
    }
  }

  // =============================
  //  USER PROFILE
  // =============================
  static Future<Map<String, dynamic>?> getUserProfile() async {
    try {
      final userId = client.auth.currentUser?.id;
      if (userId == null) return null;

      final response = await client
          .from('users')
          .select()
          .eq('auth_id', userId)
          .single();

      return response;
    } catch (e) {
      print('❌ Error fetching user profile: $e');
      return null;
    }
  }

  static Future<void> createUserProfile(
      String userId, String email, String name) async {
    try {
      await client.from('users').insert({
        'auth_id': userId,
        'email': email,
        'name': name,
      });
      print('✅ User profile created');
    } catch (e) {
      print('❌ Error creating user profile: $e');
      rethrow;
    }
  }

  static Future<void> updateUserProfile({
    required String name,
    String? phone,
    String? address,
    String? city,
    String? profileImage,
  }) async {
    try {
      final userId = client.auth.currentUser?.id;
      if (userId == null) throw Exception('User belum login');

      await client.from('users').update({
        'name': name,
        'phone': phone,
        'address': address,
        'city': city,
        'profile_image': profileImage,
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('auth_id', userId);

      print('✅ Profile updated');
    } catch (e) {
      print('❌ Error updating profile: $e');
      rethrow;
    }
  }
}
