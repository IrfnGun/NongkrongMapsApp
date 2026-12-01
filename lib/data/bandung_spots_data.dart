import 'package:latlong2/latlong.dart';
import '../models/nongkrong_spot.dart';

class BandungSpotsData {
  static const LatLng bandungCenter = LatLng(-6.9175, 107.6191);

  static const List<String> categories = [
    'Semua',
    'Coffee Shop',
    'Rooftop & View',
    'Culinary Space',
    'Co-Working & Cafe',
  ];

  static const List<NongkrongSpot> spots = [
    NongkrongSpot(
      id: 'bdg_01',
      name: 'Kopi Toko Djawa Braga',
      area: 'Braga',
      category: 'Coffee Shop',
      address: 'Jl. Braga No. 81, Sumur Bandung, Kota Bandung',
      openHours: '08.00 - 22.00 WIB',
      priceRange: 'Rp20.000 - Rp45.000',
      rating: 4.8,
      description:
          'Kedai kopi ikonik bergaya klasik di kawasan bersejarah Jalan Braga, cocok untuk santai sore sambil menikmati suasana heritage Bandung.',
      highlights: ['Kopi Awan', 'Nuansa Heritage', 'Spot Foto Braga'],
      location: LatLng(-6.9178, 107.6094),
    ),
    NongkrongSpot(
      id: 'bdg_02',
      name: 'One Eighty Coffee & Music',
      area: 'Dago',
      category: 'Culinary Space',
      address: 'Jl. Ganesa No. 3, Lb. Siliwangi, Coblong, Kota Bandung',
      openHours: '08.00 - 22.00 WIB',
      priceRange: 'Rp45.000 - Rp110.000',
      rating: 4.7,
      description:
          'Kafe luas dengan area duduk di atas kolam dangkal yang unik, pilihan tepat untuk nongkrong rame-rame maupun makan malam santai.',
      highlights: ['Area Kolam Unik', 'Live Music', 'Menu Western & Lokal'],
      location: LatLng(-6.8936, 107.6122),
    ),
    NongkrongSpot(
      id: 'bdg_03',
      name: 'Sejiwa Coffee Kiputih',
      area: 'Ciumbuleuit',
      category: 'Co-Working & Cafe',
      address: 'Jl. Kiputih No. 1A, Ciumbuleuit, Cidadap, Kota Bandung',
      openHours: '06.00 - 23.00 WIB',
      priceRange: 'Rp30.000 - Rp75.000',
      rating: 4.7,
      description:
          'Kafe modern berdinding kaca dengan pencahayaan alami melimpah, nyaman untuk nugas, diskusi kelompok, atau ngopi pagi.',
      highlights: ['Es Kopi Jiwa', 'Wi-Fi Kencang', 'Area Indoor Luas'],
      location: LatLng(-6.8753, 107.6048),
    ),
    NongkrongSpot(
      id: 'bdg_04',
      name: 'Dago Bakery Punclut',
      area: 'Punclut / Lembang',
      category: 'Rooftop & View',
      address: 'Jl. Pagermaneuh No. 57, Pagerwangi, Lembang, Bandung Barat',
      openHours: '09.00 - 21.00 WIB',
      priceRange: 'Rp35.000 - Rp90.000',
      rating: 4.6,
      description:
          'Tempat nongkrong bernuansa kastil Eropa di dataran tinggi Punclut dengan panorama perbukitan dan udara sejuk khas Bandung Utara.',
      highlights: ['View Perbukitan', 'Arsitektur Kastil', 'Udara Sejuk'],
      location: LatLng(-6.8427, 107.6231),
    ),
    NongkrongSpot(
      id: 'bdg_05',
      name: 'Two Hands Full',
      area: 'Sukajadi',
      category: 'Coffee Shop',
      address: 'Jl. Ir. H. Juanda No. 113 / Sukajadi Area, Kota Bandung',
      openHours: '07.30 - 21.30 WIB',
      priceRange: 'Rp35.000 - Rp85.000',
      rating: 4.7,
      description:
          'Specialty coffee shop bergaya minimalis dengan sajian brunch dan espresso berkualitas untuk pecinta kopi serius.',
      highlights: ['Specialty Coffee', 'All-Day Brunch', 'Minimalist Space'],
      location: LatLng(-6.8891, 107.5967),
    ),
    NongkrongSpot(
      id: 'bdg_06',
      name: 'Hummingbird Eatery & Space',
      area: 'Riau / Progo',
      category: 'Culinary Space',
      address: 'Jl. Progo No. 14, Citarum, Bandung Wetan, Kota Bandung',
      openHours: '07.00 - 22.00 WIB',
      priceRange: 'Rp45.000 - Rp120.000',
      rating: 4.8,
      description:
          'Resto dan kafe hangat dengan interior kayu yang homey di kawasan Jalan Progo, strategis di pusat kota Bandung.',
      highlights: ['Interior Hangat', 'Lokasi Pusat Kota', 'Dessert Favorit'],
      location: LatLng(-6.9062, 107.6186),
    ),
    NongkrongSpot(
      id: 'bdg_07',
      name: 'Kopi Kulo & Space Dipatiukur',
      area: 'Dipatiukur',
      category: 'Co-Working & Cafe',
      address: 'Jl. Dipati Ukur No. 66, Lebakgede, Coblong, Kota Bandung',
      openHours: '09.00 - 23.00 WIB',
      priceRange: 'Rp18.000 - Rp45.000',
      rating: 4.5,
      description:
          'Spot nongkrong ramah kantong mahasiswa di kawasan kampus Dipatiukur dengan banyak colokan listrik dan area duduk santai.',
      highlights: ['Ramah Mahasiswa', 'Banyak Stopkontak', 'Buka Sampai Malam'],
      location: LatLng(-6.8907, 107.6163),
    ),
    NongkrongSpot(
      id: 'bdg_08',
      name: 'Mercusuar Cafe & Resto',
      area: 'Dago Atas',
      category: 'Rooftop & View',
      address: 'Jl. Lembah Pakar Timur 2 No. 7, Ciburial, Bandung',
      openHours: '09.00 - 21.00 WIB',
      priceRange: 'Rp40.000 - Rp100.000',
      rating: 4.6,
      description:
          'Kafe berkonsep mercusuar megah di kawasan Dago Pakar yang menawarkan pemandangan city light Bandung dari ketinggian.',
      highlights: ['City Light Bandung', 'Dek Observasi', 'Outdoor Luas'],
      location: LatLng(-6.8639, 107.6324),
    ),
    NongkrongSpot(
      id: 'bdg_09',
      name: 'Teras Cihampelas Skywalk Cafe',
      area: 'Cihampelas',
      category: 'Culinary Space',
      address: 'Jl. Cihampelas No. 160, Cipaganti, Coblong, Kota Bandung',
      openHours: '10.00 - 22.00 WIB',
      priceRange: 'Rp20.000 - Rp55.000',
      rating: 4.5,
      description:
          'Area jajan dan nongkrong santai di koridor jalan layang pejalan kaki Cihampelas dengan beragam kuliner khas Bandung.',
      highlights: ['Kuliner Lokal', 'Akses Mudah', 'Suasana Ramai'],
      location: LatLng(-6.8939, 107.6052),
    ),
    NongkrongSpot(
      id: 'bdg_10',
      name: 'Kopi Kisah Manis Buah Batu',
      area: 'Buah Batu',
      category: 'Coffee Shop',
      address: 'Jl. Buah Batu No. 184, Turangga, Lengkong, Kota Bandung',
      openHours: '08.00 - 22.30 WIB',
      priceRange: 'Rp22.000 - Rp50.000',
      rating: 4.7,
      description:
          'Kedai kopi dengan area outdoor teduh di kawasan Bandung Selatan, pas untuk ngobrol santai sore hari bersama teman.',
      highlights: ['Outdoor Teduh', 'Harga Terjangkau', 'Area Bandung Selatan'],
      location: LatLng(-6.9428, 107.6249),
    ),
  ];
}