import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../models/product_model.dart';

class DiscoverView extends StatefulWidget {
  const DiscoverView({Key? key}) : super(key: key);

  @override
  State<DiscoverView> createState() => _DiscoverViewState();
}

class _DiscoverViewState extends State<DiscoverView> {
  final List<Product> _products = [
    Product(
      id: 1,
      title: "Suyolu Pırlanta Kolye",
      subtitle: "Sonsuz Parıltı Tasarımı",
      description: "Boynunuzda adeta bir ışık seli gibi parıldayan, lüks su yolu model kolye.",
      price: 6800.0,
      specifications: ["Beyaz Altın", "Özel Seri", "Sertifikalı"],
      imageUrl: "https://encrypted-tbn1.gstatic.com/shopping?q=tbn:ANd9GcS1DLqjHPynLQD0nOS6Mw5-pwV6rWi2ZQq8ihcnv9s3Jt_n4CBzq6Ux6ML42JzVndBi-8M3tNASHp5wv0n2nqLp12usn0kSOJ2Fm8jRsEc3zOJPjzZubKj2Hw",
    ),
    Product(
      id: 2,
      title: "Pembe Baget Pırlanta Yüzük",
      subtitle: "Zarif Klasik Tasarım",
      description: "Özel anlarınızı ölümsüzleştirecek, göz alıcı netlikte klasik pembe altın baget yüzük.",
      price: 4500.0,
      specifications: ["Pembe Altın", "0.30 ct", "Garantili"],
      imageUrl: "https://images.unsplash.com/photo-1603561591411-07134e71a2a9?w=500&q=80",
    ),
    Product(
      id: 3,
      title: "Aylı Kolye",
      subtitle: "Modern ve Şık İşçilik",
      description: "Modern hatları, asil duruşu zarafetiyle boynunuzu saracak şıklıkta harika kolye.",
      price: 2990.0,
      specifications: ["Kolye", "Çift zincir", "Sertifikalı"],
      imageUrl: "https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=500&q=80",
    ),
    Product(
      id: 4,
      title: "Kalpli Küpe",
      subtitle: "Mavi Altın Küpe ",
      description: "Mavi kalplerin ışığı mükemmel yansıtan eşsiz bir küpe takımı.",
      price: 1250.0,
      specifications: ["Mavi Taş", "Alerji Yapmaz", "Günlük & Özel"],
      imageUrl: "https://images.unsplash.com/photo-1630019852942-f89202989a59?w=500&q=80",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined, color: AppColors.textPrimary),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Keşfet", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            const SizedBox(height: 4),
            const Text("Sana en çok yakışan tasarımı bul.", style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.surface,
                prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
                hintText: "Ürünlerde ara...",
                hintStyle: const TextStyle(color: AppColors.textSecondary),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("HEDİYE MAĞAZASI", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2, color: AppColors.textPrimary)),
                  Text("TAKICIATOLYESI.COM", style: TextStyle(color: Colors.blue, fontSize: 10, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                itemCount: _products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final product = _products[index];
                  return GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/detail', arguments: product),
                    child: Container(
                      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(12)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              decoration: const BoxDecoration(
                                color: AppColors.background,
                                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                              ),
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                child: Image.network(
                                  product.imageUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(Icons.diamond_outlined, size: 50, color: AppColors.textSecondary),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(product.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.textPrimary)),
                                Text(product.subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 10)),
                                const SizedBox(height: 4),
                                Text("${product.price.toStringAsFixed(0)} TL", style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 12)),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}