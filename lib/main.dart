import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: FoodPage(),
      ),
    );
  }
}

class FoodPage extends StatelessWidget {
  const FoodPage({super.key});

  static const List<String> foodOptions = [
    'محاشي',
    'حلويات',
    'مشويات',
    'بيتزا',
    '🔥 الافضل',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // AppBar
          SliverAppBar(
            pinned: true,
            expandedHeight: 180,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(
                "assets/bigimage.png",
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 5)),

          // Horizontal food options
          SliverToBoxAdapter(
            child: SizedBox(
              height: 40,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                reverse: true,
                itemCount: foodOptions.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      foodOptions[index],
                      style: const TextStyle(fontSize: 14),
                    ),
                  );
                },
              ),
            ),
          ),

          //const SliverToBoxAdapter(child: SizedBox(height: 5)),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FoodInfoCard(
                image: 'assets/underbig.png',
                name: 'اسم المطعم هنا',
                description: 'طعام بحري , مشويات , اكلات سريعة',
                rating: 5.0,
                reviews: 100,
                delivery: 'متاح التوصيل',
              ),
            ),
          ),

          //const SliverToBoxAdapter(child: SizedBox(height: 5)),

          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '🔥 الافضل',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              delegate: SliverChildListDelegate(
                const [
                  FoodCard(
                    image: 'assets/pizza.png',
                    description: 'معكرونة بالصوص و قطع بانية حار',
                    price: 'د.ك 2.20',
                  ),
                  FoodCard(
                    image: 'assets/pasta2.png',
                    description: 'معكرونة بالصوص و قطع بانية حار',
                    price: 'د.ك 2.20',
                  ),
                  FoodCard(
                    image: 'assets/pasta.png',
                    description: 'معكرونة بالصوص و قطع بانية حار',
                    price: 'د.ك 2.20',
                  ),
                  FoodCard(
                    image: 'assets/chicken.png',
                    description: 'معكرونة بالصوص و قطع بانية حار',
                    price: 'د.ك 2.20',
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'بيتزا🍕 ',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),

          SliverList(
            delegate: SliverChildListDelegate(
              const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: VerticalFoodCard(
                    image: 'assets/1.png',
                    title: 'معكرونة بالصوص و قطع بانية حار',
                    description:
                    'هناك حقيقة مثبتة منذ زمن طويل وهي أن المحتوى المقروء لصفحة ما سيلهي القارئ',
                    price: 'د.ك 2.20',
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: VerticalFoodCard(
                    image: 'assets/2.png',
                    title: 'معكرونة بالصوص و قطع بانية حار',
                    description:
                    'هناك حقيقة مثبتة منذ زمن طويل وهي أن المحتوى المقروء لصفحة ما سيلهي القارئ',
                    price: 'د.ك 2.20',
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: VerticalFoodCard(
                    image: 'assets/3.png',
                    title: 'معكرونة بالصوص و قطع بانية حار',
                    description:
                    'هناك حقيقة مثبتة منذ زمن طويل وهي أن المحتوى المقروء لصفحة ما سيلهي القارئ',
                    price: 'د.ك 2.20',
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Material(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  splashColor: Colors.white24,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('تم الضغط على السلة')),
                    );
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '0.00 ج.م',
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                        Text(
                          'الاطلاع على السلة',
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class FoodInfoCard extends StatelessWidget {
  final String image;
  final String name;
  final String description;
  final double rating;
  final int reviews;
  final String delivery;

  const FoodInfoCard({
    super.key,
    required this.image,
    required this.name,
    required this.description,
    required this.rating,
    required this.reviews,
    required this.delivery,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
        color: Colors.white,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 2),
                Text(description,
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontSize: 12, color: Colors.black54)),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Icon(Icons.star, size: 14),
                    const SizedBox(width: 4),
                    Text('($reviews) $rating', style: const TextStyle(fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 2),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Icon(Icons.local_shipping, size: 14),
                    const SizedBox(width: 4),
                    Text(delivery, style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 5),

        ],
      ),
    );
  }
}

class FoodCard extends StatelessWidget {
  final String image;
  final String description;
  final String price;

  const FoodCard({
    super.key,
    required this.image,
    required this.description,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            image,
            height: 120,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 1),
        Text(description,
            textAlign: TextAlign.right,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        const SizedBox(height: 1),
        Text(price,
            textAlign: TextAlign.right,
            style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }
}

class VerticalFoodCard extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final String price;

  const VerticalFoodCard({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const SizedBox(width: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 6),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start ,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.right,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  textAlign: TextAlign.right,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
                const SizedBox(height: 4),
                Text(
                  price,
                  textAlign: TextAlign.right,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }
}
