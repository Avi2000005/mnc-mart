import '../models/product.dart';
import '../models/category.dart';

class MockData {
  // ─── Categories ─────────────────────────────────────────────────────────────
  static const List<Category> categories = [
    Category(
      id: 'ac',
      name: 'Air Conditioner',
      imageUrl: 'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=400',
      productCount: 4,
      subCategories: ['Split AC', 'Window AC', 'Portable AC', 'Cassette AC'],
    ),
    Category(
      id: 'cooler',
      name: 'Air Cooler',
      imageUrl: 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=400',
      productCount: 7,
      subCategories: ['Desert Cooler', 'Personal Cooler', 'Tower Cooler'],
    ),
    Category(
      id: 'refrigerator',
      name: 'Refrigerator',
      imageUrl: 'https://images.unsplash.com/photo-1584568694244-14fbdf83bd30?w=400',
      productCount: 6,
      subCategories: ['Single Door', 'Double Door', 'Side by Side', 'French Door'],
    ),
    Category(
      id: 'appliances',
      name: 'Small Home Appliances',
      imageUrl: 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=400',
      productCount: 4,
      subCategories: ['Mixer Grinder', 'Microwave', 'Toaster', 'Iron'],
    ),
    Category(
      id: 'tv',
      name: 'TV',
      imageUrl: 'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=400',
      productCount: 6,
      subCategories: ['Smart TV', 'OLED TV', '4K UHD TV', 'Android TV'],
    ),
    Category(
      id: 'washing',
      name: 'Washing Machine',
      imageUrl: 'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=400',
      productCount: 12,
      subCategories: ['Front Load', 'Top Load', 'Semi-Automatic', 'Fully Automatic'],
    ),
  ];

  // ─── Brands ──────────────────────────────────────────────────────────────────
  static const List<Brand> brands = [
    Brand(id: 'hyundai', name: 'Hyundai', logoUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/2/29/Hyundai_Motor_Company_logo.svg/1200px-Hyundai_Motor_Company_logo.svg.png'),
    Brand(id: 'vg', name: 'VG', logoUrl: 'https://via.placeholder.com/120x60/6c63ff/ffffff?text=VG'),
    Brand(id: 'jvc', name: 'JVC', logoUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e7/JVC_logo.svg/1200px-JVC_logo.svg.png'),
    Brand(id: 'challenger', name: 'Challenger', logoUrl: 'https://via.placeholder.com/120x60/222/ffffff?text=Challenger'),
    Brand(id: 'bolld', name: 'Bolld', logoUrl: 'https://via.placeholder.com/120x60/111/ffffff?text=bolld'),
    Brand(id: 'hardrock', name: 'Hard Rock', logoUrl: 'https://via.placeholder.com/120x60/555/ffffff?text=HardRock'),
  ];

  // ─── Hero Banner URLs ────────────────────────────────────────────────────────
  static const List<String> heroBanners = [
    'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=1200&h=500&fit=crop',
    'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=1200&h=500&fit=crop',
    'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=1200&h=500&fit=crop',
  ];

  // ─── Products ────────────────────────────────────────────────────────────────
  static final List<Product> products = [
    // ─── Air Conditioners ───
    Product(
      id: 'ac001',
      name: 'VG 1.5 Ton 5 Star Inverter Split AC',
      brand: 'VG',
      category: 'Air Conditioner',
      imageUrl: 'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=600',
      ],
      price: 28990,
      originalPrice: 39000,
      discountPercent: 26,
      rating: 4.2,
      reviewCount: 87,
      model: 'VG-AC15IN5S',
      description: 'Experience ultimate cooling comfort with the VG 1.5 Ton 5 Star Inverter Split AC. Featuring advanced inverter technology that saves up to 60% energy compared to non-inverter ACs. The anti-rust gold fin coating ensures long-lasting durability even in humid conditions. Equipped with a 100% copper condenser coil for efficient heat transfer and enhanced cooling performance.',
      features: [
        'Inverter compressor saves up to 60% energy',
        'Anti-rust gold fin coating',
        '100% copper condenser coil',
        'Auto-clean filter technology',
      ],
      specifications: {
        'Capacity': '1.5 Ton',
        'Star Rating': '5 Star',
        'Type': 'Split AC',
        'Refrigerant': 'R-32',
        'Warranty': '1 Year Comprehensive',
      },
      inStock: true,
      isFeatured: true,
      isBestSeller: true,
    ),
    Product(
      id: 'ac002',
      name: 'VG 2 Ton 3 Star Inverter Split AC with Perfect Cool',
      brand: 'VG',
      category: 'Air Conditioner',
      imageUrl: 'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=400&q=80',
      imageUrls: [
        'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=600',
      ],
      price: 35500,
      originalPrice: 53000,
      discountPercent: 34,
      rating: 4.0,
      reviewCount: 53,
      model: 'VG-AC20IN3S',
      description: 'VG 2 Ton 3 Star AC designed for large rooms, delivering efficient and stable cooling operation under all conditions.',
      features: [
        '10-year compressor warranty',
        'Smart diagnosis technology',
        'Blue fin coating',
      ],
      specifications: {
        'Capacity': '2 Ton',
        'Star Rating': '3 Star',
        'Type': 'Split AC',
        'Warranty': '1 Year + 10 Year Compressor',
      },
      inStock: true,
      isFeatured: true,
    ),
    Product(
      id: 'ac003',
      name: 'Hyundai 2 Ton 3 Star Inverter Split AC with High Cooling Capacity',
      brand: 'Hyundai',
      category: 'Air Conditioner',
      imageUrl: 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=600',
      ],
      price: 38250,
      originalPrice: 51190,
      discountPercent: 31,
      rating: 3.4,
      reviewCount: 33,
      model: 'HY3SMD24K3IN-E1',
      description: 'Hyundai 2 Ton Split AC with rotary inverter compressor for high cooling performance in extreme temperatures.',
      features: [
        'High-capacity cooling for large rooms',
        'Durable inverter rotary compressor',
      ],
      specifications: {
        'Capacity': '2 Ton',
        'Star Rating': '3 Star',
        'Type': 'Split AC',
        'Warranty': '1 Year + 10 Year Compressor',
      },
      inStock: true,
      isLatest: true,
    ),
    Product(
      id: 'ac004',
      name: 'JVC 1 Ton 3 Star Inverter Split AC',
      brand: 'JVC',
      category: 'Air Conditioner',
      imageUrl: 'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=600',
      ],
      price: 21990,
      originalPrice: 32000,
      discountPercent: 31,
      rating: 4.1,
      reviewCount: 45,
      model: 'JVC-AC10IN3S',
      description: 'Perfect for cozy bedrooms, the JVC 1 Ton AC offers efficient and silent cooling with smart inverter saving technology.',
      features: [
        'Perfect for small rooms up to 110 sq ft',
        'Quiet sleep mode operation',
      ],
      specifications: {
        'Capacity': '1 Ton',
        'Star Rating': '3 Star',
        'Type': 'Split AC',
        'Warranty': '1 Year Comprehensive',
      },
      inStock: true,
      isLatest: true,
    ),

    // ─── Air Coolers ───
    Product(
      id: 'cool001',
      name: 'VG 60 L Desert Air Cooler with 3-Speed Control',
      brand: 'VG',
      category: 'Air Cooler',
      imageUrl: 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=600',
      ],
      price: 8490,
      originalPrice: 12000,
      discountPercent: 29,
      rating: 4.1,
      reviewCount: 97,
      model: 'VG-COOL60D',
      description: 'Robust VG 60 Liters Desert Air Cooler with wood wool cooling pads for super fast heat extraction.',
      features: ['60 L water tank capacity', '3-speed blower speed', 'Mosquito protection net'],
      specifications: {
        'Tank Capacity': '60 Liters',
        'Type': 'Desert Cooler',
        'Warranty': '1 Year',
      },
      inStock: true,
      isBestSeller: true,
    ),
    Product(
      id: 'cool002',
      name: 'Hyundai 20 L Personal Air Cooler with Turbo Fan',
      brand: 'Hyundai',
      category: 'Air Cooler',
      imageUrl: 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=400&q=80',
      imageUrls: [
        'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=600',
      ],
      price: 4990,
      originalPrice: 7500,
      discountPercent: 33,
      rating: 3.7,
      reviewCount: 44,
      model: 'HY-COOL20P',
      description: 'Hyundai 20 Liters Personal Air Cooler designed for compact spaces and student bedrooms.',
      features: ['Turbo fan technology', 'Slim and portable design'],
      specifications: {
        'Tank Capacity': '20 Liters',
        'Type': 'Personal Cooler',
        'Warranty': '1 Year',
      },
      inStock: true,
      isLatest: true,
    ),
    Product(
      id: 'cool003',
      name: 'JVC 45 L Tower Air Cooler with Ice Chamber',
      brand: 'JVC',
      category: 'Air Cooler',
      imageUrl: 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=600',
      ],
      price: 6990,
      originalPrice: 9900,
      discountPercent: 29,
      rating: 4.0,
      reviewCount: 23,
      model: 'JVC-COOL45T',
      description: 'High tower JVC 45 Liters Air Cooler with dedicated top ice chamber for freezing air delivery.',
      features: ['45 L space saving tower', 'Breeze mode swing'],
      specifications: {
        'Tank Capacity': '45 Liters',
        'Type': 'Tower Cooler',
        'Warranty': '1 Year',
      },
      inStock: true,
    ),
    Product(
      id: 'cool004',
      name: 'Hyundai 90 L Desert Air Cooler',
      brand: 'Hyundai',
      category: 'Air Cooler',
      imageUrl: 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=600',
      ],
      price: 11490,
      originalPrice: 15990,
      discountPercent: 28,
      rating: 4.3,
      reviewCount: 39,
      model: 'HY-COOL90D',
      description: 'Hyundai 90 Liters Desert Air Cooler with massive air flow projection, suitable for living rooms.',
      features: ['90 L heavy capacity tank', 'Honeycomb cooling pads'],
      specifications: {
        'Tank Capacity': '90 Liters',
        'Type': 'Desert Cooler',
        'Warranty': '1 Year',
      },
      inStock: true,
    ),
    Product(
      id: 'cool005',
      name: 'VG 120 L Desert Air Cooler',
      brand: 'VG',
      category: 'Air Cooler',
      imageUrl: 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=600',
      ],
      price: 13990,
      originalPrice: 19990,
      discountPercent: 30,
      rating: 4.4,
      reviewCount: 19,
      model: 'VG-COOL120D',
      description: 'Extra large VG 120 Liters Desert Air Cooler built for halls and open terraces.',
      features: ['Huge 120 L water tank', 'Strong fan throw up to 50ft'],
      specifications: {
        'Tank Capacity': '120 Liters',
        'Type': 'Desert Cooler',
        'Warranty': '1 Year',
      },
      inStock: true,
    ),
    Product(
      id: 'cool006',
      name: 'Challenger 150 L Industrial Air Cooler',
      brand: 'Challenger',
      category: 'Air Cooler',
      imageUrl: 'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=600',
      ],
      price: 16990,
      originalPrice: 24000,
      discountPercent: 29,
      rating: 4.5,
      reviewCount: 12,
      model: 'CH-COOL150I',
      description: 'Premium Challenger 150 Liters Industrial Air Cooler for office spaces and large workshops.',
      features: ['150 L heavy duty tank', 'Double blower system'],
      specifications: {
        'Tank Capacity': '150 Liters',
        'Type': 'Industrial Cooler',
        'Warranty': '1 Year',
      },
      inStock: true,
    ),

    // ─── Washing Machines ───
    Product(
      id: 'wm001',
      name: 'Hyundai 8 Kg 5 Star Fully Automatic Top Load Washing Machine',
      brand: 'Hyundai',
      category: 'Washing Machine',
      imageUrl: 'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=600',
      ],
      price: 16490,
      originalPrice: 24000,
      discountPercent: 31,
      rating: 4.3,
      reviewCount: 142,
      model: 'HY-WM8TL5S',
      description: 'Hyundai 8 Kg Washing Machine featuring fully automatic wash cycles and an integrated hot-wash heater.',
      features: ['8 Kg wash capacity', '720 RPM spin cycle', '5-star energy rating'],
      specifications: {
        'Capacity': '8 Kg',
        'Star Rating': '5 Star',
        'Type': 'Top Load Fully Automatic',
      },
      inStock: true,
      isBestSeller: true,
    ),
    Product(
      id: 'wm002',
      name: 'VG 7.5 Kg Semi-Automatic Top Load Washing Machine with Dual Pulsator',
      brand: 'VG',
      category: 'Washing Machine',
      imageUrl: 'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=400&q=80',
      imageUrls: [
        'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=600',
      ],
      price: 9490,
      originalPrice: 14000,
      discountPercent: 32,
      rating: 4.1,
      reviewCount: 209,
      model: 'VG-WM75SA',
      description: 'VG 7.5 Kg Top Load Washing Machine with dual pulsator scrubber for deep collar wash.',
      features: ['Dual pulsator action', '1350 RPM high speed dryer'],
      specifications: {
        'Capacity': '7.5 Kg',
        'Type': 'Semi-Automatic Top Load',
      },
      inStock: true,
      isBestSeller: true,
      isFeatured: true,
    ),
    Product(
      id: 'wm003',
      name: 'JVC 6.5 Kg Fully Automatic Top Load Washing Machine',
      brand: 'JVC',
      category: 'Washing Machine',
      imageUrl: 'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=600',
      ],
      price: 12490,
      originalPrice: 18000,
      discountPercent: 30,
      rating: 4.0,
      reviewCount: 78,
      model: 'JVC-WM65TL',
      description: 'Compact JVC 6.5 Kg Top Load Washing Machine, perfect for 2-3 members.',
      features: ['6.5 Kg capacity drum', 'Stainless steel interior', 'Fuzzy logic control'],
      specifications: {
        'Capacity': '6.5 Kg',
        'Type': 'Fully-Automatic Top Load',
      },
      inStock: true,
      isLatest: true,
    ),
    Product(
      id: 'wm004',
      name: 'VG 10Kg/5Kg Semi Automatic Washing Machine',
      brand: 'VG',
      category: 'Washing Machine',
      imageUrl: 'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=600',
      ],
      price: 15990,
      originalPrice: 22000,
      discountPercent: 27,
      rating: 4.2,
      reviewCount: 92,
      model: 'VG-WM100SA',
      description: 'VG Washing Machine featuring a large 10 Kg Wash tub and a 5 Kg spin dryer tub.',
      features: ['10 Kg Wash / 5 Kg Spin', 'Rust free fiber body'],
      specifications: {
        'Capacity': '10Kg/5Kg',
        'Type': 'Semi-Automatic Top Load',
      },
      inStock: true,
    ),
    Product(
      id: 'wm005',
      name: 'Hyundai 12Kg/6Kg Semi Automatic Washing Machine',
      brand: 'Hyundai',
      category: 'Washing Machine',
      imageUrl: 'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=600',
      ],
      price: 17990,
      originalPrice: 25000,
      discountPercent: 28,
      rating: 4.4,
      reviewCount: 65,
      model: 'HY-WM120SA',
      description: 'Heavy family Hyundai Washing Machine with 12 Kg wash capacity and 6 Kg spin capacity.',
      features: ['12 Kg Wash / 6 Kg Spin', 'Heavy duty copper motor'],
      specifications: {
        'Capacity': '12Kg/6Kg',
        'Type': 'Semi-Automatic Top Load',
      },
      inStock: true,
    ),
    Product(
      id: 'wm006',
      name: 'Challenger 14Kg/6Kg Heavy Duty Semi Automatic Washing Machine',
      brand: 'Challenger',
      category: 'Washing Machine',
      imageUrl: 'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=600',
      ],
      price: 19990,
      originalPrice: 28000,
      discountPercent: 28,
      rating: 4.5,
      reviewCount: 42,
      model: 'CH-WM140SA',
      description: 'Challenger 14 Kg Wash and 6 Kg Spin capacity built for massive loads.',
      features: ['14 Kg Wash / 6 Kg Spin', '5-speed wash pulsator'],
      specifications: {
        'Capacity': '14Kg/6Kg',
        'Type': 'Semi-Automatic Top Load',
      },
      inStock: true,
    ),
    Product(
      id: 'wm007',
      name: 'JVC 7.7Kg/5Kg Semi Automatic Washing Machine',
      brand: 'JVC',
      category: 'Washing Machine',
      imageUrl: 'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=600',
      ],
      price: 11990,
      originalPrice: 16000,
      discountPercent: 25,
      rating: 4.1,
      reviewCount: 51,
      model: 'JVC-WM77SA',
      description: 'JVC 7.7 Kg wash and 5 Kg Spin drying tub with Multi-water inlet system.',
      features: ['7.7 Kg Wash / 5 Kg Spin', 'Wind jet dry'],
      specifications: {
        'Capacity': '7.7Kg/5Kg',
        'Type': 'Semi-Automatic Top Load',
      },
      inStock: true,
    ),
    Product(
      id: 'wm008',
      name: 'VG 7Kg/4.5Kg Semi Automatic Washing Machine',
      brand: 'VG',
      category: 'Washing Machine',
      imageUrl: 'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=600',
      ],
      price: 10490,
      originalPrice: 15000,
      discountPercent: 30,
      rating: 4.0,
      reviewCount: 88,
      model: 'VG-WM70SA',
      description: 'VG Semi Automatic Washing Machine with 7 Kg wash load and 4.5 Kg spin dryer.',
      features: ['7 Kg Wash / 4.5 Kg Spin', 'Rust proof polymer body'],
      specifications: {
        'Capacity': '7Kg/4.5Kg',
        'Type': 'Semi-Automatic Top Load',
      },
      inStock: true,
    ),
    Product(
      id: 'wm009',
      name: 'Hyundai 8.5Kg/5Kg Semi Automatic Washing Machine',
      brand: 'Hyundai',
      category: 'Washing Machine',
      imageUrl: 'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=600',
      ],
      price: 13990,
      originalPrice: 19500,
      discountPercent: 28,
      rating: 4.3,
      reviewCount: 71,
      model: 'HY-WM85SA',
      description: 'Hyundai 8.5 Kg Wash and 5 Kg Spin dryer tub with auto soak and lint filter.',
      features: ['8.5 Kg Wash / 5 Kg Spin', 'Magic lint filter'],
      specifications: {
        'Capacity': '8.5Kg/5Kg',
        'Type': 'Semi-Automatic Top Load',
      },
      inStock: true,
    ),
    Product(
      id: 'wm010',
      name: 'JVC 9.5Kg/5.5Kg Semi Automatic Washing Machine',
      brand: 'JVC',
      category: 'Washing Machine',
      imageUrl: 'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1626806787461-102c1bfaaea1?w=600',
      ],
      price: 14990,
      originalPrice: 21000,
      discountPercent: 28,
      rating: 4.2,
      reviewCount: 39,
      model: 'JVC-WM95SA',
      description: 'JVC 9.5 Kg Wash and 5.5 Kg Spin tub with end-of-cycle buzzer warning.',
      features: ['9.5 Kg Wash / 5.5 Kg Spin', '3 wash cycles'],
      specifications: {
        'Capacity': '9.5Kg/5.5Kg',
        'Type': 'Semi-Automatic Top Load',
      },
      inStock: true,
    ),

    // ─── Refrigerators ───
    Product(
      id: 'rf001',
      name: 'Hyundai 253 L 2 Star Frost Free Double Door Refrigerator',
      brand: 'Hyundai',
      category: 'Refrigerator',
      imageUrl: 'https://images.unsplash.com/photo-1584568694244-14fbdf83bd30?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1584568694244-14fbdf83bd30?w=600',
      ],
      price: 22990,
      originalPrice: 32000,
      discountPercent: 28,
      rating: 4.0,
      reviewCount: 64,
      model: 'HY-RF253DD2S',
      description: 'Double Door Frost Free Hyundai Refrigerator with toughened glass shelves and stabilizer free operation.',
      features: ['253 L capacity', 'Frost free double door'],
      specifications: {
        'Capacity': '253 L',
        'Star Rating': '2 Star',
        'Type': 'Double Door',
      },
      inStock: true,
      isLatest: true,
    ),
    Product(
      id: 'rf002',
      name: 'JVC 260 L 3 Star Single Door Refrigerator',
      brand: 'JVC',
      category: 'Refrigerator',
      imageUrl: 'https://images.unsplash.com/photo-1584568694244-14fbdf83bd30?w=400&q=80',
      imageUrls: [
        'https://images.unsplash.com/photo-1584568694244-14fbdf83bd30?w=600',
      ],
      price: 18750,
      originalPrice: 27000,
      discountPercent: 31,
      rating: 3.8,
      reviewCount: 38,
      model: 'JVC-RF260SD3S',
      description: 'JVC 260 L Single Door Refrigerator equipped with anti-bacterial gasket and base stand drawer.',
      features: ['260 L capacity', 'Anti-bacterial gasket protection'],
      specifications: {
        'Capacity': '260 L',
        'Star Rating': '3 Star',
        'Type': 'Single Door',
      },
      inStock: true,
      isFeatured: true,
    ),

    // ─── TVs ───
    Product(
      id: 'tv001',
      name: 'Hyundai 126 cm (50 inch) 4K Ultra HD Smart LED TV',
      brand: 'Hyundai',
      category: 'TV',
      imageUrl: 'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=600',
      ],
      price: 24990,
      originalPrice: 39990,
      discountPercent: 38,
      rating: 4.4,
      reviewCount: 453,
      model: 'HY-TV50UHD4K',
      description: 'Enjoy home entertainment on the Hyundai 126 cm (50 inch) 4K Ultra HD LED TV with Dolby Audio and smart apps.',
      features: ['50 inch (126 cm) screen', '4K UHD Resolution', 'Dolby sound system'],
      specifications: {
        'Screen Size': '50 inch (126 cm)',
        'Resolution': '4K UHD (3840x2160)',
        'Display Type': 'LED',
      },
      inStock: true,
      isBestSeller: true,
      isFeatured: true,
    ),
    Product(
      id: 'tv002',
      name: 'JVC 80 cm (32 inch) HD Ready Smart Android LED TV',
      brand: 'JVC',
      category: 'TV',
      imageUrl: 'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=400&q=80',
      imageUrls: [
        'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=600',
      ],
      price: 8999,
      originalPrice: 14990,
      discountPercent: 40,
      rating: 3.9,
      reviewCount: 182,
      model: 'JVC-TV32HDSM',
      description: 'Compact JVC 32 inch HD Ready Smart Android LED TV with Google Assistant voice control.',
      features: ['32 inch (80 cm) screen', 'Android smart apps support'],
      specifications: {
        'Screen Size': '32 inch (80 cm)',
        'Resolution': 'HD Ready (1366x768)',
        'Display Type': 'LED',
      },
      inStock: true,
      isLatest: true,
    ),
    Product(
      id: 'tv003',
      name: 'Hyundai 108 cm (43 inch) Full HD Smart LED TV',
      brand: 'Hyundai',
      category: 'TV',
      imageUrl: 'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=600',
      ],
      price: 18990,
      originalPrice: 28990,
      discountPercent: 34,
      rating: 4.1,
      reviewCount: 112,
      model: 'HY-TV43FHD',
      description: 'Hyundai 43 inch Full HD Smart TV with stunning display panel and stereo speakers.',
      features: ['43 inch screen', 'FHD Resolution'],
      specifications: {
        'Screen Size': '43 inch (108 cm)',
        'Resolution': 'Full HD (1920x1080)',
        'Display Type': 'LED',
      },
      inStock: true,
    ),
    Product(
      id: 'tv004',
      name: 'VG 140 cm (55 inch) 4K Ultra HD Smart LED TV',
      brand: 'VG',
      category: 'TV',
      imageUrl: 'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=600',
      ],
      price: 32990,
      originalPrice: 48990,
      discountPercent: 32,
      rating: 4.2,
      reviewCount: 95,
      model: 'VG-TV55UHD',
      description: 'Immerse into colors with the VG 55 inch 4K Ultra HD Smart TV featuring slim bezel frameless design.',
      features: ['55 inch screen', '4K UHD panel'],
      specifications: {
        'Screen Size': '55 inch (140 cm)',
        'Resolution': '4K UHD (3840x2160)',
        'Display Type': 'LED',
      },
      inStock: true,
    ),
    Product(
      id: 'tv005',
      name: 'JVC 164 cm (65 inch) 4K Smart QLED TV',
      brand: 'JVC',
      category: 'TV',
      imageUrl: 'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=600',
      ],
      price: 48700,
      originalPrice: 80990,
      discountPercent: 39,
      rating: 4.3,
      reviewCount: 67,
      model: 'JVC-TV65QLED',
      description: 'Cinema-grade JVC 65 inch 4K QLED Smart TV with Dolby Vision and hands-free voice search.',
      features: ['65 inch display size', 'Quantum Dot QLED Panel'],
      specifications: {
        'Screen Size': '65 inch (164 cm)',
        'Resolution': '4K UHD (3840x2160)',
        'Display Type': 'QLED',
      },
      inStock: true,
    ),
    Product(
      id: 'tv006',
      name: 'Hyundai 254cm (100 inches) Frameless Series 4K TV',
      brand: 'Hyundai',
      category: 'TV',
      imageUrl: 'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1593784991095-a205069470b6?w=600',
      ],
      price: 220000,
      originalPrice: 314100,
      discountPercent: 30,
      rating: 4.8,
      reviewCount: 275,
      model: 'SHY100UWV11R4',
      description: 'Hyundai 100 inch Frameless Series 4K Ultra HD Smart TV for the ultimate luxury home theater experience.',
      features: ['100 inch (254 cm) massive display', 'Premium frameless series design'],
      specifications: {
        'Screen Size': '100 inch (254 cm)',
        'Resolution': '4K UHD (3840x2160)',
        'Display Type': 'LED',
      },
      inStock: true,
    ),

    // ─── Small Home Appliances ───
    Product(
      id: 'sha001',
      name: 'Bolld 750W Mixer Grinder with 3 Jars & Anti-Vibration Motor',
      brand: 'Bolld',
      category: 'Small Home Appliances',
      imageUrl: 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=400',
      imageUrls: [
        'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=600',
      ],
      price: 3290,
      originalPrice: 5000,
      discountPercent: 34,
      rating: 4.3,
      reviewCount: 328,
      model: 'BL-MG750AV',
      description: 'Three jars Mixer Grinder with shock proof body.',
      features: ['750W motor', '3 stainless jars'],
      specifications: {
        'Power': '750 W',
        'Jars': '3',
      },
      inStock: true,
      isBestSeller: true,
      isFeatured: true,
    ),
    Product(
      id: 'sha002',
      name: 'Hard Rock 20 L Solo Microwave Oven',
      brand: 'Hard Rock',
      category: 'Small Home Appliances',
      imageUrl: 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=400&q=80',
      imageUrls: [
        'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=600',
      ],
      price: 5490,
      originalPrice: 8500,
      discountPercent: 35,
      rating: 4.0,
      reviewCount: 116,
      model: 'HR-MW20SOLO',
      description: 'Compact microwave oven suitable for basic baking and warming.',
      features: ['20 L capacity', 'Auto cook menu'],
      specifications: {
        'Capacity': '20 L',
        'Type': 'Solo Microwave',
      },
      inStock: true,
      isLatest: true,
    ),
  ];

  // ─── Helpers ─────────────────────────────────────────────────────────────────
  static List<Product> getProductsByCategory(String category) {
    return products.where((p) => p.category == category).toList();
  }

  static List<Product> getFeaturedProducts() {
    return products.where((p) => p.isFeatured).toList();
  }

  static List<Product> getBestSellers() {
    return products.where((p) => p.isBestSeller).toList();
  }

  static List<Product> getLatestProducts() {
    return products.where((p) => p.isLatest).toList();
  }

  static List<Product> getProductsByBrand(String brand) {
    return products.where((p) => p.brand == brand).toList();
  }

  static List<Product> searchProducts(String query) {
    final q = query.toLowerCase();
    return products
        .where((p) =>
            p.name.toLowerCase().contains(q) ||
            p.brand.toLowerCase().contains(q) ||
            p.category.toLowerCase().contains(q))
        .toList();
  }

  static Product? getProductById(String id) {
    try {
      return products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  static List<Product> getRelatedProducts(Product product) {
    return products
        .where((p) => p.category == product.category && p.id != product.id)
        .take(8)
        .toList();
  }
}
