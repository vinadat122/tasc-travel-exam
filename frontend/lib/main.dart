import 'package:flutter/material.dart';
import 'models/place.dart';
import 'services/place_api.dart';

void main() => runApp(const TascTravelApp());

class TascTravelApp extends StatelessWidget {
  const TascTravelApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'TASC Travel',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff7452dc)),
          fontFamily: 'Roboto',
          useMaterial3: true,
        ),
        home: const HomePage(),
      );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _api = PlaceApi();
  late Future<List<Place>> _places;

  @override
  void initState() {
    super.initState();
    _places = _api.getAllPlace();
  }

  void _reload() => setState(() => _places = _api.getAllPlace());

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xfffaf9ff),
        body: SafeArea(
          child: RefreshIndicator(
            onRefresh: () async => _reload(),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _buildHeader()),
                SliverToBoxAdapter(child: _buildSearch()),
                SliverToBoxAdapter(child: _buildCategories()),
                SliverToBoxAdapter(child: _buildPopularTitle()),
                _buildPlaces(),
              ],
            ),
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: 0,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'HOME'),
            NavigationDestination(icon: Icon(Icons.search), label: 'SEARCH'),
            NavigationDestination(icon: Icon(Icons.bookmark_border), label: 'SAVED'),
            NavigationDestination(icon: Icon(Icons.person_outline), label: 'PROFILE'),
          ],
        ),
      );

  Widget _buildHeader() => Container(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
        decoration: const BoxDecoration(
          color: Color(0xff7452dc),
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
        ),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Hi Guy!', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          Text('Where are you going next?', style: TextStyle(color: Colors.white70, fontSize: 13)),
        ]),
      );

  Widget _buildSearch() => Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 18),
        child: Transform.translate(
          offset: const Offset(0, -1),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search your destination',
              prefixIcon: const Icon(Icons.search, size: 20),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
            ),
          ),
        ),
      );

  Widget _buildCategories() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(children: [
          _category(Icons.hotel, 'Hotels', const Color(0xffffe8d9)),
          _category(Icons.flight, 'Flights', const Color(0xffffdfe3)),
          _category(Icons.explore, 'All', const Color(0xffd9f5f2)),
        ]),
      );

  Widget _category(IconData icon, String label, Color color) => Expanded(
        child: Container(
          margin: const EdgeInsets.only(right: 10),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
          child: Column(children: [Icon(icon, color: const Color(0xffee8160)), const SizedBox(height: 5), Text(label, style: const TextStyle(fontSize: 11))]),
        ),
      );

  Widget _buildPopularTitle() => const Padding(
        padding: EdgeInsets.fromLTRB(24, 22, 24, 12),
        child: Text('Popular Destinations', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      );

  Widget _buildPlaces() => SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        sliver: FutureBuilder<List<Place>>(
          future: _places,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const SliverToBoxAdapter(child: Center(child: Padding(padding: EdgeInsets.all(40), child: CircularProgressIndicator())));
            }
            if (snapshot.hasError) {
              return SliverToBoxAdapter(child: _ErrorView(onRetry: _reload));
            }
            final places = snapshot.data ?? const <Place>[];
            return SliverGrid.builder(
              itemCount: places.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: .82),
              itemBuilder: (context, index) => _PlaceCard(place: places[index]),
            );
          },
        ),
      );
}

class _PlaceCard extends StatelessWidget {
  const _PlaceCard({required this.place});
  final Place place;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(fit: StackFit.expand, children: [
          Image.network(place.imageUrl, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: Colors.grey.shade300, child: const Icon(Icons.image_not_supported))),
          const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Color(0xaa000000)]))),
          const Positioned(top: 10, right: 10, child: Icon(Icons.favorite, color: Colors.redAccent, size: 20)),
          Positioned(left: 10, right: 10, bottom: 10, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(place.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text(place.city, style: const TextStyle(color: Colors.white70, fontSize: 11)), Row(children: [const Icon(Icons.star, color: Colors.amber, size: 14), const SizedBox(width: 3), Text(place.rating.toStringAsFixed(1), style: const TextStyle(color: Colors.white, fontSize: 11))])])),
        ]),
      );
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry});
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) => Column(children: [const Text('Could not load destinations'), TextButton(onPressed: onRetry, child: const Text('Try again'))]);
}
