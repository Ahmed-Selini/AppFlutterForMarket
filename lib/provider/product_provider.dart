import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:greed_riverpod_app/models/product.dart';

const List<Product> allProducts = [
  Product(
      id: '1',
      title: 'MacBook Air M1 13.3" - 8 Go  256 Go SSD',
      descreption:
          'Ecran 13.3" QHD+ LED Retina IPS  2560 x 1600 pixels True Tone - Processeur Apple M1 (CPU 8 coeurs / GPU 7 coeurs / Neural Engine 16 coeurs) - Mémoire 8 Go - Disque 256 Go SSD - Wifi 6 - Jack 3.5mm - Bluetooth 5.0 - 2x Thunderbolt 3/USB-C - Webcam + Micro - Clavier Magique rétroéclairé - Apple macOS Big Sur - Capteur Touch ID - Couleur Gris sidéral - Garantie 1 an',
      oldPrice: 3579000,
      price: 3089000,
      imageURL: [
        'assets/product_images/macbook-air-m11.png',
        'assets/product_images/macbook-air-m12.png',
        'assets/product_images/macbook-air-m13.png',
        'assets/product_images/macbook-air-m14.png'
      ],
      category: Category.computer),
  Product(
      id: '2',
      title: 'MacBook Pro M2 - 8Go 256 Go ',
      descreption:
          'Ecran 15.6" LED IPS Retina - Résolution : 2880 x 1864 Pixels - Processeur Apple M2 (8 core CPU / 10 core GPU) - Mémoire 8 Go - Disque 256 Go - Webcam - Haut‑parleurs stéréo à gamme dynamique élevée - Réseau de 3 microphones - Autonomie Jusqu\'à 18 heures - 2 ports Thunderbolt - Bluetooth 5.0 - USB-C - Jack 3.5mm - Wi-Fi 6 AX - Couleur Starlight - Garantie 1 an',
      oldPrice: 5629000,
      price: 4999000,
      imageURL: [
        'assets/product_images/macbook-pro-m21.png',
        'assets/product_images/macbook-pro-m22.png',
      ],
      category: Category.computer),
  Product(
      id: '3',
      title: 'iPhone 16 - 256 Go 5G',
      descreption:
          'Double SIM (Nano-SIM, eSIM) - Ecran HDR Super Retina XDR OLED 6.1" (Résolution 1179 x 2556px) - Processeur Apple A18 Hexa-Core - Mémoire 256 Go - Système Apple iOS 18 - Wi-Fi 7 (802.11be) - Bluetooth 5.3 - 5G - Appareil Photo 48 Megapilxels (Grand Angle) + 12 Megapixels (Ultra Grand Angle) + 12 Megapixels (telephoto) (arrières), 12 Megapixels f/1,9 (avant) - Etanchéité IP68 - Reconnaissance Faciale - Dimensions 147.6 x 71.6 x 7.8 mm - Poids 170g - Garantie 1 an',
      oldPrice: 5599000,
      price: 5599000,
      imageURL: [
        'assets/product_images/iphone-16-1.png',
        'assets/product_images/iphone-16-2.png',
        'assets/product_images/iphone-16-3.png',
      ],
      category: Category.smartPhone),
  Product(
      id: '4',
      title: 'iPhone 16 Pro 5G - 128 Go Noir Titanium',
      descreption:
          'Double SIM (Nano-SIM, eSIM) - Écran 6.3" Super Retina XDR OLED, (2622x1206 pixels) - Processeur Apple A18 Pro 6 coeurs - Capacité de stockage: 128 Go - Système d\'exploitation iOS 18 - Assistant intelligent Siri - Réseau 5G - Wi-Fi 7 - Bluetooth 5.3 - Résolution de l\'appareil photo: 48 Mpixels - Résolution des Caméras arrière: 12 Mpixels - Résolution du Caméra avant: 12 Mpixels - Indice de protection: IP68 - Charge rapide USB-C - Type de batterie: Lithium-ion - Technologie de charge rapide: MagSafe - Poids: 199 g - Couleur Noir - Garantie 1 an',
      oldPrice: 6199000,
      price: 6199000,
      imageURL: [
        'assets/product_images/iphone-16-pro-1.png',
        'assets/product_images/iphone-16-pro-2.png',
        'assets/product_images/iphone-16-pro-3.png',
      ],
      category: Category.smartPhone),
  Product(
      id: '5',
      title: 'Apple iMac 24" M1 - 8 Go 256 Go SSD Bleu',
      descreption:
          'Ecran Retina 4.5K de 24" - Résolution: 4480 x 2520 pixels - Puce Apple M1 (CPU 8 coeurs / GPU 8 coeurs / Neural Engine 16 coeurs) - Mémoire 8 Go - Disque SSD 256 Go - Wifi 6 AX - Bluetooth 5.0 - Webcam - Lecteur biométrique - Magic Keyboard avec Touch ID - Souris optique - Casque (Jack 3.5mm Femelle) - Gigabit Ethernet - RJ45 Femelle - 2x USB 3.1 Type C - 2x Thunderbolt 4/USB-C - Apple macOS Big Sur - Couleur Bleu - Garantie 1 an',
      oldPrice: 5539000,
      price: 5539000,
      imageURL: [
        'assets/product_images/imac-24-m1-1.png',
        'assets/product_images/imac-24-m1-2.png',
        'assets/product_images/imac-24-m1-3.png',
        'assets/product_images/imac-24-m1-4.png',
      ],
      category: Category.computer),
  Product(
      id: '6',
      title: 'Apple Watch SE GPS (2022) 44mm - Noir Midnight',
      descreption:
          'Montre connectée Apple Watch SE GPS (2022) - Bracelet 44 mm - Aluminium - Étanche - GPS - Cardiofréquencemètre - Écran Retina - Wi-Fi 2.4 GHz - Bluetooth 5.0 - Système Apple WatchOS 9 - Autonomie Jusqu\'à 18h  - Garantie 1 an',
      oldPrice: 1599000,
      price: 1599000,
      imageURL: [
        'assets/product_images/apple-watch-1.png',
        'assets/product_images/apple-watch-2.png',
      ],
      category: Category.smartWatch),
  Product(
      id: '7',
      title: 'HUAWEI Watch GT 5 - 46 mm Bleu',
      descreption:
          'Montre Connectée HUAWEI Watch GT 5 46 mm - Écran couleur AMOLED 1.43" (466 × 466 pixels) - Systéme d'
          'exploitation: Android 9.0 / iOS 13.0 ou ultérieur - Connectivité: 2.4 GHz, prise en charge de Bluetooth 5.2 et BR + BLE - NFC - GNSS - Appel Bluetooth et notifications - Autonomie: Jusqu\'à 14 jours (utilisation optimale), Jusqu\'à 9 jours (utilisation normale), Jusqu\'à 5 jours avec l’option Always On Display activée - Microphone et Haut-parleur intègrés - Surveillance de la fréquence cardiaque, Surveillance du sommeil, Gestion du stress - Plus de 100 modes d\'entraînement - Resistance à l\'eau 5 ATM - Bracelet en tissé - Boîtier en Acier inoxydable - Charge sans fil - Couleur Bleu - Garantie 1an',
      oldPrice: 1099000,
      price: 1099000,
      imageURL: [
        'assets/product_images/huawei-watch-gt1.png',
        'assets/product_images/huawei-watch-gt2.png',
        'assets/product_images/huawei-watch-gt3.png',
        'assets/product_images/huawei-watch-gt4.png',
      ],
      category: Category.smartWatch),
  Product(
      id: '8',
      title: 'Samsung Galaxy S24 - 5G 8 Go 256 Go Violet',
      descreption:
          'Double SIM - Écran 6.2" AMOLED dynamique 2X - Résolution: Full HD+ (2340 x 1080) - Taux de rafraîchissement: 120 Hz - Processeur: Samsung Exynos 2400 Dix cœurs - Mémoire: 8 Go - Stockage: 256 Go - Résolution caméra arrière (Multiple): 50.0 MP (f1.8) + 10.0 MP (f2.4) + 12.0 MP (f2.2) - Auto Focus - Digital Zoom up to 30x - Résolution caméra frontale: 12.0 MP (f/2.2) - Auto Focus caméra frontale - Flash - Réseau 5G - Connectivité: Interface USB-C USB 3.2 Gen 1 - Technologie de localisation GPS - Wi-Fi - Bluetooth 5.3 - NFC - Système d\'exploitation: Android 14 - Capacité de la batterie: 4000 mAh - Haut-parleurs stéréo - Poids: 167 g - Couleur Violet - Garantie 1 an',
      oldPrice: 3999000,
      price: 3699000,
      imageURL: [
        'assets/product_images/samsung-galaxy-s24-1.png',
        'assets/product_images/samsung-galaxy-s24-2.png',
        'assets/product_images/samsung-galaxy-s24-3.png',
      ],
      category: Category.smartPhone),
  Product(
      id: '9',
      title: 'Samsung Galaxy Z Flip 6 - 5G 12 Go 256 Go Bleu',
      descreption:
          'Double SIM - Écran Dynamic AMOLED 2X 6.7" - Résolution: Full HD+ (2640 x 1080 px) - Taux de rafraîchissement: 120 Hz - Écran externe 3.4" Super AMOLED ( 720 x 748 px) - Processeur Snapdragon 8 Gen 3 (4nm) Octa-Core, Cadence (3.39 GHz , 3.1 GHz , 2.9 GHz , 2.2 GHz ) - Mémoire RAM 12 Go - Stockage 256 Go - Appareil Photo: caméra arrière (Multiple) Ultra large 50.0 MP + 12.0 MP, caméra frontale 10.0 MP - Résolution enregistrement vidéo: UHD 4K (3840 x 2160) 60fps - Auto Focus - Digital Zoom up to 10x - Flash - Connectivité: 5G - Interface USB 3.2 Type C - Wi-Fi - Bluetooth 5.3 - NFC - Système d\'exploitation: Android 14 - Capacité de la batterie: 4000 mAh ( Autonomie en lecture audio Jusqu\'à 69 Heures ) - Charge rapide 25 W - Haut-parleurs stéréo - Résistant à l\'eau/à la poussière IP48 - Couleur Bleu - Garantie 1 an Avec câble chargeur (Adaptateur non inclus)',
      oldPrice: 4799000,
      price: 4799000,
      imageURL: [
        'assets/product_images/samsung-galaxy-z-flip1.png',
        'assets/product_images/samsung-galaxy-z-flip2.png',
        'assets/product_images/samsung-galaxy-z-flip3.png',
        'assets/product_images/samsung-galaxy-z-flip4.png',
      ],
      category: Category.smartPhone),
  Product(
      id: '10',
      title: 'Samsung Galaxy S24 Ultra 5G - 12 Go 256 Go Noir',
      descreption:
          ' Double SIM - Écran 6.8" AMOLED dynamique 2X - Résolution: Quad HD+ (3120 x 1440) - Taux de rafraîchissement: 120 Hz - Prise en charge du stylet S - Processeur: Qualcomm Snapdragon 8 Gen 3 Octa-Core - Mémoire: 12 Go - Stockage: 256 Go - Résolution caméra arrière (Multiple): 200.0 MP (f1.7) + 50.0 MP (f3.4) + 12.0 MP (f2.2) + 10.0 MP (f2.4) - Auto Focus - Digital Zoom up to 100x - Résolution caméra frontale: 12.0 MP (f/2.2) - Auto Focus caméra frontale - Flash - Réseau 5G - Connectivité: Interface USB-C USB 3.2 Gen 1 - Technologie de localisation GPS - Wi-Fi - Bluetooth 5.3 - NFC - Système d\'exploitation: Android 14 - Capacité de la batterie: 5000 mAh - Haut-parleurs stéréo - Poids: 232g - Couleur Noir - Garantie 1 an',
      oldPrice: 5999000,
      price: 5699000,
      imageURL: [
        'assets/product_images/samsung-galaxy-s24-ul1.png',
        'assets/product_images/samsung-galaxy-s24-ul2.png',
        'assets/product_images/samsung-galaxy-s24-ul3.png',
        'assets/product_images/samsung-galaxy-s24-ul4.png',
      ],
      category: Category.smartPhone),
  Product(
      id: '11',
      title: 'XIAOMI Redmi Note 13 PRO+ 5G - 12 GO 512 GO Violet',
      descreption:
          ' Double SIM - Écran 6.67", AMOLED 1.5K, 1220 x 2712 pixels, taux de rafraîchissement 120 Hz, taux d\'échantillonnage jusqu\'à 240 Hz, 500 nits - Corning Gorilla Glass Victus - Processeur MediaTek Dimensity 7200 Octo-Core cadencé à 2.8 GHz - Taux de rafraîchissement 120Hz - RAM 12Go - Mémoire 512Go (extensible jusqu\'à 1 To via carte microSDXC) - Système: Android 13 avec MIUI14 - Appareils photo principal : Triple caméra: Caméra principale 200MP, Caméra ultra grand-angle 8MP, Objectif macro 2MP - Caméra frontale 16MP - Batterie 5100 mAh Type-C - Charge Rapide 120W - Lecteur d\'empreintes sous l`\'écran - Wi-Fi - GPS - Reconnaissance faciale -  Couleur Violet - Garantie 1 an',
      oldPrice: 1849000,
      price: 1849000,
      imageURL: [
        'assets/product_images/xiaomi-redmi-note-131.png',
        'assets/product_images/xiaomi-redmi-note-132.png',
        'assets/product_images/xiaomi-redmi-note-133.png',
        'assets/product_images/xiaomi-redmi-note-134.png',
      ],
      category: Category.smartPhone),
];

final productProvider = Provider((ref) {
  return allProducts;
});
