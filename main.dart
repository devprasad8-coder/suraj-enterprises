import 'package:flutter/material.dart';

void main() => runApp(const SurajApp());

const orange = Color(0xFFFF7A1A);
const navy = Color(0xFF142B4A);

class Product {
  final String name, category, emoji;
  final int price;
  Product(this.name, this.category, this.emoji, this.price);
}

final products = <Product>[
  Product('Aashirvaad Atta 1 kg', 'Groceries', '🌾', 65),
  Product('Fortune Sunflower Oil 1 L', 'Groceries', '🛢️', 145),
  Product('Toor Dal 1 kg', 'Groceries', '🫘', 120),
  Product('Parle-G Biscuits', 'Packaged Snacks', '🍪', 10),
  Product('Classic Potato Chips', 'Packaged Snacks', '🍟', 20),
  Product('Chocolate Bar', 'Packaged Snacks', '🍫', 30),
  Product('Aloe Vera Face Gel', 'Beauty Products', '🧴', 99),
  Product('Herbal Shampoo', 'Beauty Products', '🫧', 120),
  Product('Lip Balm', 'Beauty Products', '💄', 55),
  Product('Classmate Notebook', 'Stationery', '📓', 45),
  Product('Blue Ball Pen', 'Stationery', '🖊️', 10),
  Product('Pencil & Eraser Set', 'Stationery', '✏️', 25),
];

class SurajApp extends StatelessWidget {
  const SurajApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Suraj Enterprises',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: orange),
      scaffoldBackgroundColor: const Color(0xFFF7F8FA), useMaterial3: true),
    home: const ShopHome(),
  );
}

class ShopHome extends StatefulWidget {
  const ShopHome({super.key});
  @override
  State<ShopHome> createState() => _ShopHomeState();
}

class _ShopHomeState extends State<ShopHome> {
  String category = 'All';
  final cart = <Product, int>{};
  final search = TextEditingController();
  final categories = ['All', 'Groceries', 'Packaged Snacks', 'Beauty Products', 'Stationery'];

  int get total => cart.entries.fold(0, (sum, e) => sum + e.key.price * e.value);
  int get count => cart.values.fold(0, (sum, v) => sum + v);

  @override
  Widget build(BuildContext context) {
    final filtered = products.where((p) =>
      (category == 'All' || p.category == category) &&
      p.name.toLowerCase().contains(search.text.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: navy, foregroundColor: Colors.white,
        title: const Row(children: [
          Icon(Icons.storefront_rounded, color: orange, size: 30),
          SizedBox(width: 9),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Suraj Enterprises', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            Text('Shop Smart • Live Better', style: TextStyle(fontSize: 11, color: Colors.white70)),
          ])
        ]),
        actions: [IconButton(onPressed: _showCart, icon: Badge(label: Text('$count'), child: const Icon(Icons.shopping_cart_outlined)))],
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(gradient: const LinearGradient(colors: [navy, Color(0xFF315783)]),
            borderRadius: BorderRadius.circular(18)),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Your neighbourhood store,', style: TextStyle(color: Colors.white70, fontSize: 15)),
            Text('now online! 🛍️', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Groceries • Snacks • Beauty • Stationery', style: TextStyle(color: Colors.white)),
          ]),
        ),
        const SizedBox(height: 16),
        TextField(controller: search, onChanged: (_) => setState(() {}),
          decoration: InputDecoration(hintText: 'Search products…', prefixIcon: const Icon(Icons.search),
            filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none))),
        const SizedBox(height: 14),
        SizedBox(height: 42, child: ListView(scrollDirection: Axis.horizontal, children: categories.map((c) =>
          Padding(padding: const EdgeInsets.only(right: 8), child: ChoiceChip(label: Text(c), selected: category == c,
            selectedColor: orange.withOpacity(.2), onSelected: (_) => setState(() => category = c)))).toList())),
        const SizedBox(height: 12),
        const Text('Popular products', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: navy)),
        const SizedBox(height: 10),
        GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          itemCount: filtered.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: .72, crossAxisSpacing: 12, mainAxisSpacing: 12),
          itemBuilder: (context, i) {
            final p = filtered[i];
            return Card(color: Colors.white, elevation: 1, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(child: Center(child: Text(p.emoji, style: const TextStyle(fontSize: 48)))),
                Text(p.category, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 5),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('₹${p.price}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: navy)),
                  IconButton(onPressed: () => setState(() => cart[p] = (cart[p] ?? 0) + 1),
                    icon: const Icon(Icons.add_circle, color: orange, size: 30), padding: EdgeInsets.zero, constraints: const BoxConstraints())
                ])
              ])));
          }),
        const SizedBox(height: 20),
        const Center(child: Text('Local delivery • Shop pickup • COD / UPI', style: TextStyle(color: Colors.black54))),
      ]),
      bottomNavigationBar: count == 0 ? null : SafeArea(child: Padding(padding: const EdgeInsets.all(12),
        child: FilledButton(style: FilledButton.styleFrom(backgroundColor: orange, padding: const EdgeInsets.all(15)),
          onPressed: _showCart, child: Text('View Cart ($count items) • ₹$total', style: const TextStyle(fontWeight: FontWeight.bold))))),
    );
  }

  void _showCart() {
    showModalBottomSheet(context: context, isScrollControlled: true, builder: (ctx) => StatefulBuilder(builder: (ctx, updateSheet) {
      return SafeArea(child: Padding(padding: const EdgeInsets.all(18), child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('Your Cart', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        if (cart.isEmpty) const Padding(padding: EdgeInsets.all(20), child: Text('Your cart is empty.')),
        ...cart.entries.map((e) => ListTile(title: Text(e.key.name), subtitle: Text('₹${e.key.price} × ${e.value}'),
          trailing: IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () {
            setState(() { if (e.value <= 1) { cart.remove(e.key); } else { cart[e.key] = e.value - 1; } });
            updateSheet(() {});
          }))),
        if (cart.isNotEmpty) Text('Total: ₹$total', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        if (cart.isNotEmpty) SizedBox(width: double.infinity, child: FilledButton(
          style: FilledButton.styleFrom(backgroundColor: orange),
          onPressed: () { Navigator.pop(ctx); _checkout(); },
          child: const Text('Continue to Checkout')))
      ])));
    }));
  }

  void _checkout() {
    final name = TextEditingController(), phone = TextEditingController(), address = TextEditingController();
    String fulfilment = 'Home delivery', payment = 'Cash on Delivery';
    showDialog(context: context, builder: (ctx) => StatefulBuilder(builder: (ctx, update) => AlertDialog(
      title: const Text('Checkout'),
      content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: name, decoration: const InputDecoration(labelText: 'Customer name')),
        TextField(controller: phone, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Phone number')),
        TextField(controller: address, decoration: const InputDecoration(labelText: 'Address / pickup note')),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(value: fulfilment, decoration: const InputDecoration(labelText: 'Fulfilment'),
          items: ['Home delivery', 'Shop pickup'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
          onChanged: (v) => update(() => fulfilment = v!)),
        DropdownButtonFormField<String>(value: payment, decoration: const InputDecoration(labelText: 'Payment'),
          items: ['Cash on Delivery', 'UPI (pay directly)'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
          onChanged: (v) => update(() => payment = v!)),
      ])),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
        FilledButton(onPressed: () {
          if (name.text.trim().isEmpty || phone.text.trim().isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter name and phone number.')));
            return;
          }
          Navigator.pop(ctx);
          showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Order request ready'),
            content: Text('Thank you ${name.text}! This prototype does not yet transmit orders. Connect a backend/WhatsApp number to receive real orders.\\n\\nFulfilment: $fulfilment\\nPayment: $payment\\nTotal: ₹$total'),
            actions: [TextButton(onPressed: () { Navigator.pop(context); setState(() => cart.clear()); }, child: const Text('Done'))]));
        }, child: const Text('Place order'))
      ],
    )));
  }
}
