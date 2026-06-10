import '../models/watch_model.dart';

class MockData {
  static List<Watch> watches = [
    Watch(
      id: '1',
      name: 'Submariner Date',
      brand: 'Rolex',
      type: 'Automatic',
      price: 10500.0,
      description: 'The archetype of the divers’ watch, the Submariner has been the benchmark in its category for decades.',
      imageUrls: [
        'https://images.unsplash.com/photo-1547996160-81dfa63595aa?auto=format&fit=crop&q=80&w=800',
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&q=80&w=800'
      ],
      specifications: {
        'Case': 'Oyster, 41 mm, Oystersteel',
        'Movement': 'Perpetual, mechanical, self-winding',
        'Water Resistance': '300 metres / 1,000 feet',
      },
      stock: 5,
      rating: 4.9,
      reviewCount: 120,
    ),
    Watch(
      id: '2',
      name: 'Speedmaster Moonwatch',
      brand: 'Omega',
      type: 'Manual',
      price: 6400.0,
      description: 'The Speedmaster is one of OMEGA’s most iconic timepieces, having been a part of all six moon missions.',
      imageUrls: [
        'https://images.unsplash.com/photo-1524592094714-0f0654e20314?auto=format&fit=crop&q=80&w=800',
      ],
      specifications: {
        'Case': 'Steel, 42 mm',
        'Movement': 'Omega 3861',
        'Water Resistance': '50 metres / 167 feet',
      },
      stock: 12,
      rating: 4.8,
      reviewCount: 85,
    ),
    Watch(
      id: '3',
      name: 'Royal Oak',
      brand: 'Audemars Piguet',
      type: 'Automatic',
      price: 25000.0,
      description: 'The Royal Oak overturned the prevailing codes in 1972 and took its rightful place as a modern icon.',
      imageUrls: [
        'https://images.unsplash.com/photo-1614164185128-e4ec99c436d7?auto=format&fit=crop&q=80&w=800',
      ],
      specifications: {
        'Case': 'Stainless steel, 41 mm',
        'Movement': 'Calibre 4302',
        'Water Resistance': '50 metres',
      },
      stock: 2,
      rating: 5.0,
      reviewCount: 45,
    ),
  ];

  static List<String> categories = ['All', 'Rolex', 'Omega', 'Audemars Piguet', 'Automatic', 'Digital'];
}
