warning: in the working copy of 'README.md', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'lib/main.dart', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'lib/models/product.dart', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'lib/models/store_order.dart', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'linux/flutter/generated_plugin_registrant.cc', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'linux/flutter/generated_plugins.cmake', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'macos/Flutter/GeneratedPluginRegistrant.swift', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'macos/Runner/DebugProfile.entitlements', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'macos/Runner/Release.entitlements', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'pubspec.lock', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'pubspec.yaml', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'test/widget_test.dart', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'windows/flutter/generated_plugin_registrant.cc', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'windows/flutter/generated_plugins.cmake', LF will be replaced by CRLF the next time Git touches it
[1mdiff --git a/README.md b/README.md[m
[1mindex f43b522..7c669d2 100644[m
Binary files a/README.md and b/README.md differ
[1mdiff --git a/android/app/src/main/AndroidManifest.xml b/android/app/src/main/AndroidManifest.xml[m
[1mindex 96a724a..e1ad98b 100644[m
[1m--- a/android/app/src/main/AndroidManifest.xml[m
[1m+++ b/android/app/src/main/AndroidManifest.xml[m
[36m@@ -2,7 +2,7 @@[m
     <uses-permission android:name="android.permission.INTERNET" />[m
 [m
     <application[m
[31m-        android:label="herbal_store"[m
[32m+[m[32m        android:label="Herbify"[m
         android:name="${applicationName}"[m
         android:icon="@mipmap/ic_launcher">[m
         <activity[m
[1mdiff --git a/lib/data/product_catalog.dart b/lib/data/product_catalog.dart[m
[1mdeleted file mode 100644[m
[1mindex 52f5356..0000000[m
[1m--- a/lib/data/product_catalog.dart[m
[1m+++ /dev/null[m
[36m@@ -1,776 +0,0 @@[m
[31m-import 'package:flutter/material.dart';[m
[31m-[m
[31m-import '../models/product.dart';[m
[31m-[m
[31m-final productCatalog = <Product>[[m
[31m-  Product([m
[31m-    id: 'ispagol-boosi',[m
[31m-    name: 'Ispagol Boosi',[m
[31m-    category: ProductCategory.herbs,[m
[31m-    priceRupees: 600,[m
[31m-    detail: 'Ispagol Boosi • 100g',[m
[31m-    icon: Icons.grass,[m
[31m-    color: Color(0xFF78966A),[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'aamla-indian',[m
[31m-    name: 'Aamla Indian',[m
[31m-    category: ProductCategory.herbs,[m
[31m-    priceRupees: 200,[m
[31m-    detail: 'Aamla Indian • 100g',[m
[31m-    icon: Icons.spa,[m
[31m-    color: Color(0xFF6D9B67),[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'hareer',[m
[31m-    name: 'Hareer',[m
[31m-    category: ProductCategory.herbs,[m
[31m-    priceRupees: 150,[m
[31m-    detail: 'Hareer • 100g',[m
[31m-    icon: Icons.eco,[m
[31m-    color: Color(0xFF9C8763),[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'ajwain-desi',[m
[31m-    name: 'Ajwain Desi',[m
[31m-    category: ProductCategory.herbs,[m
[31m-    priceRupees: 80,[m
[31m-    detail: 'Ajwain Desi • 100g',[m
[31m-    icon: Icons.local_florist,[m
[31m-    color: Color(0xFFB06C4E),[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'badyan-sonf',[m
[31m-    name: 'Badyan Sonf',[m
[31m-    category: ProductCategory.herbs,[m
[31m-    priceRupees: 100,[m
[31m-    detail: 'Badyan Sonf • 100g',[m
[31m-    icon: Icons.grass,[m
[31m-    color: Color(0xFFBC8E3E),[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'sundh',[m
[31m-    name: 'Sundh',[m
[31m-    category: ProductCategory.herbs,[m
[31m-    priceRupees: 240,[m
[31m-    detail: 'Sundh • 100g',[m
[31m-    icon: Icons.spa,[m
[31m-    color: Color(0xFFCC8650),[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'phool-makhana',[m
[31m-    name: 'Phool Makhana',[m
[31m-    category: ProductCategory.herbs,[m
[31m-    priceRupees: 1500,[m
[31m-    priceUnit: '250gm',[m
[31m-    detail: 'Phool Makhana • 250gm',[m
[31m-    icon: Icons.spa,[m
[31m-    color: Color(0xFFBC8E3E),[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'chia-seeds',[m
[31m-    name: 'Chia Seeds',[m
[31m-    category: ProductCategory.herbs,[m
[31m-    priceRupees: 800,[m
[31m-    priceUnit: '250gm',[m
[31m-    detail: 'Chia Seeds • 250gm',[m
[31m-    icon: Icons.grass,[m
[31m-    color: Color(0xFF78966A),[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'hibiscus-flower-tea',[m
[31m-    name: 'Hibiscus Flower / Tea',[m
[31m-    category: ProductCategory.herbs,[m
[31m-    priceRupees: 200,[m
[31m-    priceUnit: '50gm',[m
[31m-    detail: 'Hibiscus flower and tea • 50gm',[m
[31m-    icon: Icons.local_florist,[m
[31m-    color: Color(0xFFB06C4E),[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'lavender-flower-ustakhadoos',[m
[31m-    name: 'Lavender Flower (Ustakhadoos)',[m
[31m-    category: ProductCategory.herbs,[m
[31m-    priceRupees: 200,[m
[31m-    priceUnit: '50gm',[m
[31m-    detail: 'Lavender flower / Ustakhadoos • 50gm',[m
[31m-    icon: Icons.local_florist,[m
[31m-    color: Color(0xFF9F815E),[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'tulsi-tea-blend',[m
[31m-    name: 'Tulsi Tea Blend',[m
[31m-    category: ProductCategory.packedItems,[m
[31m-    priceRupees: 320,[m
[31m-    detail: 'Holy basil • 20 bags',[m
[31m-    icon: Icons.local_cafe,[m
[31m-    color: Color(0xFF9C8763),[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'herbal-chai',[m
[31m-    name: 'Herbal Chai',[m
[31m-    category: ProductCategory.packedItems,[m
[31m-    priceRupees: 295,[m
[31m-    detail: 'Aromatic blend • 150g',[m
[31m-    icon: Icons.coffee,[m
[31m-    color: Color(0xFFB06C4E),[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'ashwagandha-gold',[m
[31m-    name: 'Ashwagandha Gold',[m
[31m-    category: ProductCategory.premiumProducts,[m
[31m-    priceRupees: 890,[m
[31m-    detail: 'Root extract • 60 caps',[m
[31m-    icon: Icons.auto_awesome,[m
[31m-    color: Color(0xFFBC8E3E),[m
[31m-    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS9DNqBi6JSrblVp6EhXbNsnv0VzbNP8r5EO7xweiLXgQ&s',[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'forest-honey',[m
[31m-    name: 'Forest Honey',[m
[31m-    category: ProductCategory.premiumProducts,[m
[31m-    priceRupees: 760,[m
[31m-    detail: 'Raw wild honey • 250g',[m
[31m-    icon: Icons.water_drop,[m
[31m-    color: Color(0xFFCC8650),[m
[31m-    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSDN-6bgLaB_HWFOHMrwScF6U827R3P6OLA9in_bZyNaA&s=10',[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'honey-bari',[m
[31m-    name: 'Honey Bari',[m
[31m-    category: ProductCategory.premiumProducts,[m
[31m-    priceRupees: 2000,[m
[31m-    detail: 'Honey Bari • 250gm',[m
[31m-    icon: Icons.water_drop,[m
[31m-    color: Color(0xFFD49A3A),[m
[31m-    imageUrl: 'https://images.unsplash.com/photo-1471943311424-646960669fbc?auto=format&fit=crop&w=1200&q=90',[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'honey-phalai',[m
[31m-    name: 'Honey Phalai',[m
[31m-    category: ProductCategory.premiumProducts,[m
[31m-    priceRupees: 1000,[m
[31m-    detail: 'Honey Phalai • 250gm',[m
[31m-    icon: Icons.water_drop,[m
[31m-    color: Color(0xFFE0A84E),[m
[31m-    imageUrl: 'https://images.unsplash.com/photo-1558642452-9d2a7deb7f62?auto=format&fit=crop&w=1200&q=90',[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'safron-zafran',[m
[31m-    name: 'Safron (Zafran)',[m
[31m-    category: ProductCategory.premiumProducts,[m
[31m-    priceRupees: 1500,[m
[31m-    priceUnit: 'gm',[m
[31m-    detail: 'Safron (Zafran) • 1gm',[m
[31m-    icon: Icons.local_florist,[m
[31m-    color: Color(0xFFD88332),[m
[31m-    imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTbzjGJWBKwXKy1AJWUhxX6jFzG5eMaoEZ4TmGC6wkMmg&s=10',[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'kastoori-musk',[m
[31m-    name: 'Kastoori Musk',[m
[31m-    category: ProductCategory.premiumProducts,[m
[31m-    priceRupees: 15000,[m
[31m-    priceUnit: 'gm',[m
[31m-    detail: 'Kastoori Musk • 1gm',[m
[31m-    icon: Icons.auto_awesome,[m
[31m-    color: Color(0xFF886A54),[m
[31m-    imageUrl: 'https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?auto=format&fit=crop&w=1200&q=90',[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'salab-misri',[m
[31m-    name: 'Salab Misri',[m
[31m-    category: ProductCategory.premiumProducts,[m
[31m-    priceRupees: 850,[m
[31m-    priceUnit: '10gm',[m
[31m-    detail: 'Salab Misri • 10gm',[m
[31m-    icon: Icons.spa,[m
[31m-    color: Color(0xFFC7A875),[m
[31m-    imageUrl: 'https://images.unsplash.com/photo-1596040033229-a9821ebd058d?auto=format&fit=crop&w=1200&q=90',[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'salab-panja',[m
[31m-    name: 'Salab Panja',[m
[31m-    category: ProductCategory.premiumProducts,[m
[31m-    priceRupees: 750,[m
[31m-    priceUnit: '10gm',[m
[31m-    detail: 'Salab Panja • 10gm',[m
[31m-    icon: Icons.spa,[m
[31m-    color: Color(0xFF9F815E),[m
[31m-    imageUrl: 'https://images.unsplash.com/photo-1532336414038-cf19250c5757?auto=format&fit=crop&w=1200&q=90',[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'hing-afghani',[m
[31m-    name: 'Hing Afghani',[m
[31m-    category: ProductCategory.premiumProducts,[m
[31m-    priceRupees: 500,[m
[31m-    priceUnit: '10gm',[m
[31m-    detail: 'Hing Afghani • 10gm',[m
[31m-    icon: Icons.grass,[m
[31m-    color: Color(0xFFA88D58),[m
[31m-    imageUrl: 'https://images.unsplash.com/photo-1599909533730-f9d4c7f1c4b2?auto=format&fit=crop&w=1200&q=90',[m
[31m-  ),[m
[31m-  Product([m
[31m-    id: 'ragh-mahi',[m
[31m-    name: 'Ragh Mahi',[m
[31m-    category: ProductCategory.premiumProducts,[m
[31m-    priceRupees: 3000,[m
[31m-    priceUnit: '10gm',[m
[31m-    detail: 'Ragh Mahi • 10gm',[m
[31m-    icon: Icons.eco,[m
[31m-    color: Color(0xFF6B7C60),[m
[31m-    imageUrl: 'https://images.unsplash.com/photo-1515586000433-45406d8e6662?auto=format&fit=crop&w=1200&q=90',[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-pachnol-100',[m
[31m-    'Pachnol',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '100 pills',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF78966A),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-qurs-alkali-200',[m
[31m-    'Qurs Alkali',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '200 tablets',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF6D9B67),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-jawarish-jalinus-60',[m
[31m-    'Jawarish Jalinus',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '60gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF9C8763),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-jawarish-jalinus-125',[m
[31m-    'Jawarish Jalinus',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF9C8763),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-jawarish-jalinus-1kg',[m
[31m-    'Jawarish Jalinus',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF9C8763),[m
[31m-    manufacturer: 'Ajmal Dawakhana',[m
[31m-    imageUrl: 'https://www.ajmal.pk/cdn/shop/files/Jawarish_Jalinoos_1000gm.png?v=1747394991&width=1600',[m
[31m-    imageSourceUrl: 'https://www.ajmal.pk/products/jawarish-jalinus',[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-majun-dabidul-ward-125',[m
[31m-    'Majun Dabidul Ward',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFB06C4E),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-majun-dabidul-ward-1kg',[m
[31m-    'Majun Dabidul Ward',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFB06C4E),[m
[31m-    manufacturer: 'Ajmal Dawakhana',[m
[31m-    imageUrl: 'https://www.ajmal.pk/cdn/shop/files/Majun_Dabeedul_Ward_-_Jar_1000_Gram.jpg?v=1738653217&width=1600',[m
[31m-    imageSourceUrl: 'https://www.ajmal.pk/products/majun-dabeed-ul-ward',[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-jawarish-kamuni-125',[m
[31m-    'Jawarish Kamuni',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFBC8E3E),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-jawarish-kamuni-250',[m
[31m-    'Jawarish Kamuni',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '250gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFBC8E3E),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-jawarish-kamuni-1kg',[m
[31m-    'Jawarish Kamuni',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFBC8E3E),[m
[31m-    manufacturer: 'Ajmal Dawakhana',[m
[31m-    imageUrl: 'https://www.ajmal.pk/cdn/shop/files/Jawarish_Kamuni_1000_grm.jpg?v=1738661395&width=1600',[m
[31m-    imageSourceUrl: 'https://www.ajmal.pk/products/jawarish-kamuni',[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-jawarish-anarain-125',[m
[31m-    'Jawarish Anarain',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFCC8650),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-jawarish-anarain-1kg',[m
[31m-    'Jawarish Anarain',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFCC8650),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-majun-falasfa-125',[m
[31m-    'Majun Falasfa',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFD49A3A),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-majun-falasfa-1kg',[m
[31m-    'Majun Falasfa',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFD49A3A),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-habub-muqawwi-meda-100',[m
[31m-    'Habub Muqawwi Meda',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '100 pills',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF886A54),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-habub-muqawwi-meda-400',[m
[31m-    'Habub Muqawwi Meda',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '400 pills',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF886A54),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'stomach-arq-badyan-500',[m
[31m-    'Arq Badyan',[m
[31m-    ProductCategory.stomachCare,[m
[31m-    '500ml',[m
[31m-    Icons.local_drink_outlined,[m
[31m-    Color(0xFF6B7C60),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'digestive-sharbat-belgiri-50',[m
[31m-    'Sharbat Belgiri',[m
[31m-    ProductCategory.digestiveCare,[m
[31m-    '50 tablets',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF78966A),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'digestive-habbe-muqil-50',[m
[31m-    'Habbe Muqil',[m
[31m-    ProductCategory.digestiveCare,[m
[31m-    '50 tablets',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF6D9B67),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'digestive-itrifal-muqil-125',[m
[31m-    'Itrifal Muqil',[m
[31m-    ProductCategory.digestiveCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF9C8763),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'digestive-itrifal-muqil-1kg',[m
[31m-    'Itrifal Muqil',[m
[31m-    ProductCategory.digestiveCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF9C8763),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'digestive-pech-25',[m
[31m-    'Pech',[m
[31m-    ProductCategory.digestiveCare,[m
[31m-    '25 tablets',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFB06C4E),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'digestive-majun-sangdana-murgh',[m
[31m-    'Majun Sangdana Murgh',[m
[31m-    ProductCategory.digestiveCare,[m
[31m-    'Pack size not specified',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFBC8E3E),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'digestive-hamdoroid-capsule-50',[m
[31m-    'Hamdoroid Capsule',[m
[31m-    ProductCategory.digestiveCare,[m
[31m-    '50 capsules',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFCC8650),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'digestive-hamdoroid-ointment-50',[m
[31m-    'Hamdoroid Ointment',[m
[31m-    ProductCategory.digestiveCare,[m
[31m-    '50gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFD49A3A),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'digestive-habbe-bawaseer-badi-50',[m
[31m-    'Habbe Bawaseer Badi',[m
[31m-    ProductCategory.digestiveCare,[m
[31m-    '50 pills',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF886A54),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'digestive-habbe-bawaseer-khooni-50',[m
[31m-    'Habbe Bawaseer Khooni',[m
[31m-    ProductCategory.digestiveCare,[m
[31m-    '50 tablets',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF6B7C60),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'digestive-qurs-tinkar-100',[m
[31m-    'Qurs Tinkar',[m
[31m-    ProductCategory.digestiveCare,[m
[31m-    '100 tablets',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF78966A),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'digestive-qurs-mulayyan-200',[m
[31m-    'Qurs Mulayyan',[m
[31m-    ProductCategory.digestiveCare,[m
[31m-    '200 tablets',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF6D9B67),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'liver-jigreen-200',[m
[31m-    'Jigreen',[m
[31m-    ProductCategory.liverCare,[m
[31m-    '200ml',[m
[31m-    Icons.local_drink_outlined,[m
[31m-    Color(0xFF9C8763),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'liver-habbe-kabib-naushadri-100',[m
[31m-    'Habbe Kabib Naushadri',[m
[31m-    ProductCategory.liverCare,[m
[31m-    '100 tablets',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFB06C4E),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'liver-habbe-kabib-naushadri-400',[m
[31m-    'Habbe Kabib Naushadri',[m
[31m-    ProductCategory.liverCare,[m
[31m-    '400 tablets',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFB06C4E),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'liver-sharbat-bazoori-motadil-200',[m
[31m-    'Sharbat Bazoori Motadil',[m
[31m-    ProductCategory.liverCare,[m
[31m-    '200ml',[m
[31m-    Icons.local_drink_outlined,[m
[31m-    Color(0xFFBC8E3E),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'liver-sharbat-bazoori-motadil-500',[m
[31m-    'Sharbat Bazoori Motadil',[m
[31m-    ProductCategory.liverCare,[m
[31m-    '500ml',[m
[31m-    Icons.local_drink_outlined,[m
[31m-    Color(0xFFBC8E3E),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'liver-arq-makoh-500',[m
[31m-    'Arq Makoh',[m
[31m-    ProductCategory.liverCare,[m
[31m-    '500ml',[m
[31m-    Icons.local_drink_outlined,[m
[31m-    Color(0xFFCC8650),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'liver-arq-kasni-500',[m
[31m-    'Arq Kasni',[m
[31m-    ProductCategory.liverCare,[m
[31m-    '500ml',[m
[31m-    Icons.local_drink_outlined,[m
[31m-    Color(0xFFD49A3A),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'liver-dolabi-45',[m
[31m-    'Dolabi',[m
[31m-    ProductCategory.liverCare,[m
[31m-    '45 tablets',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF886A54),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-khamira-gawzaban-ambari-60',[m
[31m-    'Khamira Gawzaban Ambari',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '60gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF6B7C60),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-khamira-gawzaban-ambari-125',[m
[31m-    'Khamira Gawzaban Ambari',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF6B7C60),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-khamira-gawzaban-ambari-1kg',[m
[31m-    'Khamira Gawzaban Ambari',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF6B7C60),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-itrifal-muqawwi-dimagh-125',[m
[31m-    'Itrifal Muqawwi Dimagh',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF78966A),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-itrifal-muqawwi-dimagh-1kg',[m
[31m-    'Itrifal Muqawwi Dimagh',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF78966A),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-habbe-azaraqi-100',[m
[31m-    'Habbe Azaraqi',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '100 pills',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF6D9B67),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-roghan-khashkhash-25',[m
[31m-    'Roghan Khashkhash',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '25ml',[m
[31m-    Icons.water_drop_outlined,[m
[31m-    Color(0xFF9C8763),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-roghan-kadu-50',[m
[31m-    'Roghan Kadu',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '50ml',[m
[31m-    Icons.water_drop_outlined,[m
[31m-    Color(0xFFB06C4E),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-iksir-shifa',[m
[31m-    'Iksir Shifa',[m
[31m-    ProductCategory.brainCare,[m
[31m-    'Pack size not specified',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFBC8E3E),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-itrifal-mulayyan-125',[m
[31m-    'Itrifal Mulayyan',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFCC8650),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-itrifal-mulayyan-1kg',[m
[31m-    'Itrifal Mulayyan',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFCC8650),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-majun-azaraqi-60',[m
[31m-    'Majun Azaraqi',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '60gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFD49A3A),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-majun-azaraqi-1kg',[m
[31m-    'Majun Azaraqi',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFD49A3A),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-itrifal-zamani-125',[m
[31m-    'Itrifal Zamani',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF886A54),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-itrifal-zamani-1kg',[m
[31m-    'Itrifal Zamani',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF886A54),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-itrifal-kishneezi-125',[m
[31m-    'Itrifal Kishneezi',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF6B7C60),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'brain-itrifal-kishneezi-1kg',[m
[31m-    'Itrifal Kishneezi',[m
[31m-    ProductCategory.brainCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF6B7C60),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'joints-roghan-sunjan-25',[m
[31m-    'Roghan Sunjan',[m
[31m-    ProductCategory.jointCare,[m
[31m-    '25ml',[m
[31m-    Icons.water_drop_outlined,[m
[31m-    Color(0xFF78966A),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'joints-roghan-surkh-25',[m
[31m-    'Roghan Surkh',[m
[31m-    ProductCategory.jointCare,[m
[31m-    '25ml',[m
[31m-    Icons.water_drop_outlined,[m
[31m-    Color(0xFF6D9B67),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'joints-majun-auja-125',[m
[31m-    'Majun Auja',[m
[31m-    ProductCategory.jointCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF9C8763),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'joints-majun-auja-1kg',[m
[31m-    'Majun Auja',[m
[31m-    ProductCategory.jointCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF9C8763),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'joints-habbe-asgand-50',[m
[31m-    'Habbe Asgand',[m
[31m-    ProductCategory.jointCare,[m
[31m-    '50 tablets',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFB06C4E),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'joints-aujai-50',[m
[31m-    'Aujai',[m
[31m-    ProductCategory.jointCare,[m
[31m-    '50 capsules',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFBC8E3E),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'joints-majun-chobchini-125',[m
[31m-    'Majun Chobchini',[m
[31m-    ProductCategory.jointCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFCC8650),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'joints-majun-chobchini-1kg',[m
[31m-    'Majun Chobchini',[m
[31m-    ProductCategory.jointCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFCC8650),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'joints-habbe-suranjan-100',[m
[31m-    'Habbe Suranjan',[m
[31m-    ProductCategory.jointCare,[m
[31m-    '100 tablets',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFFD49A3A),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'joints-majun-suranjan-125',[m
[31m-    'Majun Suranjan',[m
[31m-    ProductCategory.jointCare,[m
[31m-    '125gm',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF886A54),[m
[31m-  ),[m
[31m-  _medicine([m
[31m-    'joints-majun-suranjan-1kg',[m
[31m-    'Majun Suranjan',[m
[31m-    ProductCategory.jointCare,[m
[31m-    '1kg',[m
[31m-    Icons.medication_outlined,[m
[31m-    Color(0xFF6B7C60),[m
[31m-  ),[m
[31m-];[m
[31m-[m
[31m-Product _medicine([m
[31m-  String id,[m
[31m-  String name,[m
[31m-  ProductCategory category,[m
[31m-  String packageSize,[m
[31m-  IconData icon,[m
[31m-  Color color, {[m
[31m-  String? manufacturer,[m
[31m-  String? imageUrl,[m
[31m-  String? imageSourceUrl,[m
[31m-}) => Product([m
[31m-  id: id,[m
[31m-  name: name,[m
[31m-  category: category,[m
[31m-  priceRupees: null,[m
[31m-  detail: '$name • $packageSize',[m
[31m-  icon: icon,[m
[31m-  color: color,[m
[31m-  manufacturer: manufacturer,[m
[31m-  imageUrl: imageUrl,[m
[31m-  imageSourceUrl: imageSourceUrl,[m
[31m-);[m
[1mdiff --git a/lib/main.dart b/lib/main.dart[m
[1mindex 332dd33..baa4aee 100644[m
[1m--- a/lib/main.dart[m
[1m+++ b/lib/main.dart[m
[36m@@ -1,1350 +1,102 @@[m
 import 'package:flutter/material.dart';[m
[32m+[m[32mimport 'package:provider/provider.dart';[m
[32m+[m[32mimport 'package:supabase_flutter/supabase_flutter.dart';[m
[32m+[m
[32m+[m[32mimport 'config.dart';[m
[32m+[m[32mimport 'services/demo_store_api.dart';[m
[32m+[m[32mimport 'services/store_api.dart';[m
[32m+[m[32mimport 'services/supabase_store_api.dart';[m
[32m+[m[32mimport 'state/cart_controller.dart';[m
[32m+[m[32mimport 'state/catalog_controller.dart';[m
[32m+[m[32mimport 'state/favorites_controller.dart';[m
[32m+[m[32mimport 'state/nav_controller.dart';[m
[32m+[m[32mimport 'state/orders_controller.dart';[m
[32m+[m[32mimport 'state/session_controller.dart';[m
[32m+[m[32mimport 'ui/screens/app_shell.dart';[m
[32m+[m[32mimport 'ui/theme.dart';[m
[32m+[m
[32m+[m[32mFuture<StoreApi> _createStoreApi() async {[m
[32m+[m[32m  if (!AppConfig.isConfigured) {[m
[32m+[m[32m    return DemoStoreApi();[m
[32m+[m[32m  }[m
[32m+[m
[32m+[m[32m  try {[m
[32m+[m[32m    await Supabase.initialize([m
[32m+[m[32m      url: AppConfig.supabaseUrl,[m
[32m+[m[32m      anonKey: AppConfig.supabaseAnonKey,[m
[32m+[m[32m    );[m
[32m+[m[32m    return SupabaseStoreApi(Supabase.instance.client);[m
[32m+[m[32m  } catch (_) {[m
[32m+[m[32m    return DemoStoreApi();[m
[32m+[m[32m  }[m
[32m+[m[32m}[m
 [m
[31m-import 'models/product.dart';[m
[31m-import 'models/store_order.dart';[m
[31m-import 'services/store_controller.dart';[m
[31m-[m
[31m-enum BrowseTab {[m
[31m-  all('ALL'),[m
[31m-  herbs('HERBS'),[m
[31m-  packedItems('PACKED ITEMS'),[m
[31m-  premiumProducts('PREMIUM PRODUCTS'),[m
[31m-  medicines('MEDICINES');[m
[31m-[m
[31m-  const BrowseTab(this.label);[m
[32m+[m[32mFuture<void> main() async {[m
[32m+[m[32m  WidgetsFlutterBinding.ensureInitialized();[m
 [m
[31m-  final String label;[m
[32m+[m[32m  final api = await _createStoreApi();[m
[32m+[m[32m  runApp(HerbifyApp(api: api));[m
 }[m
 [m
[31m-void main() {[m
[31m-  runApp(const HerbalStoreApp());[m
[31m-}[m
[32m+[m[32m/// The customer storefront. Store management is NOT part of this app —[m
[32m+[m[32m/// it lives in the separate admin panel (admin_panel/ folder).[m
[32m+[m[32mclass HerbifyApp extends StatefulWidget {[m
[32m+[m[32m  const HerbifyApp({super.key, required this.api, this.cartStorage});[m
 [m
[31m-class HerbalStoreApp extends StatelessWidget {[m
[31m-  const HerbalStoreApp({super.key});[m
[32m+[m[32m  final StoreApi api;[m
[32m+[m[32m  final CartStorage? cartStorage;[m
 [m
   @override[m
[31m-  Widget build(BuildContext context) {[m
[31m-    return MaterialApp([m
[31m-      title: 'Herbify',[m
[31m-      debugShowCheckedModeBanner: false,[m
[31m-      theme: ThemeData([m
[31m-        useMaterial3: true,[m
[31m-        scaffoldBackgroundColor: const Color(0xFFF6F3EB),[m
[31m-        colorScheme: ColorScheme.fromSeed([m
[31m-          seedColor: const Color(0xFF284E3A),[m
[31m-          primary: const Color(0xFF284E3A),[m
[31m-          secondary: const Color(0xFFD47B49),[m
[31m-          surface: const Color(0xFFF6F3EB),[m
[31m-        ),[m
[31m-        fontFamily: 'Georgia',[m
[31m-      ),[m
[31m-      home: const StoreHomePage(),[m
[31m-    );[m
[31m-  }[m
[32m+[m[32m  State<HerbifyApp> createState() => _HerbifyAppState();[m
 }[m
 [m
[31m-class StoreHomePage extends StatefulWidget {[m
[31m-  const StoreHomePage({super.key});[m
[32m+[m[32mclass _HerbifyAppState extends State<HerbifyApp> {[m
[32m+[m[32m  late final CatalogController _catalog;[m
[32m+[m[32m  late final SessionController _session;[m
[32m+[m[32m  late final CartController _cart;[m
[32m+[m[32m  late final FavoritesController _favorites;[m
[32m+[m[32m  late final OrdersController _orders;[m
[32m+[m[32m  late final NavController _nav;[m
 [m
   @override[m
[31m-  State<StoreHomePage> createState() => _StoreHomePageState();[m
[31m-}[m
[31m-[m
[31m-class _StoreHomePageState extends State<StoreHomePage> {[m
[31m-  static const _homeCategories = [[m
[31m-    ProductCategory.herbs,[m
[31m-    ProductCategory.packedItems,[m
[31m-    ProductCategory.premiumProducts,[m
[31m-  ];[m
[31m-[m
[31m-  int _selectedCategory = 0;[m
[31m-  int _selectedPage = 0;[m
[31m-  String _query = '';[m
[31m-  BrowseTab _browseTab = BrowseTab.all;[m
[31m-  ProductCategory _selectedMedicineCategory = ProductCategory.stomachCare;[m
[31m-  late final StoreController _store = StoreController()[m
[31m-    ..addListener(_handleStoreChanged);[m
[31m-  bool _showAdminPanel = false;[m
[31m-  OrderStatus? _adminStatusFilter;[m
[31m-[m
[31m-  List<Product> get _visibleProducts {[m
[31m-    if (_selectedPage == 1 && _query.trim().isNotEmpty) {[m
[31m-      return _store.productsFor(ProductCategory.herbs, _query);[m
[31m-    }[m
[31m-    if (_selectedPage == 0) {[m
[31m-      return _store.productsFor(_homeCategories[_selectedCategory], '');[m
[31m-    }[m
[31m-    if (_browseTab == BrowseTab.medicines) {[m
[31m-      return _store.productsFor(_selectedMedicineCategory, '');[m
[31m-    }[m
[31m-    return switch (_browseTab) {[m
[31m-      BrowseTab.all => _store.products,[m
[31m-      BrowseTab.herbs => _store.productsFor(ProductCategory.herbs, ''),[m
[31m-      BrowseTab.packedItems => _store.productsFor([m
[31m-        ProductCategory.packedItems,[m
[31m-        '',[m
[31m-      ),[m
[31m-      BrowseTab.premiumProducts => _store.productsFor([m
[31m-        ProductCategory.premiumProducts,[m
[31m-        '',[m
[31m-      ),[m
[31m-      BrowseTab.medicines => const [],[m
[31m-    };[m
[31m-  }[m
[31m-[m
[31m-  int get _cartCount => _store.cartCount;[m
[31m-[m
[31m-  int get _cartTotal => _store.cartTotalRupees;[m
[31m-[m
[31m-  void _handleStoreChanged() {[m
[31m-    if (mounted) setState(() {});[m
[31m-  }[m
[31m-[m
[31m-  void _addToCart(Product product) {[m
[31m-    _store.addToCart(product.id);[m
[32m+[m[32m  void initState() {[m
[32m+[m[32m    super.initState();[m
[32m+[m[32m    _catalog = CatalogController(widget.api)..load();[m
[32m+[m[32m    _session = SessionController(widget.api);[m
[32m+[m[32m    _cart = CartController(_catalog, storage: widget.cartStorage);[m
[32m+[m[32m    _favorites = FavoritesController(widget.api, _session);[m
[32m+[m[32m    _orders = OrdersController(widget.api, _session);[m
[32m+[m[32m    _nav = NavController();[m
   }[m
 [m
   @override[m
   void dispose() {[m
[31m-    _store[m
[31m-      ..removeListener(_handleStoreChanged)[m
[31m-      ..dispose();[m
[32m+[m[32m    _orders.dispose();[m
[32m+[m[32m    _favorites.dispose();[m
[32m+[m[32m    _cart.dispose();[m
[32m+[m[32m    _session.dispose();[m
[32m+[m[32m    _catalog.dispose();[m
[32m+[m[32m    _nav.dispose();[m
     super.dispose();[m
   }[m
 [m
   @override[m
   Widget build(BuildContext context) {[m
[31m-    return Scaffold([m
[31m-      body: SafeArea([m
[31m-        child: switch (_selectedPage) {[m
[31m-          0 => _buildCatalogPage(isBrowse: false),[m
[31m-          1 => _buildCatalogPage(isBrowse: true),[m
[31m-          2 => _buildOrdersPage(),[m
[31m-          _ => _buildProfilePage(),[m
[31m-        },[m
[31m-      ),[m
[31m-      bottomNavigationBar: _buildBottomNavigation(),[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildCatalogPage({required bool isBrowse}) {[m
[31m-    final products = _visibleProducts;[m
[31m-    return CustomScrollView([m
[31m-      slivers: [[m
[31m-        SliverPadding([m
[31m-          padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),[m
[31m-          sliver: SliverToBoxAdapter(child: _buildHeader()),[m
[31m-        ),[m
[31m-        if (!isBrowse)[m
[31m-          SliverPadding([m
[31m-            padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),[m
[31m-            sliver: SliverToBoxAdapter(child: _buildHero()),[m
[31m-          ),[m
[31m-        SliverPadding([m
[31m-          padding: EdgeInsets.fromLTRB(24, isBrowse ? 28 : 28, 24, 12),[m
[31m-          sliver: SliverToBoxAdapter([m
[31m-            child: _buildSectionHeading(isBrowse: isBrowse),[m
[31m-          ),[m
[31m-        ),[m
[31m-        SliverPadding([m
[31m-          padding: const EdgeInsets.symmetric(horizontal: 24),[m
[31m-          sliver: SliverToBoxAdapter([m
[31m-            child: isBrowse ? _buildBrowseTabs() : _buildHomeCategoryTabs(),[m
[31m-          ),[m
[31m-        ),[m
[31m-        if (isBrowse && _browseTab == BrowseTab.medicines)[m
[31m-          SliverPadding([m
[31m-            padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),[m
[31m-            sliver: SliverToBoxAdapter(child: _buildMedicineCategoryTabs()),[m
[31m-          ),[m
[31m-        if (products.isEmpty)[m
[31m-          const SliverFillRemaining([m
[31m-            hasScrollBody: false,[m
[31m-            child: Padding([m
[31m-              padding: EdgeInsets.all(24),[m
[31m-              child: _EmptyPanel([m
[31m-                icon: Icons.search_off,[m
[31m-                title: 'No products found',[m
[31m-                message: 'Try another search or category.',[m
[31m-              ),[m
[31m-            ),[m
[31m-          )[m
[31m-        else[m
[31m-          SliverPadding([m
[31m-            padding: const EdgeInsets.fromLTRB(24, 18, 24, 36),[m
[31m-            sliver: SliverGrid([m
[31m-              delegate: SliverChildBuilderDelegate([m
[31m-                (context, index) => _buildProductCard(products[index]),[m
[31m-                childCount: products.length,[m
[31m-              ),[m
[31m-              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent([m
[31m-                maxCrossAxisExtent: 290,[m
[31m-                mainAxisExtent: 315,[m
[31m-                crossAxisSpacing: 16,[m
[31m-                mainAxisSpacing: 18,[m
[31m-              ),[m
[31m-            ),[m
[31m-          ),[m
[31m-      ],[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildHeader() {[m
[31m-    return Row([m
[31m-      children: [[m
[31m-        Container([m
[31m-          width: 54,[m
[31m-          height: 54,[m
[31m-          decoration: BoxDecoration([m
[31m-            color: const Color(0xFFE3EBD8),[m
[31m-            borderRadius: BorderRadius.circular(18),[m
[31m-            border: Border.all(color: const Color(0xFFB9CDA9), width: 1.2),[m
[31m-          ),[m
[31m-          child: const Stack([m
[31m-            alignment: Alignment.center,[m
[31m-            children: [[m
[31m-              Icon(Icons.local_florist, size: 25, color: Color(0xFF79A83E)),[m
[31m-              Positioned([m
[31m-                bottom: 7,[m
[31m-                child: Icon(Icons.spa, size: 18, color: Color(0xFF0B4D2B)),[m
[31m-              ),[m
[31m-            ],[m
[31m-          ),[m
[31m-        ),[m
[31m-        const SizedBox(width: 12),[m
[31m-        Column([m
[31m-          crossAxisAlignment: CrossAxisAlignment.start,[m
[31m-          children: [[m
[31m-            RichText([m
[31m-              text: TextSpan([m
[31m-                children: [[m
[31m-                  TextSpan([m
[31m-                    text: 'HERB',[m
[31m-                    style: TextStyle([m
[31m-                      fontSize: 27,[m
[31m-                      fontWeight: FontWeight.w800,[m
[31m-                      letterSpacing: 3.2,[m
[31m-                      color: Color(0xFF284E3A),[m
[31m-                    ),[m
[31m-                  ),[m
[31m-                  TextSpan([m
[31m-                    text: 'IFY',[m
[31m-                    style: TextStyle([m
[31m-                      fontSize: 27,[m
[31m-                      fontWeight: FontWeight.w800,[m
[31m-                      letterSpacing: 3.2,[m
[31m-                      color: Color(0xFFD47B49),[m
[31m-                    ),[m
[31m-                  ),[m
[31m-                ],[m
[31m-              ),[m
[31m-            ),[m
[31m-[m
[31m-            SizedBox(height: 5),[m
[31m-            Text([m
[31m-              'Founder Atabik Zahid',[m
[31m-              style: TextStyle([m
[31m-                fontFamily: 'sans',[m
[31m-                fontSize: 10,[m
[31m-                color: Color(0xFF927E68),[m
[31m-              ),[m
[31m-            ),[m
[31m-            SizedBox(height: 4),[m
[31m-            Text([m
[31m-              'BOTANICAL GOODS',[m
[31m-              style: TextStyle([m
[31m-                fontFamily: 'sans',[m
[31m-                fontSize: 9,[m
[31m-                letterSpacing: 2.1,[m
[31m-                color: Color(0xFF927E68),[m
[31m-              ),[m
[31m-            ),[m
[31m-            SizedBox(height: 8),[m
[31m-            DecoratedBox([m
[31m-              decoration: BoxDecoration([m
[31m-                color: Color(0xFFF0E4D3),[m
[31m-                borderRadius: BorderRadius.all(Radius.circular(20)),[m
[31m-              ),[m
[31m-              child: Padding([m
[31m-                padding: EdgeInsets.symmetric(horizontal: 9, vertical: 4),[m
[31m-                child: Row([m
[31m-                  mainAxisSize: MainAxisSize.min,[m
[31m-                  children: [[m
[31m-                    Icon(Icons.eco, size: 12, color: Color(0xFFD47B49)),[m
[31m-                    SizedBox(width: 4),[m
[31m-                    Text([m
[31m-                      'PURE HERBAL ESSENTIALS',[m
[31m-                      style: TextStyle([m
[31m-                        fontFamily: 'sans',[m
[31m-                        fontSize: 8,[m
[31m-                        fontWeight: FontWeight.w700,[m
[31m-                        letterSpacing: 1.1,[m
[31m-                        color: Color(0xFF8D5A3D),[m
[31m-                      ),[m
[31m-                    ),[m
[31m-                  ],[m
[31m-                ),[m
[31m-              ),[m
[31m-            ),[m
[31m-          ],[m
[31m-        ),[m
[31m-        const Spacer(),[m
[31m-        IconButton([m
[31m-          tooltip: 'Favourites',[m
[31m-          onPressed: _showFavorites,[m
[31m-          icon: const Icon(Icons.favorite_border, color: Color(0xFF284E3A)),[m
[31m-        ),[m
[31m-        Stack([m
[31m-          clipBehavior: Clip.none,[m
[31m-          children: [[m
[31m-            IconButton([m
[31m-              tooltip: 'Shopping bag',[m
[31m-              onPressed: _showCart,[m
[31m-              icon: const Icon([m
[31m-                Icons.shopping_bag_outlined,[m
[31m-                color: Color(0xFF284E3A),[m
[31m-              ),[m
[31m-            ),[m
[31m-            Positioned([m
[31m-              right: 1,[m
[31m-              top: 2,[m
[31m-              child: Container([m
[31m-                width: 17,[m
[31m-                height: 17,[m
[31m-                decoration: const BoxDecoration([m
[31m-                  color: Color(0xFFD47B49),[m
[31m-                  shape: BoxShape.circle,[m
[31m-                ),[m
[31m-                child: Center([m
[31m-                  child: Text([m
[31m-                    '$_cartCount',[m
[31m-                    style: const TextStyle([m
[31m-                      fontFamily: 'sans',[m
[31m-                      color: Colors.white,[m
[31m-                      fontSize: 10,[m
[31m-                      fontWeight: FontWeight.bold,[m
[31m-                    ),[m
[31m-                  ),[m
[31m-                ),[m
[31m-              ),[m
[31m-            ),[m
[31m-          ],[m
[31m-        ),[m
[31m-      ],[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildHero() {[m
[31m-    return Container([m
[31m-      padding: const EdgeInsets.all(26),[m
[31m-      decoration: BoxDecoration([m
[31m-        color: const Color(0xFF284E3A),[m
[31m-        borderRadius: BorderRadius.circular(5),[m
[31m-      ),[m
[31m-      child: Stack([m
[31m-        children: [[m
[31m-          Positioned([m
[31m-            right: -12,[m
[31m-            bottom: -30,[m
[31m-            child: Icon([m
[31m-              Icons.spa,[m
[31m-              size: 175,[m
[31m-              color: Colors.white.withAlpha(18),[m
[31m-            ),[m
[31m-          ),[m
[31m-          Column([m
[31m-            crossAxisAlignment: CrossAxisAlignment.start,[m
[31m-            children: [[m
[31m-              const Text([m
[31m-                'THE RITUAL OF\nROOTED LIVING',[m
[31m-                style: TextStyle([m
[31m-                  color: Color(0xFFF5EAD5),[m
[31m-                  fontSize: 29,[m
[31m-                  height: 1.08,[m
[31m-                  fontWeight: FontWeight.bold,[m
[31m-                ),[m
[31m-              ),[m
[31m-              const SizedBox(height: 12),[m
[31m-              const Text([m
[31m-                'Thoughtfully sourced herbs for your\neveryday wellness ritual.',[m
[31m-                style: TextStyle([m
[31m-                  color: Color(0xFFC6D0BD),[m
[31m-                  fontFamily: 'sans',[m
[31m-                  fontSize: 13,[m
[31m-                  height: 1.5,[m
[31m-                ),[m
[31m-              ),[m
[31m-              const SizedBox(height: 20),[m
[31m-              FilledButton.icon([m
[31m-                onPressed: () => setState(() => _selectedCategory = 0),[m
[31m-                icon: const Icon(Icons.arrow_forward, size: 16),[m
[31m-                label: const Text([m
[31m-                  'EXPLORE COLLECTION',[m
[31m-                  style: TextStyle([m
[31m-                    fontFamily: 'sans',[m
[31m-                    fontSize: 11,[m
[31m-                    letterSpacing: .7,[m
[31m-                  ),[m
[31m-                ),[m
[31m-                style: FilledButton.styleFrom([m
[31m-                  backgroundColor: const Color(0xFFD47B49),[m
[31m-                  foregroundColor: Colors.white,[m
[31m-                  padding: const EdgeInsets.symmetric([m
[31m-                    horizontal: 17,[m
[31m-                    vertical: 13,[m
[31m-                  ),[m
[31m-                  shape: RoundedRectangleBorder([m
[31m-                    borderRadius: BorderRadius.circular(2),[m
[31m-                  ),[m
[31m-                ),[m
[31m-              ),[m
[31m-            ],[m
[31m-          ),[m
[31m-        ],[m
[31m-      ),[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildSectionHeading({required bool isBrowse}) {[m
[31m-    return LayoutBuilder([m
[31m-      builder: (context, constraints) {[m
[31m-        final heading = Text([m
[31m-          isBrowse ? 'BROWSE PRODUCTS' : 'SHOP BY COLLECTION',[m
[31m-          style: const TextStyle([m
[31m-            fontSize: 18,[m
[31m-            fontWeight: FontWeight.bold,[m
[31m-            color: Color(0xFF284E3A),[m
[31m-          ),[m
[31m-        );[m
[31m-        if (!isBrowse) return heading;[m
[31m-[m
[31m-        final searchField = SizedBox([m
[31m-          width: constraints.maxWidth >= 600 ? 260 : constraints.maxWidth,[m
[31m-          height: 38,[m
[31m-          child: TextField([m
[31m-            onChanged: (value) => setState(() => _query = value),[m
[31m-            style: const TextStyle(fontFamily: 'sans', fontSize: 12),[m
[31m-            decoration: InputDecoration([m
[31m-              prefixIcon: const Icon(Icons.search, size: 18),[m
[31m-              hintText: 'Search all products',[m
[31m-              hintStyle: const TextStyle(fontFamily: 'sans', fontSize: 11),[m
[31m-              filled: true,[m
[31m-              fillColor: Colors.white,[m
[31m-              contentPadding: EdgeInsets.zero,[m
[31m-              border: OutlineInputBorder([m
[31m-                borderSide: BorderSide.none,[m
[31m-                borderRadius: BorderRadius.circular(3),[m
[31m-              ),[m
[31m-            ),[m
[31m-          ),[m
[31m-        );[m
[31m-[m
[31m-        if (constraints.maxWidth < 480) {[m
[31m-          return Column([m
[31m-            crossAxisAlignment: CrossAxisAlignment.start,[m
[31m-            children: [heading, const SizedBox(height: 12), searchField],[m
[31m-          );[m
[31m-        }[m
[31m-        return Row(children: [heading, const Spacer(), searchField]);[m
[31m-      },[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildHomeCategoryTabs() {[m
[31m-    return SizedBox([m
[31m-      height: 42,[m
[31m-      child: ListView.separated([m
[31m-        scrollDirection: Axis.horizontal,[m
[31m-        itemCount: _homeCategories.length,[m
[31m-        separatorBuilder: (_, _) => const SizedBox(width: 8),[m
[31m-        itemBuilder: (context, index) {[m
[31m-          final selected = index == _selectedCategory;[m
[31m-          return ChoiceChip([m
[31m-            label: Text([m
[31m-              _homeCategories[index].label,[m
[31m-              style: TextStyle([m
[31m-                fontFamily: 'sans',[m
[31m-                fontSize: 11,[m
[31m-                letterSpacing: .4,[m
[31m-                color: selected ? Colors.white : const Color(0xFF6A7568),[m
[31m-                fontWeight: FontWeight.bold,[m
[31m-              ),[m
[31m-            ),[m
[31m-            selected: selected,[m
[31m-            onSelected: (_) => setState(() => _selectedCategory = index),[m
[31m-            selectedColor: const Color(0xFF284E3A),[m
[31m-            backgroundColor: Colors.white,[m
[31m-            side: BorderSide.none,[m
[31m-            shape: RoundedRectangleBorder([m
[31m-              borderRadius: BorderRadius.circular(2),[m
[31m-            ),[m
[31m-            padding: const EdgeInsets.symmetric(horizontal: 11),[m
[31m-          );[m
[31m-        },[m
[31m-      ),[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildBrowseTabs() {[m
[31m-    return SizedBox([m
[31m-      height: 42,[m
[31m-      child: ListView.separated([m
[31m-        scrollDirection: Axis.horizontal,[m
[31m-        itemCount: BrowseTab.values.length,[m
[31m-        separatorBuilder: (_, _) => const SizedBox(width: 8),[m
[31m-        itemBuilder: (context, index) {[m
[31m-          final tab = BrowseTab.values[index];[m
[31m-          final selected = tab == _browseTab;[m
[31m-          return ChoiceChip([m
[31m-            label: Text([m
[31m-              tab.label,[m
[31m-              style: TextStyle([m
[31m-                fontFamily: 'sans',[m
[31m-                fontSize: 11,[m
[31m-                letterSpacing: .4,[m
[31m-                color: selected ? Colors.white : const Color(0xFF6A7568),[m
[31m-                fontWeight: FontWeight.bold,[m
[31m-              ),[m
[31m-            ),[m
[31m-            selected: selected,[m
[31m-            onSelected: (_) => setState(() => _browseTab = tab),[m
[31m-            selectedColor: const Color(0xFF284E3A),[m
[31m-            backgroundColor: Colors.white,[m
[31m-            side: BorderSide.none,[m
[31m-            shape: RoundedRectangleBorder([m
[31m-              borderRadius: BorderRadius.circular(2),[m
[31m-            ),[m
[31m-            padding: const EdgeInsets.symmetric(horizontal: 11),[m
[31m-          );[m
[31m-        },[m
[31m-      ),[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildMedicineCategoryTabs() {[m
[31m-    final medicineCategories = ProductCategory.values.skip(3).toList();[m
[31m-    return SizedBox([m
[31m-      height: 42,[m
[31m-      child: ListView.separated([m
[31m-        scrollDirection: Axis.horizontal,[m
[31m-        itemCount: medicineCategories.length,[m
[31m-        separatorBuilder: (_, _) => const SizedBox(width: 8),[m
[31m-        itemBuilder: (context, index) {[m
[31m-          final category = medicineCategories[index];[m
[31m-          final selected = category == _selectedMedicineCategory;[m
[31m-          return ChoiceChip([m
[31m-            label: Text(category.label),[m
[31m-            selected: selected,[m
[31m-            onSelected: (_) =>[m
[31m-                setState(() => _selectedMedicineCategory = category),[m
[31m-            selectedColor: const Color(0xFFDCE6D8),[m
[31m-            backgroundColor: Colors.white,[m
[31m-            side: BorderSide.none,[m
[31m-            shape: RoundedRectangleBorder([m
[31m-              borderRadius: BorderRadius.circular(2),[m
[31m-            ),[m
[31m-            padding: const EdgeInsets.symmetric(horizontal: 11),[m
[31m-          );[m
[31m-        },[m
[31m-      ),[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildProductCard(Product product) {[m
[31m-    return Container([m
[31m-      decoration: BoxDecoration([m
[31m-        color: Colors.white,[m
[31m-        borderRadius: BorderRadius.circular(4),[m
[31m-        boxShadow: [[m
[31m-          BoxShadow([m
[31m-            color: const Color(0xFF284E3A).withAlpha(10),[m
[31m-            blurRadius: 12,[m
[31m-            offset: const Offset(0, 4),[m
[31m-          ),[m
[31m-        ],[m
[31m-      ),[m
[31m-      child: Column([m
[31m-        crossAxisAlignment: CrossAxisAlignment.start,[m
[31m-        children: [[m
[31m-          Expanded([m
[31m-            child: Container([m
[31m-              width: double.infinity,[m
[31m-              decoration: BoxDecoration([m
[31m-                color: product.color.withAlpha(35),[m
[31m-                borderRadius: const BorderRadius.vertical([m
[31m-                  top: Radius.circular(4),[m
[31m-                ),[m
[31m-              ),[m
[31m-              child: Stack([m
[31m-                children: [[m
[31m-                  if (product.imageUrl == null)[m
[31m-                    Center([m
[31m-                      child: Icon(product.icon, size: 82, color: product.color),[m
[31m-                    )[m
[31m-                  else[m
[31m-                    Positioned.fill([m
[31m-                      child: ClipRRect([m
[31m-                        borderRadius: const BorderRadius.vertical([m
[31m-                          top: Radius.circular(4),[m
[31m-                        ),[m
[31m-                        child: Image.network([m
[31m-                          product.imageUrl!,[m
[31m-                          fit: BoxFit.cover,[m
[31m-                          errorBuilder: (context, error, stackTrace) => Center([m
[31m-                            child: Icon([m
[31m-                              product.icon,[m
[31m-                              size: 82,[m
[31m-                              color: product.color,[m
[31m-                            ),[m
[31m-                          ),[m
[31m-                        ),[m
[31m-                      ),[m
[31m-                    ),[m
[31m-                  Positioned([m
[31m-                    top: 12,[m
[31m-                    right: 12,[m
[31m-                    child: Material([m
[31m-                      color: Colors.white.withAlpha(225),[m
[31m-                      shape: const CircleBorder(),[m
[31m-                      child: IconButton([m
[31m-                        tooltip: _store.favorites.contains(product.id)[m
[31m-                            ? 'Remove from favourites'[m
[31m-                            : 'Add to favourites',[m
[31m-                        visualDensity: VisualDensity.compact,[m
[31m-                        onPressed: () => _store.toggleFavorite(product.id),[m
[31m-                        icon: Icon([m
[31m-                          _store.favorites.contains(product.id)[m
[31m-                              ? Icons.favorite[m
[31m-                              : Icons.favorite_border,[m
[31m-                          size: 20,[m
[31m-                          color: const Color(0xFF284E3A),[m
[31m-                        ),[m
[31m-                      ),[m
[31m-                    ),[m
[31m-                  ),[m
[31m-                ],[m
[31m-              ),[m
[31m-            ),[m
[31m-          ),[m
[31m-          Padding([m
[31m-            padding: const EdgeInsets.fromLTRB(15, 13, 15, 14),[m
[31m-            child: Column([m
[31m-              crossAxisAlignment: CrossAxisAlignment.start,[m
[31m-              children: [[m
[31m-                Text([m
[31m-                  product.category.label,[m
[31m-                  style: const TextStyle([m
[31m-                    fontFamily: 'sans',[m
[31m-                    fontSize: 9,[m
[31m-                    letterSpacing: 1.2,[m
[31m-                    color: Color(0xFFD47B49),[m
[31m-                    fontWeight: FontWeight.bold,[m
[31m-                  ),[m
[31m-                ),[m
[31m-                const SizedBox(height: 6),[m
[31m-                Text([m
[31m-                  product.name,[m
[31m-                  style: const TextStyle([m
[31m-                    fontSize: 17,[m
[31m-                    fontWeight: FontWeight.bold,[m
[31m-                    color: Color(0xFF284E3A),[m
[31m-                  ),[m
[31m-                ),[m
[31m-                if (product.manufacturer != null) ...[[m
[31m-                  const SizedBox(height: 2),[m
[31m-                  Text([m
[31m-                    product.manufacturer!,[m
[31m-                    style: const TextStyle([m
[31m-                      fontFamily: 'sans',[m
[31m-                      fontSize: 10,[m
[31m-                      color: Color(0xFF829083),[m
[31m-                    ),[m
[31m-                  ),[m
[31m-                ],[m
[31m-                const SizedBox(height: 4),[m
[31m-                Row([m
[31m-                  children: [[m
[31m-                    Expanded([m
[31m-                      child: Text([m
[31m-                        product.detail,[m
[31m-                        maxLines: 1,[m
[31m-                        overflow: TextOverflow.ellipsis,[m
[31m-                        style: const TextStyle([m
[31m-                          fontFamily: 'sans',[m
[31m-                          fontSize: 11,[m
[31m-                          color: Color(0xFF829083),[m
[31m-                        ),[m
[31m-                      ),[m
[31m-                    ),[m
[31m-                    const SizedBox(width: 8),[m
[31m-                    Text([m
[31m-                      product.isPurchasable[m
[31m-                          ? product.displayPrice[m
[31m-                          : 'PRICE PENDING',[m
[31m-                      style: const TextStyle([m
[31m-                        fontFamily: 'sans',[m
[31m-                        fontSize: 10,[m
[31m-                        fontWeight: FontWeight.bold,[m
[31m-                        color: Color(0xFF284E3A),[m
[31m-                      ),[m
[31m-                    ),[m
[31m-                  ],[m
[31m-                ),[m
[31m-                const SizedBox(height: 12),[m
[31m-                SizedBox([m
[31m-                  width: double.infinity,[m
[31m-                  height: 34,[m
[31m-                  child: OutlinedButton.icon([m
[31m-                    onPressed: product.isPurchasable[m
[31m-                        ? () => _addToCart(product)[m
[31m-                        : null,[m
[31m-                    icon: Icon([m
[31m-                      product.isPurchasable ? Icons.add : Icons.info_outline,[m
[31m-                      size: 15,[m
[31m-                    ),[m
[31m-                    label: Text([m
[31m-                      product.isPurchasable[m
[31m-                          ? 'ADD TO BAG'[m
[31m-                          : 'PRICE NOT VERIFIED',[m
[31m-                      style: const TextStyle([m
[31m-                        fontFamily: 'sans',[m
[31m-                        fontSize: 9,[m
[31m-                        letterSpacing: .4,[m
[31m-                      ),[m
[31m-                    ),[m
[31m-                    style: OutlinedButton.styleFrom([m
[31m-                      foregroundColor: const Color(0xFF284E3A),[m
[31m-                      side: const BorderSide(color: Color(0xFFB9C2B5)),[m
[31m-                      shape: RoundedRectangleBorder([m
[31m-                        borderRadius: BorderRadius.circular(2),[m
[31m-                      ),[m
[31m-                    ),[m
[31m-                  ),[m
[31m-                ),[m
[31m-              ],[m
[31m-            ),[m
[31m-          ),[m
[31m-        ],[m
[31m-      ),[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildBottomNavigation() {[m
[31m-    return NavigationBar([m
[31m-      height: 68,[m
[31m-      selectedIndex: _selectedPage,[m
[31m-      onDestinationSelected: (index) => setState(() {[m
[31m-        _selectedPage = index;[m
[31m-        _showAdminPanel = false;[m
[31m-      }),[m
[31m-      backgroundColor: Colors.white,[m
[31m-      indicatorColor: const Color(0xFFDCE6D8),[m
[31m-      destinations: const [[m
[31m-        NavigationDestination([m
[31m-          icon: Icon(Icons.home_outlined),[m
[31m-          selectedIcon: Icon(Icons.home),[m
[31m-          label: 'Home',[m
[31m-        ),[m
[31m-        NavigationDestination([m
[31m-          icon: Icon(Icons.grid_view_outlined),[m
[31m-          label: 'Browse',[m
[31m-        ),[m
[31m-        NavigationDestination([m
[31m-          icon: Icon(Icons.receipt_long_outlined),[m
[31m-          label: 'Orders',[m
[31m-        ),[m
[31m-        NavigationDestination([m
[31m-          icon: Icon(Icons.person_outline),[m
[31m-          label: 'Profile',[m
[31m-        ),[m
[32m+[m[32m    return MultiProvider([m
[32m+[m[32m      providers: [[m
[32m+[m[32m        Provider<StoreApi>.value(value: widget.api),[m
[32m+[m[32m        ChangeNotifierProvider.value(value: _catalog),[m
[32m+[m[32m        ChangeNotifierProvider.value(value: _session),[m
[32m+[m[32m        ChangeNotifierProvider.value(value: _cart),[m
[32m+[m[32m        ChangeNotifierProvider.value(value: _favorites),[m
[32m+[m[32m        ChangeNotifierProvider.value(value: _orders),[m
[32m+[m[32m        ChangeNotifierProvider.value(value: _nav),[m
       ],[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildOrdersPage() {[m
[31m-    return ListView([m
[31m-      padding: const EdgeInsets.all(24),[m
[31m-      children: [[m
[31m-        const Text([m
[31m-          'YOUR ORDERS',[m
[31m-          style: TextStyle([m
[31m-            color: Color(0xFF284E3A),[m
[31m-            fontSize: 22,[m
[31m-            fontWeight: FontWeight.bold,[m
[31m-          ),[m
[31m-        ),[m
[31m-        const SizedBox(height: 8),[m
[31m-        const Text('Track every order you have placed.'),[m
[31m-        const SizedBox(height: 22),[m
[31m-        if (_store.orders.isEmpty)[m
[31m-          const _EmptyPanel([m
[31m-            icon: Icons.receipt_long_outlined,[m
[31m-            title: 'No orders yet',[m
[31m-            message: 'Your placed orders will appear here.',[m
[31m-          )[m
[31m-        else[m
[31m-          for (final order in _store.orders) _buildOrderCard(order),[m
[31m-      ],[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildProfilePage() {[m
[31m-    final pendingCount = _store.orders[m
[31m-        .where((order) => order.status == OrderStatus.pending)[m
[31m-        .length;[m
[31m-    final inProgressCount = _store.orders[m
[31m-        .where([m
[31m-          (order) =>[m
[31m-              order.status == OrderStatus.confirmed ||[m
[31m-              order.status == OrderStatus.preparing ||[m
[31m-              order.status == OrderStatus.shipped,[m
[31m-        )[m
[31m-        .length;[m
[31m-    final completedCount = _store.orders[m
[31m-        .where((order) => order.status == OrderStatus.delivered)[m
[31m-        .length;[m
[31m-[m
[31m-    return ListView([m
[31m-      padding: const EdgeInsets.all(24),[m
[31m-      children: [[m
[31m-        Text([m
[31m-          _showAdminPanel ? 'ADMIN PANEL' : 'YOUR ACCOUNT',[m
[31m-          style: const TextStyle([m
[31m-            color: Color(0xFF284E3A),[m
[31m-            fontSize: 22,[m
[31m-            fontWeight: FontWeight.bold,[m
[31m-          ),[m
[31m-        ),[m
[31m-        const SizedBox(height: 16),[m
[31m-        SegmentedButton<bool>([m
[31m-          segments: const [[m
[31m-            ButtonSegment(value: false, label: Text('Customer')),[m
[31m-            ButtonSegment(value: true, label: Text('Admin')),[m
[31m-          ],[m
[31m-          selected: {_showAdminPanel},[m
[31m-          onSelectionChanged: (selection) =>[m
[31m-              setState(() => _showAdminPanel = selection.first),[m
[31m-        ),[m
[31m-        const SizedBox(height: 20),[m
[31m-        if (!_showAdminPanel) ...[[m
[31m-          _buildCustomerSummary(),[m
[31m-          const SizedBox(height: 20),[m
[31m-          const Text([m
[31m-            'RECENT ORDERS',[m
[31m-            style: TextStyle([m
[31m-              color: Color(0xFF284E3A),[m
[31m-              fontWeight: FontWeight.bold,[m
[31m-              letterSpacing: 1,[m
[31m-            ),[m
[31m-          ),[m
[31m-          const SizedBox(height: 10),[m
[31m-          if (_store.orders.isEmpty)[m
[31m-            const _EmptyPanel([m
[31m-              icon: Icons.shopping_bag_outlined,[m
[31m-              title: 'Welcome to Herbify',[m
[31m-              message: 'Your profile and order history will appear here after checkout.',[m
[31m-            )[m
[31m-          else[m
[31m-            for (final order in _store.orders.take(3)) _buildOrderCard(order),[m
[31m-        ] else ...[[m
[31m-          Row([m
[31m-            children: [[m
[31m-              _buildAdminMetric('ORDERS', '${_store.orders.length}'),[m
[31m-              const SizedBox(width: 8),[m
[31m-              _buildAdminMetric('PENDING', '$pendingCount'),[m
[31m-              const SizedBox(width: 8),[m
[31m-              _buildAdminMetric('IN PROGRESS', '$inProgressCount'),[m
[31m-              const SizedBox(width: 8),[m
[31m-              _buildAdminMetric('DELIVERED', '$completedCount'),[m
[31m-            ],[m
[31m-          ),[m
[31m-          const SizedBox(height: 22),[m
[31m-          const Text([m
[31m-            'ORDER MANAGEMENT',[m
[31m-            style: TextStyle([m
[31m-              color: Color(0xFF284E3A),[m
[31m-              fontWeight: FontWeight.bold,[m
[31m-              letterSpacing: 1,[m
[31m-            ),[m
[31m-          ),[m
[31m-          const SizedBox(height: 10),[m
[31m-          Wrap([m
[31m-            spacing: 8,[m
[31m-            runSpacing: 4,[m
[31m-            children: [[m
[31m-              _buildStatusFilter(null, 'All'),[m
[31m-              for (final status in OrderStatus.values)[m
[31m-                _buildStatusFilter(status, status.label),[m
[31m-            ],[m
[31m-          ),[m
[31m-          const SizedBox(height: 12),[m
[31m-          if (_store.orders.isEmpty)[m
[31m-            const _EmptyPanel([m
[31m-              icon: Icons.inventory_2_outlined,[m
[31m-              title: 'No orders to manage',[m
[31m-              message: 'New customer orders will be listed here.',[m
[31m-            )[m
[31m-          else[m
[31m-            for (final order in _store.orders.where([m
[31m-              (order) =>[m
[31m-                  _adminStatusFilter == null ||[m
[31m-                  order.status == _adminStatusFilter,[m
[31m-            ))[m
[31m-              _buildOrderCard(order, allowStatusChanges: true),[m
[31m-        ],[m
[31m-      ],[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildCustomerSummary() {[m
[31m-    final latestOrder = _store.latestOrder;[m
[31m-    return Container([m
[31m-      padding: const EdgeInsets.all(18),[m
[31m-      decoration: BoxDecoration([m
[31m-        color: const Color(0xFFE3EBD8),[m
[31m-        borderRadius: BorderRadius.circular(4),[m
[31m-      ),[m
[31m-      child: Row([m
[31m-        children: [[m
[31m-          const CircleAvatar([m
[31m-            backgroundColor: Color(0xFF284E3A),[m
[31m-            foregroundColor: Colors.white,[m
[31m-            child: Icon(Icons.person_outline),[m
[31m-          ),[m
[31m-          const SizedBox(width: 14),[m
[31m-          Expanded([m
[31m-            child: Column([m
[31m-              crossAxisAlignment: CrossAxisAlignment.start,[m
[31m-              children: [[m
[31m-                Text([m
[31m-                  latestOrder?.customerName ?? 'Herbify customer',[m
[31m-                  style: const TextStyle([m
[31m-                    color: Color(0xFF284E3A),[m
[31m-                    fontWeight: FontWeight.bold,[m
[31m-                    fontSize: 16,[m
[31m-                  ),[m
[31m-                ),[m
[31m-                const SizedBox(height: 4),[m
[31m-                Text([m
[31m-                  latestOrder?.phone ??[m
[31m-                      'Complete checkout to add your details.',[m
[31m-                ),[m
[31m-                if (latestOrder != null) ...[[m
[31m-                  const SizedBox(height: 4),[m
[31m-                  Text([m
[31m-                    'Latest order ${latestOrder.number} · ${latestOrder.status.label}',[m
[31m-                  ),[m
[31m-                ],[m
[31m-              ],[m
[31m-            ),[m
[31m-          ),[m
[31m-        ],[m
[31m-      ),[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildAdminMetric(String label, String value) {[m
[31m-    return Expanded([m
[31m-      child: Container([m
[31m-        constraints: const BoxConstraints(minHeight: 78),[m
[31m-        padding: const EdgeInsets.all(10),[m
[31m-        decoration: BoxDecoration([m
[31m-          color: Colors.white,[m
[31m-          border: Border.all(color: const Color(0xFFD9DED4)),[m
[31m-          borderRadius: BorderRadius.circular(4),[m
[31m-        ),[m
[31m-        child: Column([m
[31m-          crossAxisAlignment: CrossAxisAlignment.start,[m
[31m-          mainAxisAlignment: MainAxisAlignment.center,[m
[31m-          children: [[m
[31m-            Text([m
[31m-              value,[m
[31m-              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),[m
[31m-            ),[m
[31m-            const SizedBox(height: 4),[m
[31m-            Text([m
[31m-              label,[m
[31m-              maxLines: 1,[m
[31m-              overflow: TextOverflow.ellipsis,[m
[31m-              style: const TextStyle(fontSize: 9),[m
[31m-            ),[m
[31m-          ],[m
[31m-        ),[m
[31m-      ),[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildStatusFilter(OrderStatus? status, String label) {[m
[31m-    return ChoiceChip([m
[31m-      label: Text(label),[m
[31m-      selected: _adminStatusFilter == status,[m
[31m-      onSelected: (_) => setState(() => _adminStatusFilter = status),[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Widget _buildOrderCard(StoreOrder order, {bool allowStatusChanges = false}) {[m
[31m-    return Card([m
[31m-      color: Colors.white,[m
[31m-      margin: const EdgeInsets.only(bottom: 12),[m
[31m-      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),[m
[31m-      child: Padding([m
[31m-        padding: const EdgeInsets.all(16),[m
[31m-        child: Column([m
[31m-          crossAxisAlignment: CrossAxisAlignment.start,[m
[31m-          children: [[m
[31m-            Row([m
[31m-              children: [[m
[31m-                Expanded([m
[31m-                  child: Text([m
[31m-                    order.number,[m
[31m-                    style: const TextStyle([m
[31m-                      fontWeight: FontWeight.bold,[m
[31m-                      color: Color(0xFF284E3A),[m
[31m-                    ),[m
[31m-                  ),[m
[31m-                ),[m
[31m-                if (allowStatusChanges)[m
[31m-                  DropdownButton<OrderStatus>([m
[31m-                    value: order.status,[m
[31m-                    underline: const SizedBox.shrink(),[m
[31m-                    onChanged: (status) {[m
[31m-                      if (status != null && status != order.status) {[m
[31m-                        _store.updateOrderStatus(order.number, status);[m
[31m-                      }[m
[31m-                    },[m
[31m-                    items: [order.status, ...order.status.allowedNextStatuses][m
[31m-                        .map((status) {[m
[31m-                          return DropdownMenuItem([m
[31m-                            value: status,[m
[31m-                            child: Text(status.label),[m
[31m-                          );[m
[31m-                        })[m
[31m-                        .toList(),[m
[31m-                  )[m
[31m-                else[m
[31m-                  Chip(label: Text(order.status.label)),[m
[31m-              ],[m
[31m-            ),[m
[31m-            Text('${order.customerName} · ${order.phone}'),[m
[31m-            const SizedBox(height: 8),[m
[31m-            for (final item in order.items)[m
[31m-              Text([m
[31m-                '${item.quantity} × ${item.productName}  ·  Rs ${item.totalRupees}',[m
[31m-              ),[m
[31m-            const Divider(height: 20),[m
[31m-            Text('Deliver to: ${order.address}'),[m
[31m-            const SizedBox(height: 4),[m
[31m-            Text([m
[31m-              '${order.paymentMethod.label}  ·  Total Rs ${order.totalRupees}',[m
[31m-              style: const TextStyle(fontWeight: FontWeight.bold),[m
[31m-            ),[m
[31m-          ],[m
[31m-        ),[m
[31m-      ),[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  void _showCart() {[m
[31m-    showDialog<void>([m
[31m-      context: context,[m
[31m-      builder: (cartContext) => StatefulBuilder([m
[31m-        builder: (context, refresh) => AlertDialog([m
[31m-          title: const Text('Your bag'),[m
[31m-          content: SizedBox([m
[31m-            width: 440,[m
[31m-            child: _store.cart.isEmpty[m
[31m-                ? const Padding([m
[31m-                    padding: EdgeInsets.symmetric(vertical: 24),[m
[31m-                    child: Text([m
[31m-                      'Your bag is empty. Add a product to get started.',[m
[31m-                    ),[m
[31m-                  )[m
[31m-                : SingleChildScrollView([m
[31m-                    child: Column([m
[31m-                      mainAxisSize: MainAxisSize.min,[m
[31m-                      children: [[m
[31m-                        for (final entry in _store.cart.entries)[m
[31m-                          ListTile([m
[31m-                            contentPadding: EdgeInsets.zero,[m
[31m-                            title: Text(_store.productById(entry.key).name),[m
[31m-                            subtitle: Text([m
[31m-                              '${_store.productById(entry.key).displayPrice} each',[m
[31m-                            ),[m
[31m-                            trailing: Row([m
[31m-                              mainAxisSize: MainAxisSize.min,[m
[31m-                              children: [[m
[31m-                                IconButton([m
[31m-                                  tooltip: 'Remove one',[m
[31m-                                  onPressed: () {[m
[31m-                                    _store.changeQuantity(entry.key, -1);[m
[31m-                                    refresh(() {});[m
[31m-                                  },[m
[31m-                                  icon: const Icon(Icons.remove_circle_outline),[m
[31m-                                ),[m
[31m-                                Text('${entry.value}'),[m
[31m-                                IconButton([m
[31m-                                  tooltip: 'Add one',[m
[31m-                                  onPressed: () {[m
[31m-                                    _store.changeQuantity(entry.key, 1);[m
[31m-                                    refresh(() {});[m
[31m-                                  },[m
[31m-                                  icon: const Icon(Icons.add_circle_outline),[m
[31m-                                ),[m
[31m-                              ],[m
[31m-                            ),[m
[31m-                          ),[m
[31m-                        const Divider(),[m
[31m-                        Align([m
[31m-                          alignment: Alignment.centerRight,[m
[31m-                          child: Text([m
[31m-                            'Total  Rs $_cartTotal',[m
[31m-                            style: const TextStyle([m
[31m-                              fontWeight: FontWeight.bold,[m
[31m-                              fontSize: 16,[m
[31m-                            ),[m
[31m-                          ),[m
[31m-                        ),[m
[31m-                      ],[m
[31m-                    ),[m
[31m-                  ),[m
[31m-          ),[m
[31m-          actions: [[m
[31m-            TextButton([m
[31m-              onPressed: () => Navigator.pop(cartContext),[m
[31m-              child: const Text('Continue shopping'),[m
[31m-            ),[m
[31m-            FilledButton([m
[31m-              onPressed: _store.cart.isEmpty[m
[31m-                  ? null[m
[31m-                  : () => _showCheckout(cartContext),[m
[31m-              child: const Text('Checkout'),[m
[31m-            ),[m
[31m-          ],[m
[31m-        ),[m
[31m-      ),[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  void _showFavorites() {[m
[31m-    showDialog<void>([m
[31m-      context: context,[m
[31m-      builder: (favoritesContext) => StatefulBuilder([m
[31m-        builder: (context, refresh) => AlertDialog([m
[31m-          title: const Text('Favourites'),[m
[31m-          content: SizedBox([m
[31m-            width: 420,[m
[31m-            child: _store.favorites.isEmpty[m
[31m-                ? const Padding([m
[31m-                    padding: EdgeInsets.symmetric(vertical: 24),[m
[31m-                    child: Text([m
[31m-                      'Save products with the heart button and they will appear here.',[m
[31m-                    ),[m
[31m-                  )[m
[31m-                : Column([m
[31m-                    mainAxisSize: MainAxisSize.min,[m
[31m-                    children: [[m
[31m-                      for (final product in _store.favorites.map([m
[31m-                        _store.productById,[m
[31m-                      ))[m
[31m-                        ListTile([m
[31m-                          contentPadding: EdgeInsets.zero,[m
[31m-                          leading: Icon(product.icon, color: product.color),[m
[31m-                          title: Text(product.name),[m
[31m-                          subtitle: Text(product.displayPrice),[m
[31m-                          trailing: Wrap([m
[31m-                            spacing: 0,[m
[31m-                            children: [[m
[31m-                              IconButton([m
[31m-                                tooltip: 'Remove favourite',[m
[31m-                                onPressed: () {[m
[31m-                                  _store.toggleFavorite(product.id);[m
[31m-                                  refresh(() {});[m
[31m-                                },[m
[31m-                                icon: const Icon([m
[31m-                                  Icons.favorite,[m
[31m-                                  color: Color(0xFFD47B49),[m
[31m-                                ),[m
[31m-                              ),[m
[31m-                              IconButton([m
[31m-                                tooltip: 'Add to bag',[m
[31m-                                onPressed: () {[m
[31m-                                  _addToCart(product);[m
[31m-                                  refresh(() {});[m
[31m-                                },[m
[31m-                                icon: const Icon(Icons.add_shopping_cart),[m
[31m-                              ),[m
[31m-                            ],[m
[31m-                          ),[m
[31m-                        ),[m
[31m-                    ],[m
[31m-                  ),[m
[31m-          ),[m
[31m-          actions: [[m
[31m-            TextButton([m
[31m-              onPressed: () => Navigator.pop(favoritesContext),[m
[31m-              child: const Text('Done'),[m
[31m-            ),[m
[31m-          ],[m
[31m-        ),[m
[31m-      ),[m
[31m-    );[m
[31m-  }[m
[31m-[m
[31m-  Future<void> _showCheckout(BuildContext cartContext) async {[m
[31m-    final formKey = GlobalKey<FormState>();[m
[31m-    var customerName = '';[m
[31m-    var phone = '';[m
[31m-    var address = '';[m
[31m-    var paymentMethod = PaymentMethod.cashOnDelivery;[m
[31m-[m
[31m-    await showDialog<void>([m
[31m-      context: cartContext,[m
[31m-      builder: (checkoutContext) => StatefulBuilder([m
[31m-        builder: (context, refresh) => AlertDialog([m
[31m-          title: const Text('Delivery details'),[m
[31m-          content: SizedBox([m
[31m-            width: 440,[m
[31m-            child: Form([m
[31m-              key: formKey,[m
[31m-              child: SingleChildScrollView([m
[31m-                child: Column([m
[31m-                  mainAxisSize: MainAxisSize.min,[m
[31m-                  children: [[m
[31m-                    TextFormField([m
[31m-                      decoration: const InputDecoration(labelText: 'Full name'),[m
[31m-                      validator: (value) =>[m
[31m-                          value == null ||[m
[31m-                              value.trim().length < 2 ||[m
[31m-                              value.trim().length > 100[m
[31m-                          ? 'Enter a name between 2 and 100 characters'[m
[31m-                          : null,[m
[31m-                      onSaved: (value) => customerName = value!.trim(),[m
[31m-                    ),[m
[31m-                    TextFormField([m
[31m-                      keyboardType: TextInputType.phone,[m
[31m-                      decoration: const InputDecoration([m
[31m-                        labelText: 'Phone number',[m
[31m-                      ),[m
[31m-                      validator: (value) =>[m
[31m-                          value == null ||[m
[31m-                              !RegExp(r'^[0-9+()\-\s]{7,20}$')[m
[31m-                                  .hasMatch(value.trim())[m
[31m-                          ? 'Enter a valid phone number'[m
[31m-                          : null,[m
[31m-                      onSaved: (value) => phone = value!.trim(),[m
[31m-                    ),[m
[31m-                    TextFormField([m
[31m-                      minLines: 2,[m
[31m-                      maxLines: 3,[m
[31m-                      decoration: const InputDecoration([m
[31m-                        labelText: 'Delivery address',[m
[31m-                      ),[m
[31m-                      validator: (value) =>[m
[31m-                          value == null ||[m
[31m-                              value.trim().length < 8 ||[m
[31m-                              value.trim().length > 300[m
[31m-                          ? 'Enter an address between 8 and 300 characters'[m
[31m-                          : null,[m
[31m-                      onSaved: (value) => address = value!.trim(),[m
[31m-                    ),[m
[31m-                    const SizedBox(height: 12),[m
[31m-                    DropdownButtonFormField<PaymentMethod>([m
[31m-                      initialValue: paymentMethod,[m
[31m-                      decoration: const InputDecoration([m
[31m-                        labelText: 'Payment method',[m
[31m-                      ),[m
[31m-                      items: [[m
[31m-                        for (final method in PaymentMethod.values)[m
[31m-                          DropdownMenuItem([m
[31m-                            value: method,[m
[31m-                            child: Text(method.label),[m
[31m-                          ),[m
[31m-                      ],[m
[31m-                      onChanged: (value) =>[m
[31m-                          refresh(() => paymentMethod = value ?? paymentMethod),[m
[31m-                    ),[m
[31m-                    const SizedBox(height: 14),[m
[31m-                    Align([m
[31m-                      alignment: Alignment.centerRight,[m
[31m-                      child: Text([m
[31m-                        'Order total  Rs $_cartTotal',[m
[31m-                        style: const TextStyle(fontWeight: FontWeight.bold),[m
[31m-                      ),[m
[31m-                    ),[m
[31m-                  ],[m
[31m-                ),[m
[31m-              ),[m
[31m-            ),[m
[31m-          ),[m
[31m-          actions: [[m
[31m-            TextButton([m
[31m-              onPressed: () => Navigator.pop(checkoutContext),[m
[31m-              child: const Text('Back'),[m
[31m-            ),[m
[31m-            FilledButton([m
[31m-              onPressed: () {[m
[31m-                if (!formKey.currentState!.validate() || _store.cart.isEmpty) {[m
[31m-                  return;[m
[31m-                }[m
[31m-                formKey.currentState!.save();[m
[31m-                _store.placeOrder([m
[31m-                  customerName: customerName,[m
[31m-                  phone: phone,[m
[31m-                  address: address,[m
[31m-                  paymentMethod: paymentMethod,[m
[31m-                );[m
[31m-                setState(() {[m
[31m-                  _selectedPage = 3;[m
[31m-                  _showAdminPanel = false;[m
[31m-                });[m
[31m-                Navigator.pop(checkoutContext);[m
[31m-                Navigator.pop(cartContext);[m
[31m-              },[m
[31m-              child: const Text('Place order'),[m
[31m-            ),[m
[31m-          ],[m
[31m-        ),[m
[31m-      ),[m
[31m-    );[m
[31m-  }[m
[31m-}[m
[31m-[m
[31m-class _EmptyPanel extends StatelessWidget {[m
[31m-  const _EmptyPanel({[m
[31m-    required this.icon,[m
[31m-    required this.title,[m
[31m-    required this.message,[m
[31m-  });[m
[31m-[m
[31m-  final IconData icon;[m
[31m-  final String title;[m
[31m-  final String message;[m
[31m-[m
[31m-  @override[m
[31m-  Widget build(BuildContext context) {[m
[31m-    return Container([m
[31m-      width: double.infinity,[m
[31m-      padding: const EdgeInsets.all(24),[m
[31m-      decoration: BoxDecoration([m
[31m-        color: Colors.white,[m
[31m-        border: Border.all(color: const Color(0xFFD9DED4)),[m
[31m-        borderRadius: BorderRadius.circular(4),[m
[31m-      ),[m
[31m-      child: Column([m
[31m-        children: [[m
[31m-          Icon(icon, size: 34, color: const Color(0xFF78966A)),[m
[31m-          const SizedBox(height: 10),[m
[31m-          Text([m
[31m-            title,[m
[31m-            style: const TextStyle([m
[31m-              fontWeight: FontWeight.bold,[m
[31m-              color: Color(0xFF284E3A),[m
[31m-            ),[m
[31m-          ),[m
[31m-          const SizedBox(height: 5),[m
[31m-          Text(message, textAlign: TextAlign.center),[m
[31m-        ],[m
[32m+[m[32m      child: MaterialApp([m
[32m+[m[32m        title: 'Herbify',[m
[32m+[m[32m        debugShowCheckedModeBanner: false,[m
[32m+[m[32m        theme: buildAppTheme(),[m
[32m+[m[32m        home: const AppShell(),[m
       ),[m
     );[m
   }[m
[1mdiff --git a/lib/models/product.dart b/lib/models/product.dart[m
[1mindex a87cf82..5aca7a6 100644[m
[1m--- a/lib/models/product.dart[m
[1m+++ b/lib/models/product.dart[m
[36m@@ -1,56 +1,77 @@[m
[31m-import 'package:flutter/material.dart';[m
[31m-[m
[31m-enum ProductCategory {[m
[31m-  herbs('HERBS'),[m
[31m-  packedItems('PACKED ITEMS'),[m
[31m-  premiumProducts('PREMIUM PRODUCTS'),[m
[31m-  stomachCare('STOMACH CARE MEDICINE'),[m
[31m-  digestiveCare('DIGESTIVE CARE MEDICINE'),[m
[31m-  liverCare('LIVER CARE MEDICINE'),[m
[31m-  brainCare('BRAIN CARE MEDICINE'),[m
[31m-  jointCare('JOINTS CARE MEDICINE');[m
[31m-[m
[31m-  const ProductCategory(this.label);[m
[31m-[m
[31m-  final String label;[m
[31m-}[m
[31m-[m
[32m+[m[32m/// A product row from the `products` table.[m
 class Product {[m
   const Product({[m
     required this.id,[m
[32m+[m[32m    required this.slug,[m
     required this.name,[m
[31m-    required this.category,[m
[31m-    required this.priceRupees,[m
[31m-    required this.detail,[m
[31m-    required this.icon,[m
[31m-    required this.color,[m
[31m-    this.priceUnit,[m
[31m-    this.imageUrl,[m
[31m-    this.imageSourceUrl,[m
[31m-    this.priceSourceUrl,[m
[32m+[m[32m    required this.categoryId,[m
[32m+[m[32m    this.description = '',[m
[32m+[m[32m    this.packSize = '',[m
[32m+[m[32m    this.price,[m
[32m+[m[32m    this.compareAtPrice,[m
[32m+[m[32m    this.stock,[m
     this.manufacturer,[m
[31m-  }) : assert(id != ''),[m
[31m-       assert(name != ''),[m
[31m-       assert(priceRupees == null || priceRupees >= 0);[m
[32m+[m[32m    this.imageUrl,[m
[32m+[m[32m    this.isFeatured = false,[m
[32m+[m[32m    this.sortOrder = 0,[m
[32m+[m[32m  });[m
[32m+[m
[32m+[m[32m  factory Product.fromMap(Map<String, dynamic> map) {[m
[32m+[m[32m    return Product([m
[32m+[m[32m      id: map['id'] as String,[m
[32m+[m[32m      slug: (map['slug'] as String?) ?? '',[m
[32m+[m[32m      name: (map['name'] as String?) ?? '',[m
[32m+[m[32m      categoryId: (map['category_id'] as String?) ?? '',[m
[32m+[m[32m      description: (map['description'] as String?) ?? '',[m
[32m+[m[32m      packSize: (map['pack_size'] as String?) ?? '',[m
[32m+[m[32m      price: _asInt(map['price']),[m
[32m+[m[32m      compareAtPrice: _asInt(map['compare_at_price']),[m
[32m+[m[32m      stock: _asInt(map['stock']),[m
[32m+[m[32m      manufacturer: _blankToNull(map['manufacturer'] as String?),[m
[32m+[m[32m      imageUrl: _blankToNull(map['image_url'] as String?),[m
[32m+[m[32m      isFeatured: (map['is_featured'] as bool?) ?? false,[m
[32m+[m[32m      sortOrder: _asInt(map['sort_order']) ?? 0,[m
[32m+[m[32m    );[m
[32m+[m[32m  }[m
 [m
   final String id;[m
[32m+[m[32m  final String slug;[m
   final String name;[m
[31m-  final ProductCategory category;[m
[31m-  final int? priceRupees;[m
[31m-  final String detail;[m
[31m-  final IconData icon;[m
[31m-  final Color color;[m
[31m-  final String? priceUnit;[m
[31m-  final String? imageUrl;[m
[31m-  final String? imageSourceUrl;[m
[31m-  final String? priceSourceUrl;[m
[32m+[m[32m  final String categoryId;[m
[32m+[m[32m  final String description;[m
[32m+[m[32m  final String packSize;[m
[32m+[m
[32m+[m[32m  /// Price in PKR. `null` means "price on request" — cannot be ordered.[m
[32m+[m[32m  final int? price;[m
[32m+[m
[32m+[m[32m  /// Previous price; when higher than [price] the product shows a discount.[m
[32m+[m[32m  final int? compareAtPrice;[m
[32m+[m
[32m+[m[32m  /// Units in stock. `null` means stock is not tracked.[m
[32m+[m[32m  final int? stock;[m
   final String? manufacturer;[m
[32m+[m[32m  final String? imageUrl;[m
[32m+[m[32m  final bool isFeatured;[m
[32m+[m[32m  final int sortOrder;[m
[32m+[m
[32m+[m[32m  bool get hasPrice => price != null;[m
[32m+[m[32m  bool get isOutOfStock => stock != null && stock! <= 0;[m
[32m+[m[32m  bool get isPurchasable => hasPrice && !isOutOfStock;[m
[32m+[m[32m  bool get isLowStock => stock != null && stock! > 0 && stock! <= 5;[m
 [m
[31m-  bool get isPurchasable => priceRupees != null;[m
[32m+[m[32m  /// Highest quantity a customer may put in the bag.[m
[32m+[m[32m  int get maxOrderQuantity {[m
[32m+[m[32m    const hardLimit = 99;[m
[32m+[m[32m    if (stock == null) return hardLimit;[m
[32m+[m[32m    return stock! < hardLimit ? stock! : hardLimit;[m
[32m+[m[32m  }[m
 [m
[31m-  String get displayPrice => priceRupees == null[m
[31m-      ? 'Price pending verification'[m
[31m-      : 'Rs $priceRupees${priceUnit == null ? '' : '/$priceUnit'}';[m
[32m+[m[32m  bool get hasDiscount =>[m
[32m+[m[32m      price != null && compareAtPrice != null && compareAtPrice! > price!;[m
[32m+[m
[32m+[m[32m  int get discountPercent => hasDiscount[m
[32m+[m[32m      ? (((compareAtPrice! - price!) / compareAtPrice!) * 100).round()[m
[32m+[m[32m      : 0;[m
 [m
   @override[m
   bool operator ==(Object other) => other is Product && other.id == id;[m
[36m@@ -58,3 +79,13 @@[m [mclass Product {[m
   @override[m
   int get hashCode => id.hashCode;[m
 }[m
[32m+[m
[32m+[m[32mint? _asInt(Object? value) {[m
[32m+[m[32m  if (value == null) return null;[m
[32m+[m[32m  if (value is int) return value;[m
[32m+[m[32m  if (value is num) return value.round();[m
[32m+[m[32m  return int.tryParse(value.toString());[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mString? _blankToNull(String? value) =>[m
[32m+[m[32m    value == null || value.trim().isEmpty ? null : value.trim();[m
[1mdiff --git a/lib/models/store_order.dart b/lib/models/store_order.dart[m
[1mindex 4ead528..66f3c52 100644[m
[1m--- a/lib/models/store_order.dart[m
[1m+++ b/lib/models/store_order.dart[m
[36m@@ -1,103 +1,121 @@[m
[31m-import 'product.dart';[m
[31m-[m
[31m-enum PaymentMethod {[m
[31m-  cashOnDelivery('Cash on delivery'),[m
[31m-  payOnDelivery('Pay on delivery');[m
[32m+[m[32menum OrderStatus {[m
[32m+[m[32m  pending('pending', 'Pending'),[m
[32m+[m[32m  confirmed('confirmed', 'Confirmed'),[m
[32m+[m[32m  preparing('preparing', 'Preparing'),[m
[32m+[m[32m  shipped('shipped', 'On the way'),[m
[32m+[m[32m  delivered('delivered', 'Delivered'),[m
[32m+[m[32m  cancelled('cancelled', 'Cancelled');[m
 [m
[31m-  const PaymentMethod(this.label);[m
[32m+[m[32m  const OrderStatus(this.dbValue, this.label);[m
 [m
[32m+[m[32m  final String dbValue;[m
   final String label;[m
[31m-}[m
 [m
[31m-enum OrderStatus {[m
[31m-  pending('Pending'),[m
[31m-  confirmed('Confirmed'),[m
[31m-  preparing('Preparing'),[m
[31m-  shipped('Shipped'),[m
[31m-  delivered('Delivered'),[m
[31m-  cancelled('Cancelled');[m
[32m+[m[32m  static OrderStatus fromDb(String? value) => OrderStatus.values.firstWhere([m
[32m+[m[32m    (status) => status.dbValue == value,[m
[32m+[m[32m    orElse: () => OrderStatus.pending,[m
[32m+[m[32m  );[m
 [m
[31m-  const OrderStatus(this.label);[m
[32m+[m[32m  /// Statuses shown on the progress tracker, in order.[m
[32m+[m[32m  static const progressSteps = [[m
[32m+[m[32m    OrderStatus.pending,[m
[32m+[m[32m    OrderStatus.confirmed,[m
[32m+[m[32m    OrderStatus.preparing,[m
[32m+[m[32m    OrderStatus.shipped,[m
[32m+[m[32m    OrderStatus.delivered,[m
[32m+[m[32m  ];[m
 [m
[31m-  final String label;[m
[32m+[m[32m  bool get isActive =>[m
[32m+[m[32m      this != OrderStatus.delivered && this != OrderStatus.cancelled;[m
 [m
[31m-  List<OrderStatus> get allowedNextStatuses => switch (this) {[m
[31m-    OrderStatus.pending => [OrderStatus.confirmed, OrderStatus.cancelled],[m
[31m-    OrderStatus.confirmed => [OrderStatus.preparing, OrderStatus.cancelled],[m
[31m-    OrderStatus.preparing => [OrderStatus.shipped, OrderStatus.cancelled],[m
[31m-    OrderStatus.shipped => [OrderStatus.delivered],[m
[31m-    OrderStatus.delivered || OrderStatus.cancelled => const [],[m
[31m-  };[m
[32m+[m[32m  bool get canCustomerCancel => this == OrderStatus.pending;[m
 }[m
 [m
 class OrderItem {[m
   const OrderItem({[m
[31m-    required this.productId,[m
     required this.productName,[m
[31m-    required this.unitPriceRupees,[m
[32m+[m[32m    required this.unitPrice,[m
     required this.quantity,[m
[31m-  }) : assert(quantity > 0),[m
[31m-       assert(unitPriceRupees >= 0);[m
[31m-[m
[31m-  factory OrderItem.fromProduct(Product product, int quantity) {[m
[31m-    final priceRupees = product.priceRupees;[m
[31m-    if (priceRupees == null) {[m
[31m-      throw StateError('Cannot order a product without a verified price.');[m
[31m-    }[m
[32m+[m[32m    required this.lineTotal,[m
[32m+[m[32m    this.productId,[m
[32m+[m[32m    this.packSize = '',[m
[32m+[m[32m  });[m
 [m
[32m+[m[32m  factory OrderItem.fromMap(Map<String, dynamic> map) {[m
     return OrderItem([m
[31m-      productId: product.id,[m
[31m-      productName: product.name,[m
[31m-      unitPriceRupees: priceRupees,[m
[31m-      quantity: quantity,[m
[32m+[m[32m      productId: map['product_id'] as String?,[m
[32m+[m[32m      productName: (map['product_name'] as String?) ?? '',[m
[32m+[m[32m      packSize: (map['pack_size'] as String?) ?? '',[m
[32m+[m[32m      unitPrice: (map['unit_price'] as num?)?.toInt() ?? 0,[m
[32m+[m[32m      quantity: (map['quantity'] as num?)?.toInt() ?? 0,[m
[32m+[m[32m      lineTotal: (map['line_total'] as num?)?.toInt() ?? 0,[m
     );[m
   }[m
 [m
[31m-  final String productId;[m
[32m+[m[32m  final String? productId;[m
   final String productName;[m
[31m-  final int unitPriceRupees;[m
[32m+[m[32m  final String packSize;[m
[32m+[m[32m  final int unitPrice;[m
   final int quantity;[m
[31m-[m
[31m-  int get totalRupees => unitPriceRupees * quantity;[m
[32m+[m[32m  final int lineTotal;[m
 }[m
 [m
 class StoreOrder {[m
[31m-  StoreOrder({[m
[31m-    required this.number,[m
[32m+[m[32m  const StoreOrder({[m
[32m+[m[32m    required this.id,[m
[32m+[m[32m    required this.orderNumber,[m
[32m+[m[32m    required this.status,[m
     required this.customerName,[m
     required this.phone,[m
     required this.address,[m
[31m-    required List<OrderItem> items,[m
[31m-    required this.paymentMethod,[m
[31m-    this.status = OrderStatus.pending,[m
[31m-  }) : items = List.unmodifiable(items);[m
[32m+[m[32m    required this.subtotal,[m
[32m+[m[32m    required this.deliveryFee,[m
[32m+[m[32m    required this.total,[m
[32m+[m[32m    required this.createdAt,[m
[32m+[m[32m    this.city = '',[m
[32m+[m[32m    this.notes = '',[m
[32m+[m[32m    this.items = const [],[m
[32m+[m[32m  });[m
[32m+[m
[32m+[m[32m  factory StoreOrder.fromMap(Map<String, dynamic> map) {[m
[32m+[m[32m    final rawItems = map['order_items'];[m
[32m+[m[32m    return StoreOrder([m
[32m+[m[32m      id: map['id'] as String,[m
[32m+[m[32m      orderNumber: (map['order_number'] as String?) ?? '',[m
[32m+[m[32m      status: OrderStatus.fromDb(map['status'] as String?),[m
[32m+[m[32m      customerName: (map['customer_name'] as String?) ?? '',[m
[32m+[m[32m      phone: (map['phone'] as String?) ?? '',[m
[32m+[m[32m      address: (map['address'] as String?) ?? '',[m
[32m+[m[32m      city: (map['city'] as String?) ?? '',[m
[32m+[m[32m      notes: (map['notes'] as String?) ?? '',[m
[32m+[m[32m      subtotal: (map['subtotal'] as num?)?.toInt() ?? 0,[m
[32m+[m[32m      deliveryFee: (map['delivery_fee'] as num?)?.toInt() ?? 0,[m
[32m+[m[32m      total: (map['total'] as num?)?.toInt() ?? 0,[m
[32m+[m[32m      createdAt:[m
[32m+[m[32m          DateTime.tryParse((map['created_at'] as String?) ?? '')?.toLocal() ??[m
[32m+[m[32m          DateTime.now(),[m
[32m+[m[32m      items: rawItems is List[m
[32m+[m[32m          ? rawItems[m
[32m+[m[32m                .whereType<Map<String, dynamic>>()[m
[32m+[m[32m                .map(OrderItem.fromMap)[m
[32m+[m[32m                .toList(growable: false)[m
[32m+[m[32m          : const [],[m
[32m+[m[32m    );[m
[32m+[m[32m  }[m
 [m
[31m-  final String number;[m
[32m+[m[32m  final String id;[m
[32m+[m[32m  final String orderNumber;[m
[32m+[m[32m  final OrderStatus status;[m
   final String customerName;[m
   final String phone;[m
   final String address;[m
[32m+[m[32m  final String city;[m
[32m+[m[32m  final String notes;[m
[32m+[m[32m  final int subtotal;[m
[32m+[m[32m  final int deliveryFee;[m
[32m+[m[32m  final int total;[m
[32m+[m[32m  final DateTime createdAt;[m
   final List<OrderItem> items;[m
[31m-  final PaymentMethod paymentMethod;[m
[31m-  final OrderStatus status;[m
[31m-[m
[31m-  int get totalRupees =>[m
[31m-      items.fold(0, (total, item) => total + item.totalRupees);[m
 [m
[31m-  StoreOrder withStatus(OrderStatus nextStatus) {[m
[31m-    if (!status.allowedNextStatuses.contains(nextStatus)) {[m
[31m-      throw StateError([m
[31m-        'Cannot change order from ${status.label} to ${nextStatus.label}.',[m
[31m-      );[m
[31m-    }[m
[31m-[m
[31m-    return StoreOrder([m
[31m-      number: number,[m
[31m-      customerName: customerName,[m
[31m-      phone: phone,[m
[31m-      address: address,[m
[31m-      items: items,[m
[31m-      paymentMethod: paymentMethod,[m
[31m-      status: nextStatus,[m
[31m-    );[m
[31m-  }[m
[32m+[m[32m  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);[m
 }[m
[1mdiff --git a/lib/services/store_controller.dart b/lib/services/store_controller.dart[m
[1mdeleted file mode 100644[m
[1mindex 002375a..0000000[m
[1m--- a/lib/services/store_controller.dart[m
[1m+++ /dev/null[m
[36m@@ -1,151 +0,0 @@[m
[31m-import 'package:flutter/foundation.dart';[m
[31m-[m
[31m-import '../data/product_catalog.dart';[m
[31m-import '../models/product.dart';[m
[31m-import '../models/store_order.dart';[m
[31m-[m
[31m-class StoreController extends ChangeNotifier {[m
[31m-  StoreController({List<Product>? products, DateTime Function()? clock})[m
[31m-    : products = List.unmodifiable(products ?? productCatalog),[m
[31m-      _clock = clock ?? DateTime.now {[m
[31m-    final productIds = this.products.map((product) => product.id).toSet();[m
[31m-    if (productIds.length != this.products.length) {[m
[31m-      throw ArgumentError('Product IDs must be unique.');[m
[31m-    }[m
[31m-  }[m
[31m-[m
[31m-  static const maxQuantityPerProduct = 99;[m
[31m-[m
[31m-  final List<Product> products;[m
[31m-  final DateTime Function() _clock;[m
[31m-  final Map<String, int> _cart = {};[m
[31m-  final Set<String> _favorites = {};[m
[31m-  final List<StoreOrder> _orders = [];[m
[31m-  int _orderSequence = 0;[m
[31m-[m
[31m-  Map<String, int> get cart => Map.unmodifiable(_cart);[m
[31m-  Set<String> get favorites => Set.unmodifiable(_favorites);[m
[31m-  List<StoreOrder> get orders => List.unmodifiable(_orders);[m
[31m-  StoreOrder? get latestOrder => _orders.firstOrNull;[m
[31m-[m
[31m-  int get cartCount =>[m
[31m-      _cart.values.fold(0, (total, quantity) => total + quantity);[m
[31m-[m
[31m-  int get cartTotalRupees => _cart.entries.fold([m
[31m-    0,[m
[31m-    (total, entry) => total + productById(entry.key).priceRupees! * entry.value,[m
[31m-  );[m
[31m-[m
[31m-  Product productById(String id) => products.firstWhere([m
[31m-    (product) => product.id == id,[m
[31m-    orElse: () => throw ArgumentError.value(id, 'id', 'Unknown product.'),[m
[31m-  );[m
[31m-[m
[31m-  List<Product> productsFor(ProductCategory category, String query) {[m
[31m-    final normalizedQuery = query.trim().toLowerCase();[m
[31m-    return products[m
[31m-        .where((product) {[m
[31m-          final matchesCategory =[m
[31m-              normalizedQuery.isNotEmpty || product.category == category;[m
[31m-          final searchableText =[m
[31m-              '${product.name} ${product.detail} ${product.category.label}'[m
[31m-                  .toLowerCase();[m
[31m-          return matchesCategory &&[m
[31m-              (normalizedQuery.isEmpty ||[m
[31m-                  searchableText.contains(normalizedQuery));[m
[31m-        })[m
[31m-        .toList(growable: false);[m
[31m-  }[m
[31m-[m
[31m-  void addToCart(String productId) {[m
[31m-    final product = productById(productId);[m
[31m-    if (!product.isPurchasable) {[m
[31m-      throw StateError([m
[31m-        'This product cannot be ordered until its price is verified.',[m
[31m-      );[m
[31m-    }[m
[31m-    final quantity = _cart[productId] ?? 0;[m
[31m-    if (quantity >= maxQuantityPerProduct) {[m
[31m-      throw StateError('Maximum quantity reached for this product.');[m
[31m-    }[m
[31m-    _cart[productId] = quantity + 1;[m
[31m-    notifyListeners();[m
[31m-  }[m
[31m-[m
[31m-  void changeQuantity(String productId, int delta) {[m
[31m-    if (delta != -1 && delta != 1) {[m
[31m-      throw ArgumentError.value(delta, 'delta', 'Must be -1 or 1.');[m
[31m-    }[m
[31m-    final quantity = _cart[productId];[m
[31m-    if (quantity == null) return;[m
[31m-[m
[31m-    final nextQuantity = quantity + delta;[m
[31m-    if (nextQuantity <= 0) {[m
[31m-      _cart.remove(productId);[m
[31m-    } else {[m
[31m-      _cart[productId] = nextQuantity;[m
[31m-    }[m
[31m-    notifyListeners();[m
[31m-  }[m
[31m-[m
[31m-  void toggleFavorite(String productId) {[m
[31m-    productById(productId);[m
[31m-    if (!_favorites.add(productId)) _favorites.remove(productId);[m
[31m-    notifyListeners();[m
[31m-  }[m
[31m-[m
[31m-  StoreOrder placeOrder({[m
[31m-    required String customerName,[m
[31m-    required String phone,[m
[31m-    required String address,[m
[31m-    required PaymentMethod paymentMethod,[m
[31m-  }) {[m
[31m-    final normalizedName = customerName.trim();[m
[31m-    final normalizedPhone = phone.trim();[m
[31m-    final normalizedAddress = address.trim();[m
[31m-    if (normalizedName.length < 2 || normalizedName.length > 100) {[m
[31m-      throw ArgumentError.value([m
[31m-        customerName,[m
[31m-        'customerName',[m
[31m-        'Enter a name between 2 and 100 characters.',[m
[31m-      );[m
[31m-    }[m
[31m-    if (!RegExp(r'^[0-9+()\-\s]{7,20}$').hasMatch(normalizedPhone)) {[m
[31m-      throw ArgumentError.value(phone, 'phone', 'Enter a valid phone number.');[m
[31m-    }[m
[31m-    if (normalizedAddress.length < 8 || normalizedAddress.length > 300) {[m
[31m-      throw ArgumentError.value([m
[31m-        address,[m
[31m-        'address',[m
[31m-        'Enter an address between 8 and 300 characters.',[m
[31m-      );[m
[31m-    }[m
[31m-    if (_cart.isEmpty) throw StateError('Cannot place an empty order.');[m
[31m-[m
[31m-    final items = [[m
[31m-      for (final entry in _cart.entries)[m
[31m-        OrderItem.fromProduct(productById(entry.key), entry.value),[m
[31m-    ];[m
[31m-    final timestamp = _clock().toUtc().microsecondsSinceEpoch;[m
[31m-    final order = StoreOrder([m
[31m-      number: 'HF-$timestamp-${_orderSequence++}',[m
[31m-      customerName: normalizedName,[m
[31m-      phone: normalizedPhone,[m
[31m-      address: normalizedAddress,[m
[31m-      items: items,[m
[31m-      paymentMethod: paymentMethod,[m
[31m-    );[m
[31m-[m
[31m-    _orders.insert(0, order);[m
[31m-    _cart.clear();[m
[31m-    notifyListeners();[m
[31m-    return order;[m
[31m-  }[m
[31m-[m
[31m-  void updateOrderStatus(String orderNumber, OrderStatus nextStatus) {[m
[31m-    final index = _orders.indexWhere((order) => order.number == orderNumber);[m
[31m-    if (index == -1) throw ArgumentError.value(orderNumber, 'orderNumber');[m
[31m-    _orders[index] = _orders[index].withStatus(nextStatus);[m
[31m-    notifyListeners();[m
[31m-  }[m
[31m-}[m
[1mdiff --git a/linux/flutter/generated_plugin_registrant.cc b/linux/flutter/generated_plugin_registrant.cc[m
[1mindex e71a16d..3792af4 100644[m
[1m--- a/linux/flutter/generated_plugin_registrant.cc[m
[1m+++ b/linux/flutter/generated_plugin_registrant.cc[m
[36m@@ -6,6 +6,14 @@[m
 [m
 #include "generated_plugin_registrant.h"[m
 [m
[32m+[m[32m#include <gtk/gtk_plugin.h>[m
[32m+[m[32m#include <url_launcher_linux/url_launcher_plugin.h>[m
 [m
 void fl_register_plugins(FlPluginRegistry* registry) {[m
[32m+[m[32m  g_autoptr(FlPluginRegistrar) gtk_registrar =[m
[32m+[m[32m      fl_plugin_registry_get_registrar_for_plugin(registry, "GtkPlugin");[m
[32m+[m[32m  gtk_plugin_register_with_registrar(gtk_registrar);[m
[32m+[m[32m  g_autoptr(FlPluginRegistrar) url_launcher_linux_registrar =[m
[32m+[m[32m      fl_plugin_registry_get_registrar_for_plugin(registry, "UrlLauncherPlugin");[m
[32m+[m[32m  url_launcher_plugin_register_with_registrar(url_launcher_linux_registrar);[m
 }[m
[1mdiff --git a/linux/flutter/generated_plugins.cmake b/linux/flutter/generated_plugins.cmake[m
[1mindex 2e1de87..21d8f8b 100644[m
[1m--- a/linux/flutter/generated_plugins.cmake[m
[1m+++ b/linux/flutter/generated_plugins.cmake[m
[36m@@ -3,9 +3,12 @@[m
 #[m
 [m
 list(APPEND FLUTTER_PLUGIN_LIST[m
[32m+[m[32m  gtk[m
[32m+[m[32m  url_launcher_linux[m
 )[m
 [m
 list(APPEND FLUTTER_FFI_PLUGIN_LIST[m
[32m+[m[32m  jni[m
 )[m
 [m
 set(PLUGIN_BUNDLED_LIBRARIES)[m
[1mdiff --git a/macos/Flutter/GeneratedPluginRegistrant.swift b/macos/Flutter/GeneratedPluginRegistrant.swift[m
[1mindex cccf817..a620c94 100644[m
[1m--- a/macos/Flutter/GeneratedPluginRegistrant.swift[m
[1m+++ b/macos/Flutter/GeneratedPluginRegistrant.swift[m
[36m@@ -5,6 +5,12 @@[m
 import FlutterMacOS[m
 import Foundation[m
 [m
[32m+[m[32mimport app_links[m
[32m+[m[32mimport shared_preferences_foundation[m
[32m+[m[32mimport url_launcher_macos[m
 [m
 func RegisterGeneratedPlugins(registry: FlutterPluginRegistry) {[m
[32m+[m[32m  AppLinksMacosPlugin.register(with: registry.registrar(forPlugin: "AppLinksMacosPlugin"))[m
[32m+[m[32m  SharedPreferencesPlugin.register(with: registry.registrar(forPlugin: "SharedPreferencesPlugin"))[m
[32m+[m[32m  UrlLauncherPlugin.register(with: registry.registrar(forPlugin: "UrlLauncherPlugin"))[m
 }[m
[1mdiff --git a/macos/Runner/DebugProfile.entitlements b/macos/Runner/DebugProfile.entitlements[m
[1mindex dddb8a3..a1a3beb 100644[m
[1m--- a/macos/Runner/DebugProfile.entitlements[m
[1m+++ b/macos/Runner/DebugProfile.entitlements[m
[36m@@ -2,6 +2,8 @@[m
 <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">[m
 <plist version="1.0">[m
 <dict>[m
[32m+[m	[32m<key>com.apple.security.network.client</key>[m
[32m+[m	[32m<true/>[m
 	<key>com.apple.security.app-sandbox</key>[m
 	<true/>[m
 	<key>com.apple.security.cs.allow-jit</key>[m
[1mdiff --git a/macos/Runner/Release.entitlements b/macos/Runner/Release.entitlements[m
[1mindex 852fa1a..3618034 100644[m
[1m--- a/macos/Runner/Release.entitlements[m
[1m+++ b/macos/Runner/Release.entitlements[m
[36m@@ -2,6 +2,8 @@[m
 <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">[m
 <plist version="1.0">[m
 <dict>[m
[32m+[m	[32m<key>com.apple.security.network.client</key>[m
[32m+[m	[32m<true/>[m
 	<key>com.apple.security.app-sandbox</key>[m
 	<true/>[m
 </dict>[m
[1mdiff --git a/pubspec.lock b/pubspec.lock[m
[1mindex 976584e..4781f33 100644[m
[1m--- a/pubspec.lock[m
[1m+++ b/pubspec.lock[m
[36m@@ -1,6 +1,46 @@[m
 # Generated by pub[m
 # See https://dart.dev/tools/pub/glossary#lockfile[m
 packages:[m
[32m+[m[32m  app_links:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: app_links[m
[32m+[m[32m      sha256: f8db46d2ea9ff6f3a37191a7fd5b7813da1253ace8c32c1b9eadace41d1188ea[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "7.2.1"[m
[32m+[m[32m  app_links_linux:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: app_links_linux[m
[32m+[m[32m      sha256: f5f7173a78609f3dfd4c2ff2c95bd559ab43c80a87dc6a095921d96c05688c81[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "1.0.3"[m
[32m+[m[32m  app_links_platform_interface:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: app_links_platform_interface[m
[32m+[m[32m      sha256: "7546f09a6e93f4a2df2fe2bd40a5c6c64310ac461b036d82b43033be7a59f809"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.0.4"[m
[32m+[m[32m  app_links_web:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: app_links_web[m
[32m+[m[32m      sha256: af060ed76183f9e2b87510a9480e56a5352b6c249778d07bd2c95fc35632a555[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "1.0.4"[m
[32m+[m[32m  args:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: args[m
[32m+[m[32m      sha256: d0481093c50b1da8910eb0bb301626d4d8eb7284aa739614d2b394ee09e3ea04[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.7.0"[m
   async:[m
     dependency: transitive[m
     description:[m
[36m@@ -33,6 +73,14 @@[m [mpackages:[m
       url: "https://pub.dev"[m
     source: hosted[m
     version: "1.1.3"[m
[32m+[m[32m  code_assets:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: code_assets[m
[32m+[m[32m      sha256: "828110d598123b5ea96c00c9f3c72105bf79f8ee36c20a39b26209ade421ec57"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.1.0"[m
   collection:[m
     dependency: transitive[m
     description:[m
[36m@@ -41,6 +89,22 @@[m [mpackages:[m
       url: "https://pub.dev"[m
     source: hosted[m
     version: "1.19.1"[m
[32m+[m[32m  convert:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: convert[m
[32m+[m[32m      sha256: b30acd5944035672bc15c6b7a8b47d773e41e2f17de064350988c5d02adb1c68[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "3.1.2"[m
[32m+[m[32m  crypto:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: crypto[m
[32m+[m[32m      sha256: c8ea0233063ba03258fbcf2ca4d6dadfefe14f02fab57702265467a19f27fadf[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "3.0.7"[m
   cupertino_icons:[m
     dependency: "direct main"[m
     description:[m
[36m@@ -49,6 +113,14 @@[m [mpackages:[m
       url: "https://pub.dev"[m
     source: hosted[m
     version: "1.0.9"[m
[32m+[m[32m  dart_jsonwebtoken:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: dart_jsonwebtoken[m
[32m+[m[32m      sha256: ad84e60181696513d04d5f2078e0bbc20365b911f46f647797317414bdc88fbe[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "3.4.1"[m
   fake_async:[m
     dependency: transitive[m
     description:[m
[36m@@ -57,6 +129,22 @@[m [mpackages:[m
       url: "https://pub.dev"[m
     source: hosted[m
     version: "1.3.3"[m
[32m+[m[32m  ffi:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: ffi[m
[32m+[m[32m      sha256: "6d7fd89431262d8f3125e81b50d3847a091d846eafcd4fdb88dd06f36d705a45"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.2.0"[m
[32m+[m[32m  file:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: file[m
[32m+[m[32m      sha256: a3b4f84adafef897088c160faf7dfffb7696046cb13ae90b508c2cbc95d3b8d4[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "7.0.1"[m
   flutter:[m
     dependency: "direct main"[m
     description: flutter[m
[36m@@ -75,6 +163,99 @@[m [mpackages:[m
     description: flutter[m
     source: sdk[m
     version: "0.0.0"[m
[32m+[m[32m  flutter_web_plugins:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description: flutter[m
[32m+[m[32m    source: sdk[m
[32m+[m[32m    version: "0.0.0"[m
[32m+[m[32m  functions_client:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: functions_client[m
[32m+[m[32m      sha256: "931e822688d2e97867b2300e2fdbb08c9db73f8653fc83efc7a259d2e0cca769"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.7.1"[m
[32m+[m[32m  google_fonts:[m
[32m+[m[32m    dependency: "direct main"[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: google_fonts[m
[32m+[m[32m      sha256: ba03d03bcaa2f6cb7bd920e3b5027181db75ab524f8891c8bc3aa603885b8055[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "6.3.3"[m
[32m+[m[32m  gotrue:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: gotrue[m
[32m+[m[32m      sha256: cd73a6de4198baca71341177bed233673d7965aca2a0257ab5561feb2abdaf59[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.27.2"[m
[32m+[m[32m  gtk:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: gtk[m
[32m+[m[32m      sha256: "4ff85b2a16724029dd9e5bbb5a94b6918f9973f74ba571c949d2002801879cf5"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.2.0"[m
[32m+[m[32m  hooks:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: hooks[m
[32m+[m[32m      sha256: eaac480a35ec0814146c2c48d96aaa829e0e44a7662c88ae84c9edf4bc35651f[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.2.0"[m
[32m+[m[32m  http:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: http[m
[32m+[m[32m      sha256: "87721a4a50b19c7f1d49001e51409bddc46303966ce89a65af4f4e6004896412"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "1.6.0"[m
[32m+[m[32m  http_parser:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: http_parser[m
[32m+[m[32m      sha256: "178d74305e7866013777bab2c3d8726205dc5a4dd935297175b19a23a2e66571"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "4.1.2"[m
[32m+[m[32m  jni:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: jni[m
[32m+[m[32m      sha256: "6b9ca0602fef0230e83149afbe3f9f8227e94f2bbe84a1da4f14d699742f402d"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "1.1.0"[m
[32m+[m[32m  jni_flutter:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: jni_flutter[m
[32m+[m[32m      sha256: b2310cdd4c18c65c081ab141a41efa94aa26c65431803703ece51996f174f351[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "1.0.3"[m
[32m+[m[32m  jni_util:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: jni_util[m
[32m+[m[32m      sha256: "1ba86da04a5f2bf18fde2edb235587e70c5b0fc5bd4ba955f46b00942c3fc35f"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "1.0.0"[m
[32m+[m[32m  json_annotation:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: json_annotation[m
[32m+[m[32m      sha256: "2a743920d81b7910627f68ee2c9ac1fc0bfee32b9fc3403587d7c6791ca12f80"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "4.12.0"[m
   leak_tracker:[m
     dependency: transitive[m
     description:[m
[36m@@ -107,6 +288,14 @@[m [mpackages:[m
       url: "https://pub.dev"[m
     source: hosted[m
     version: "6.1.0"[m
[32m+[m[32m  logging:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: logging[m
[32m+[m[32m      sha256: c8245ada5f1717ed44271ed1c26b8ce85ca3228fd2ffdb75468ab01979309d61[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "1.3.0"[m
   matcher:[m
     dependency: transitive[m
     description:[m
[36m@@ -127,10 +316,50 @@[m [mpackages:[m
     dependency: transitive[m
     description:[m
       name: meta[m
[31m-      sha256: c82594181e3312f3d0695fc95aaaf7758d75b8d4ae2bbecf223b9fd5109a059d[m
[32m+[m[32m      sha256: "307249ce4ff29d58a18e97f6345f539382eb9c9c29ecda628900f31de0443dd9"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "1.19.0"[m
[32m+[m[32m  mime:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: mime[m
[32m+[m[32m      sha256: bd47de35f07e27267e69c8c8b22edf9473bfee170a60d60fcc93730c5144b7f6[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.1.0"[m
[32m+[m[32m  nested:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: nested[m
[32m+[m[32m      sha256: "03bac4c528c64c95c722ec99280375a6f2fc708eec17c7b3f07253b626cd2a20"[m
       url: "https://pub.dev"[m
     source: hosted[m
[31m-    version: "1.18.3"[m
[32m+[m[32m    version: "1.0.0"[m
[32m+[m[32m  objective_c:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: objective_c[m
[32m+[m[32m      sha256: "5c80c2ad6e2c0397de5db38c6d653e69616a3397e13aa7633bf39eb668f2041b"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "9.6.2"[m
[32m+[m[32m  package_config:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: package_config[m
[32m+[m[32m      sha256: ffcf4cf3d6c0b74ac43708d9f56625506e8a68aa935abe9d267a7330f320eb5d[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "3.0.0"[m
[32m+[m[32m  passkeys_platform_interface:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: passkeys_platform_interface[m
[32m+[m[32m      sha256: "5fca044a6f1a3c5abff645ca5a5417b613c130d1c4e08513ba9182c7f4834619"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.10.0"[m
   path:[m
     dependency: transitive[m
     description:[m
[36m@@ -139,6 +368,174 @@[m [mpackages:[m
       url: "https://pub.dev"[m
     source: hosted[m
     version: "1.9.1"[m
[32m+[m[32m  path_provider:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: path_provider[m
[32m+[m[32m      sha256: a7f4874f987173da295a61c181b8ee71dab59b332a486b391babf26a1b884825[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.1.6"[m
[32m+[m[32m  path_provider_android:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: path_provider_android[m
[32m+[m[32m      sha256: "69cbd515a62b94d32a7944f086b2f82b4ac40a1d45bebfc00813a430ab2dabcd"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.3.1"[m
[32m+[m[32m  path_provider_foundation:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: path_provider_foundation[m
[32m+[m[32m      sha256: "2a376b7d6392d80cd3705782d2caa734ca4727776db0b6ec36ef3f1855197699"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.6.0"[m
[32m+[m[32m  path_provider_linux:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: path_provider_linux[m
[32m+[m[32m      sha256: "58c2005f147315b11e9b4a7bc889cd5203e250cba8e3f012dae259b4972b5c16"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.2.2"[m
[32m+[m[32m  path_provider_platform_interface:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: path_provider_platform_interface[m
[32m+[m[32m      sha256: "484838772624c3a4b94f1e44a3e19897fee738f2d5c4ce448443b0417f7c9dda"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.1.3"[m
[32m+[m[32m  path_provider_windows:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: path_provider_windows[m
[32m+[m[32m      sha256: bd6f00dbd873bfb70d0761682da2b3a2c2fccc2b9e84c495821639601d81afe7[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.3.0"[m
[32m+[m[32m  platform:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: platform[m
[32m+[m[32m      sha256: a36d119c13416516a7b5913fbe8af8531e11633d784c550b2125f76c758524ec[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "3.2.0"[m
[32m+[m[32m  plugin_platform_interface:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: plugin_platform_interface[m
[32m+[m[32m      sha256: "4820fbfdb9478b1ebae27888254d445073732dae3d6ea81f0b7e06d5dedc3f02"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.1.8"[m
[32m+[m[32m  pointycastle:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: pointycastle[m
[32m+[m[32m      sha256: "92aa3841d083cc4b0f4709b5c74fd6409a3e6ba833ffc7dc6a8fee096366acf5"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "4.0.0"[m
[32m+[m[32m  postgrest:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: postgrest[m
[32m+[m[32m      sha256: b7f957273ba6a1c26cefa987ac524f4138e9ab7542fbb9e6abdfddacb9895a21[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.9.1"[m
[32m+[m[32m  provider:[m
[32m+[m[32m    dependency: "direct main"[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: provider[m
[32m+[m[32m      sha256: "4e82183fa20e5ca25703ead7e05de9e4cceed1fbd1eadc1ac3cb6f565a09f272"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "6.1.5+1"[m
[32m+[m[32m  pub_semver:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: pub_semver[m
[32m+[m[32m      sha256: "261236774e8b1d69cfc6b9eabbc96c40f25e7a2d6b171f3385d4f65d5734fb24"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.2.1"[m
[32m+[m[32m  realtime_client:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: realtime_client[m
[32m+[m[32m      sha256: ff731ce21fd775e0d7accfb1eaccdcf47b687610720822ba8b9fd8f5bccb2bd9[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.13.0"[m
[32m+[m[32m  record_use:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: record_use[m
[32m+[m[32m      sha256: "1cb8564af8d43b464294411db9217f5ec04891c6f22ee2c32d73ae05e88a6bd2"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "1.1.1"[m
[32m+[m[32m  shared_preferences:[m
[32m+[m[32m    dependency: "direct main"[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: shared_preferences[m
[32m+[m[32m      sha256: c3025c5534b01739267eb7d76959bbc25a6d10f6988e1c2a3036940133dd10bf[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.5.5"[m
[32m+[m[32m  shared_preferences_android:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: shared_preferences_android[m
[32m+[m[32m      sha256: "1e12aafe408aa50da80edfd679a2a6bf63ba7ab37c7fa98286da459a757b3399"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.4.28"[m
[32m+[m[32m  shared_preferences_foundation:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: shared_preferences_foundation[m
[32m+[m[32m      sha256: "2ec3934efa51e46117f23031cc141b8fc878e8525b94ec1ea4f7f586cf1b47ea"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.5.7"[m
[32m+[m[32m  shared_preferences_linux:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: shared_preferences_linux[m
[32m+[m[32m      sha256: "580abfd40f415611503cae30adf626e6656dfb2f0cee8f465ece7b6defb40f2f"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.4.1"[m
[32m+[m[32m  shared_preferences_platform_interface:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: shared_preferences_platform_interface[m
[32m+[m[32m      sha256: "649dc798a33931919ea356c4305c2d1f81619ea6e92244070b520187b5140ef9"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.4.2"[m
[32m+[m[32m  shared_preferences_web:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: shared_preferences_web[m
[32m+[m[32m      sha256: c49bd060261c9a3f0ff445892695d6212ff603ef3115edbb448509d407600019[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.4.3"[m
[32m+[m[32m  shared_preferences_windows:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: shared_preferences_windows[m
[32m+[m[32m      sha256: "94ef0f72b2d71bc3e700e025db3710911bd51a71cefb65cc609dd0d9a982e3c1"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.4.1"[m
   sky_engine:[m
     dependency: transitive[m
     description: flutter[m
[36m@@ -160,6 +557,14 @@[m [mpackages:[m
       url: "https://pub.dev"[m
     source: hosted[m
     version: "1.12.2"[m
[32m+[m[32m  storage_client:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: storage_client[m
[32m+[m[32m      sha256: b951281b8e2b293460f0e6cc4e866f2546681390f0e37d24fbbd7b4a0deb27a3[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.8.1"[m
   stream_channel:[m
     dependency: transitive[m
     description:[m
[36m@@ -176,6 +581,30 @@[m [mpackages:[m
       url: "https://pub.dev"[m
     source: hosted[m
     version: "1.4.1"[m
[32m+[m[32m  supabase:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: supabase[m
[32m+[m[32m      sha256: "3662449640972335e50d075a1fceb000b9217e403564305d129a4d287ff4b4c9"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.16.2"[m
[32m+[m[32m  supabase_common:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: supabase_common[m
[32m+[m[32m      sha256: a7961a44953cf8d9da049381fc3377516348255042fbb12b9d4f8540816f2fe9[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "0.1.2"[m
[32m+[m[32m  supabase_flutter:[m
[32m+[m[32m    dependency: "direct main"[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: supabase_flutter[m
[32m+[m[32m      sha256: "9698f61e83907b939fd6ee6bbf833d8456541e29cb38e9c08e52ebf88fa9faf4"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.18.0"[m
   term_glyph:[m
     dependency: transitive[m
     description:[m
[36m@@ -192,14 +621,86 @@[m [mpackages:[m
       url: "https://pub.dev"[m
     source: hosted[m
     version: "0.7.12"[m
[32m+[m[32m  typed_data:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: typed_data[m
[32m+[m[32m      sha256: f9049c039ebfeb4cf7a7104a675823cd72dba8297f264b6637062516699fa006[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "1.4.0"[m
[32m+[m[32m  url_launcher:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: url_launcher[m
[32m+[m[32m      sha256: f6a7e5c4835bb4e3026a04793a4199ca2d14c739ec378fdfe23fc8075d0439f8[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "6.3.2"[m
[32m+[m[32m  url_launcher_android:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: url_launcher_android[m
[32m+[m[32m      sha256: "611e87fb320b70d1dd721dc46af89c98aceccea9b31fde49e084591414e0c610"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "6.3.33"[m
[32m+[m[32m  url_launcher_ios:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: url_launcher_ios[m
[32m+[m[32m      sha256: "8faa1aab294f1ab4040b43660c887b0418d5fa4f0cffef76a484e6aa1092eb4a"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "6.4.2"[m
[32m+[m[32m  url_launcher_linux:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: url_launcher_linux[m
[32m+[m[32m      sha256: "10f86fef4c2c43563fa6c211ff9cf757adf4d3ab762c56bd430664a947d70cd0"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "3.2.3"[m
[32m+[m[32m  url_launcher_macos:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: url_launcher_macos[m
[32m+[m[32m      sha256: "5e835a3b869c2d70325349c81c5a45c28e20791265b67b2669da6b08c5cd5201"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "3.2.6"[m
[32m+[m[32m  url_launcher_platform_interface:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: url_launcher_platform_interface[m
[32m+[m[32m      sha256: "552f8a1e663569be95a8190206a38187b531910283c3e982193e4f2733f01029"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.3.2"[m
[32m+[m[32m  url_launcher_web:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: url_launcher_web[m
[32m+[m[32m      sha256: "85c81589622fbc87c1c683aaea164d3604a7777495a79d91e39ffcdec39ddb34"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.4.3"[m
[32m+[m[32m  url_launcher_windows:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: url_launcher_windows[m
[32m+[m[32m      sha256: "6c5ad3f22cd4c38e089b81963b3cd7bb83b111b2df5dce008bb066162f42e429"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "3.1.6"[m
   vector_math:[m
     dependency: transitive[m
     description:[m
       name: vector_math[m
[31m-      sha256: "1d774bbdf6b72a0b12122fc1560c9c2d2a67db5a4a4cc2bd8a5c990ab20e3188"[m
[32m+[m[32m      sha256: "92b9910f66ed1057fd4da7b040ae7c74cafacf885bdc81be496928d5049b032d"[m
       url: "https://pub.dev"[m
     source: hosted[m
[31m-    version: "2.4.0"[m
[32m+[m[32m    version: "2.4.3"[m
   vm_service:[m
     dependency: transitive[m
     description:[m
[36m@@ -208,6 +709,54 @@[m [mpackages:[m
       url: "https://pub.dev"[m
     source: hosted[m
     version: "15.3.0"[m
[32m+[m[32m  web:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: web[m
[32m+[m[32m      sha256: "868d88a33d8a87b18ffc05f9f030ba328ffefba92d6c127917a2ba740f9cfe4a"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "1.1.1"[m
[32m+[m[32m  web_socket:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: web_socket[m
[32m+[m[32m      sha256: "34d64019aa8e36bf9842ac014bb5d2f5586ca73df5e4d9bf5c936975cae6982c"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "1.0.1"[m
[32m+[m[32m  web_socket_channel:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: web_socket_channel[m
[32m+[m[32m      sha256: d645757fb0f4773d602444000a8131ff5d48c9e47adfe9772652dd1a4f2d45c8[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "3.0.3"[m
[32m+[m[32m  xdg_directories:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: xdg_directories[m
[32m+[m[32m      sha256: "7a3f37b05d989967cdddcbb571f1ea834867ae2faa29725fd085180e0883aa15"[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "1.1.0"[m
[32m+[m[32m  yaml:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: yaml[m
[32m+[m[32m      sha256: f67cdd8e07d3c6329146aaef1ba043542b3134c12489f553ca9a7435d1068aea[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "3.1.4"[m
[32m+[m[32m  yet_another_json_isolate:[m
[32m+[m[32m    dependency: transitive[m
[32m+[m[32m    description:[m
[32m+[m[32m      name: yet_another_json_isolate[m
[32m+[m[32m      sha256: eaa26beb5990b25a49d942374fd5a0c5aa67a837e03b14b4c26134aaa1ed01a9[m
[32m+[m[32m      url: "https://pub.dev"[m
[32m+[m[32m    source: hosted[m
[32m+[m[32m    version: "2.1.1"[m
 sdks:[m
[31m-  dart: ">=3.13.4 <4.0.0"[m
[31m-  flutter: ">=3.18.0-18.0.pre.54"[m
[32m+[m[32m  dart: ">=3.12.0 <4.0.0"[m
[32m+[m[32m  flutter: ">=3.44.0"[m
[1mdiff --git a/pubspec.yaml b/pubspec.yaml[m
[1mindex b59bc2b..dd59b07 100644[m
[1m--- a/pubspec.yaml[m
[1m+++ b/pubspec.yaml[m
[36m@@ -1,89 +1,30 @@[m
 name: herbal_store[m
[31m-description: "A new Flutter project."[m
[31m-# The following line prevents the package from being accidentally published to[m
[31m-# pub.dev using `flutter pub publish`. This is preferred for private packages.[m
[31m-publish_to: 'none' # Remove this line if you wish to publish to pub.dev[m
[32m+[m[32mdescription: "Herbify — herbal store customer app powered by Supabase."[m
[32m+[m[32mpublish_to: 'none'[m
 [m
[31m-# The following defines the version and build number for your application.[m
[31m-# A version number is three numbers separated by dots, like 1.2.43[m
[31m-# followed by an optional build number separated by a +.[m
[31m-# Both the version and the builder number may be overridden in flutter[m
[31m-# build by specifying --build-name and --build-number, respectively.[m
[31m-# In Android, build-name is used as versionName while build-number used as versionCode.[m
[31m-# Read more about Android versioning at https://developer.android.com/studio/publish/versioning[m
[31m-# In iOS, build-name is used as CFBundleShortVersionString while build-number is used as CFBundleVersion.[m
[31m-# Read more about iOS versioning at[m
[31m-# https://developer.apple.com/library/archive/documentation/General/Reference/InfoPlistKeyReference/Articles/CoreFoundationKeys.html[m
[31m-# In Windows, build-name is used as the major, minor, and patch parts[m
[31m-# of the product and file versions while build-number is used as the build suffix.[m
[31m-version: 1.0.0+1[m
[32m+[m[32mversion: 2.0.0+2[m
 [m
 environment:[m
[31m-  sdk: ^3.13.4[m
[32m+[m[32m  sdk: ^3.8.0[m
 [m
[31m-# Dependencies specify other packages that your package needs in order to work.[m
[31m-# To automatically upgrade your package dependencies to the latest versions[m
[31m-# consider running `flutter pub upgrade --major-versions`. Alternatively,[m
[31m-# dependencies can be manually updated by changing the version numbers below to[m
[31m-# the latest version available on pub.dev. To see which dependencies have newer[m
[31m-# versions available, run `flutter pub outdated`.[m
 dependencies:[m
   flutter:[m
     sdk: flutter[m
 [m
[31m-  # The following adds the Cupertino Icons font to your application.[m
[31m-  # Use with the CupertinoIcons class for iOS style icons.[m
[32m+[m[32m  # Backend: auth, database, storage[m
[32m+[m[32m  supabase_flutter: ^2.9.0[m
[32m+[m[32m  # Simple state management[m
[32m+[m[32m  provider: ^6.1.2[m
[32m+[m[32m  # Saves the shopping bag on the device[m
[32m+[m[32m  shared_preferences: ^2.3.2[m
[32m+[m[32m  # Typography (Playfair Display + Inter)[m
[32m+[m[32m  google_fonts: ^6.2.1[m
   cupertino_icons: ^1.0.8[m
 [m
 dev_dependencies:[m
   flutter_test:[m
     sdk: flutter[m
[31m-[m
[31m-  # The "flutter_lints" package below contains a set of recommended lints to[m
[31m-  # encourage good coding practices. The lint set provided by the package is[m
[31m-  # activated in the `analysis_options.yaml` file located at the root of your[m
[31m-  # package. See that file for information about deactivating specific lint[m
[31m-  # rules and activating additional ones.[m
   flutter_lints: ^6.0.0[m
 [m
[31m-# For information on the generic Dart part of this file, see the[m
[31m-# following page: https://dart.dev/tools/pub/pubspec[m
[31m-[m
[31m-# The following section is specific to Flutter packages.[m
 flutter:[m
[31m-[m
[31m-  # The following line ensures that the Material Icons font is[m
[31m-  # included with your application, so that you can use the icons in[m
[31m-  # the material Icons class.[m
   uses-material-design: true[m
[31m-[m
[31m-  # To add assets to your application, add an assets section, like this:[m
[31m-  # assets:[m
[31m-  #   - images/a_dot_burr.jpeg[m
[31m-  #   - images/a_dot_ham.jpeg[m
[31m-[m
[31m-  # An image asset can refer to one or more resolution-specific "variants", see[m
[31m-  # https://flutter.dev/to/resolution-aware-images[m
[31m-[m
[31m-  # For details regarding adding assets from package dependencies, see[m
[31m-  # https://flutter.dev/to/asset-from-package[m
[31m-[m
[31m-  # To add custom fonts to your application, add a fonts section here,[m
[31m-  # in this "flutter" section. Each entry in this list should have a[m
[31m-  # "family" key with the font family name, and a "fonts" key with a[m
[31m-  # list giving the asset and other descriptors for the font. For[m
[31m-  # example:[m
[31m-  # fonts:[m
[31m-  #   - family: Schyler[m
[31m-  #     fonts:[m
[31m-  #       - asset: fonts/Schyler-Regular.ttf[m
[31m-  #       - asset: fonts/Schyler-Italic.ttf[m
[31m-  #         style: italic[m
[31m-  #   - family: Trajan Pro[m
[31m-  #     fonts:[m
[31m-  #       - asset: fonts/TrajanPro.ttf[m
[31m-  #       - asset: fonts/TrajanPro_Bold.ttf[m
[31m-  #         weight: 700[m
[31m-  #[m
[31m-  # For details regarding fonts from package dependencies,[m
[31m-  # see https://flutter.dev/to/font-from-package[m
[1mdiff --git a/test/store_controller_test.dart b/test/store_controller_test.dart[m
[1mdeleted file mode 100644[m
[1mindex 10395fb..0000000[m
[1m--- a/test/store_controller_test.dart[m
[1m+++ /dev/null[m
[36m@@ -1,114 +0,0 @@[m
[31m-import 'package:flutter_test/flutter_test.dart';[m
[31m-import 'package:herbal_store/models/product.dart';[m
[31m-import 'package:herbal_store/models/store_order.dart';[m
[31m-import 'package:herbal_store/services/store_controller.dart';[m
[31m-[m
[31m-void main() {[m
[31m-  late StoreController controller;[m
[31m-[m
[31m-  setUp(() {[m
[31m-    controller = StoreController(clock: () => DateTime.utc(2026, 9, 30));[m
[31m-  });[m
[31m-[m
[31m-  tearDown(() => controller.dispose());[m
[31m-[m
[31m-  test('catalogue uses stable IDs and typed prices', () {[m
[31m-    final saffron = controller.productById('safron-zafran');[m
[31m-[m
[31m-    expect(controller.products, hasLength(87));[m
[31m-    expect(saffron.displayPrice, 'Rs 1500/gm');[m
[31m-    expect([m
[31m-      controller.productById('phool-makhana').displayPrice,[m
[31m-      'Rs 1500/250gm',[m
[31m-    );[m
[31m-    expect(controller.productById('chia-seeds').displayPrice, 'Rs 800/250gm');[m
[31m-    expect([m
[31m-      controller.productById('hibiscus-flower-tea').displayPrice,[m
[31m-      'Rs 200/50gm',[m
[31m-    );[m
[31m-    expect([m
[31m-      controller.productById('lavender-flower-ustakhadoos').displayPrice,[m
[31m-      'Rs 200/50gm',[m
[31m-    );[m
[31m-    expect([m
[31m-      controller.productsFor(ProductCategory.herbs, ' aAmLa '),[m
[31m-      hasLength(1),[m
[31m-    );[m
[31m-    expect([m
[31m-      controller.productsFor(ProductCategory.herbs, 'tulsi'),[m
[31m-      contains(controller.productById('tulsi-tea-blend')),[m
[31m-    );[m
[31m-    expect(controller.productsFor(ProductCategory.stomachCare, '').length, 17);[m
[31m-    expect([m
[31m-      controller.productById('stomach-pachnol-100').detail,[m
[31m-      'Pachnol • 100 pills',[m
[31m-    );[m
[31m-    expect([m
[31m-      controller.productById('stomach-pachnol-100').displayPrice,[m
[31m-      'Price pending verification',[m
[31m-    );[m
[31m-  });[m
[31m-[m
[31m-  test('rejects unknown products and caps cart quantities', () {[m
[31m-    expect(() => controller.addToCart('missing-product'), throwsArgumentError);[m
[31m-    expect(() => controller.addToCart('stomach-pachnol-100'), throwsStateError);[m
[31m-[m
[31m-    for ([m
[31m-      var index = 0;[m
[31m-      index < StoreController.maxQuantityPerProduct;[m
[31m-      index++[m
[31m-    ) {[m
[31m-      controller.addToCart('ispagol-boosi');[m
[31m-    }[m
[31m-[m
[31m-    expect(controller.cartCount, StoreController.maxQuantityPerProduct);[m
[31m-    expect(() => controller.addToCart('ispagol-boosi'), throwsStateError);[m
[31m-  });[m
[31m-[m
[31m-  test('checkout validates details and leaves cart unchanged on failure', () {[m
[31m-    controller.addToCart('ispagol-boosi');[m
[31m-[m
[31m-    expect([m
[31m-      () => controller.placeOrder([m
[31m-        customerName: 'Sam Customer',[m
[31m-        phone: 'not-a-phone',[m
[31m-        address: '12 Garden Road',[m
[31m-        paymentMethod: PaymentMethod.cashOnDelivery,[m
[31m-      ),[m
[31m-      throwsArgumentError,[m
[31m-    );[m
[31m-    expect(controller.cartCount, 1);[m
[31m-    expect(controller.orders, isEmpty);[m
[31m-  });[m
[31m-[m
[31m-  test([m
[31m-    'order snapshots prices, clears cart, and enforces status transitions',[m
[31m-    () {[m
[31m-      controller[m
[31m-        ..addToCart('ispagol-boosi')[m
[31m-        ..addToCart('ispagol-boosi');[m
[31m-[m
[31m-      final order = controller.placeOrder([m
[31m-        customerName: '  Sam Customer  ',[m
[31m-        phone: ' 03001234567 ',[m
[31m-        address: ' 12 Garden Road ',[m
[31m-        paymentMethod: PaymentMethod.cashOnDelivery,[m
[31m-      );[m
[31m-[m
[31m-      expect(order.customerName, 'Sam Customer');[m
[31m-      expect(order.phone, '03001234567');[m
[31m-      expect(order.items.single.productName, 'Ispagol Boosi');[m
[31m-      expect(order.items.single.quantity, 2);[m
[31m-      expect(order.totalRupees, 1200);[m
[31m-      expect(controller.cartCount, 0);[m
[31m-      expect(() => order.items.clear(), throwsUnsupportedError);[m
[31m-[m
[31m-      controller.updateOrderStatus(order.number, OrderStatus.confirmed);[m
[31m-      expect(controller.latestOrder?.status, OrderStatus.confirmed);[m
[31m-      expect([m
[31m-        () => controller.updateOrderStatus(order.number, OrderStatus.pending),[m
[31m-        throwsStateError,[m
[31m-      );[m
[31m-    },[m
[31m-  );[m
[31m-}[m
[1mdiff --git a/test/widget_test.dart b/test/widget_test.dart[m
[1mindex 45f25b0..4924675 100644[m
[1m--- a/test/widget_test.dart[m
[1m+++ b/test/widget_test.dart[m
[36m@@ -1,113 +1,61 @@[m
[31m-// This is a basic Flutter widget test.[m
[31m-//[m
[31m-// To perform an interaction with a widget in your test, use the WidgetTester[m
[31m-// utility in the flutter_test package. For example, you can send tap and scroll[m
[31m-// gestures. You can also use WidgetTester to find child widgets in the widget[m
[31m-// tree, read text, and verify that the values of widget properties are correct.[m
[31m-[m
 import 'package:flutter/material.dart';[m
 import 'package:flutter_test/flutter_test.dart';[m
[31m-[m
 import 'package:herbal_store/main.dart';[m
[31m-import 'package:herbal_store/models/store_order.dart';[m
[31m-[m
[31m-void main() {[m
[31m-  testWidgets([m
[31m-    'browse exposes care categories without guessed medicine prices',[m
[31m-    (WidgetTester tester) async {[m
[31m-      tester.view.physicalSize = const Size(1000, 900);[m
[31m-      tester.view.devicePixelRatio = 1;[m
[31m-      addTearDown(tester.view.resetPhysicalSize);[m
[31m-      addTearDown(tester.view.resetDevicePixelRatio);[m
[31m-[m
[31m-      await tester.pumpWidget(const HerbalStoreApp());[m
[31m-      expect(find.text('HERBS'), findsWidgets);[m
[31m-      expect(find.text('PACKED ITEMS'), findsWidgets);[m
[31m-      expect(find.text('PREMIUM PRODUCTS'), findsWidgets);[m
[31m-      expect(find.text('STOMACH CARE MEDICINE'), findsNothing);[m
[32m+[m[32mimport 'package:herbal_store/state/cart_controller.dart';[m
[32m+[m[32mimport 'package:herbal_store/ui/theme.dart';[m
 [m
[31m-      await tester.tap(find.text('Browse'));[m
[31m-      await tester.pumpAndSettle();[m
[31m-      await tester.tap(find.text('MEDICINES'));[m
[31m-      await tester.pumpAndSettle();[m
[31m-      await tester.tap(find.text('STOMACH CARE MEDICINE').first);[m
[31m-      await tester.pumpAndSettle();[m
[32m+[m[32mimport 'fake_store_api.dart';[m
 [m
[31m-      expect(find.text('Pachnol'), findsOneWidget);[m
[31m-      expect(find.text('PRICE PENDING'), findsWidgets);[m
[31m-      expect(find.text('PRICE NOT VERIFIED'), findsWidgets);[m
[31m-      expect(find.text('ADD TO BAG'), findsNothing);[m
[31m-    },[m
[31m-  );[m
[32m+[m[32mvoid main() {[m
[32m+[m[32m  setUpAll(() => AppFonts.useGoogleFonts = false);[m
 [m
[31m-  testWidgets('search finds products across all categories', ([m
[31m-    WidgetTester tester,[m
[32m+[m[32m  testWidgets('storefront loads products, searches, adds to bag and asks to sign in at checkout', ([m
[32m+[m[32m    tester,[m
   ) async {[m
[31m-    tester.view.physicalSize = const Size(1000, 900);[m
[32m+[m[32m    tester.view.physicalSize = const Size(430, 932);[m
     tester.view.devicePixelRatio = 1;[m
     addTearDown(tester.view.resetPhysicalSize);[m
     addTearDown(tester.view.resetDevicePixelRatio);[m
 [m
[31m-    await tester.pumpWidget(const HerbalStoreApp());[m
[31m-    await tester.tap(find.text('Browse'));[m
[31m-    await tester.pumpAndSettle();[m
[31m-    await tester.enterText(find.byType(TextField).first, 'Tulsi');[m
[32m+[m[32m    final api = FakeStoreApi();[m
[32m+[m[32m    addTearDown(api.dispose);[m
[32m+[m[32m    await tester.pumpWidget(HerbifyApp(api: api, cartStorage: MemoryCartStorage()));[m
     await tester.pumpAndSettle();[m
 [m
[31m-    expect(find.text('Tulsi Tea Blend'), findsOneWidget);[m
[31m-    expect(find.text('Ispagol Boosi'), findsNothing);[m
[31m-  });[m
[32m+[m[32m    // Home shows data that came from the (fake) database.[m
[32m+[m[32m    expect(find.text('Featured'), findsOneWidget);[m
[32m+[m[32m    expect(find.text('Honey Bari'), findsWidgets);[m
 [m
[31m-  testWidgets('customer can favourite, checkout, and manage order status', ([m
[31m-    WidgetTester tester,[m
[31m-  ) async {[m
[31m-    tester.view.physicalSize = const Size(1000, 900);[m
[31m-    tester.view.devicePixelRatio = 1;[m
[31m-    addTearDown(tester.view.resetPhysicalSize);[m
[31m-    addTearDown(tester.view.resetDevicePixelRatio);[m
[31m-[m
[31m-    await tester.pumpWidget(const HerbalStoreApp());[m
[31m-[m
[31m-    expect(find.text('BOTANICAL GOODS'), findsOneWidget);[m
[31m-    expect(find.text('HERBS'), findsWidgets);[m
[31m-    expect(find.text('PACKED ITEMS'), findsWidgets);[m
[31m-    expect(find.text('PREMIUM PRODUCTS'), findsWidgets);[m
[32m+[m[32m    // There is no admin switch anywhere in the customer app.[m
[32m+[m[32m    await tester.tap(find.byIcon(Icons.person_outline_rounded));[m
[32m+[m[32m    await tester.pumpAndSettle();[m
[32m+[m[32m    expect(find.textContaining('Admin'), findsNothing);[m
[32m+[m[32m    expect(find.text('Sign in or create account'), findsOneWidget);[m
 [m
[31m-    await tester.tap(find.byTooltip('Add to favourites').first);[m
[31m-    await tester.pump();[m
[31m-    await tester.tap(find.byTooltip('Favourites'));[m
[32m+[m[32m    // Shop + search.[m
[32m+[m[32m    await tester.tap(find.byIcon(Icons.storefront_outlined));[m
     await tester.pumpAndSettle();[m
[31m-    expect(find.text('Ispagol Boosi'), findsNWidgets(2));[m
[31m-    await tester.tap(find.text('Done'));[m
[32m+[m[32m    await tester.enterText(find.byType(TextField), 'chia');[m
     await tester.pumpAndSettle();[m
[32m+[m[32m    expect(find.text('Chia Seeds'), findsOneWidget);[m
[32m+[m[32m    expect(find.text('Aamla Indian'), findsNothing);[m
[32m+[m[32m    expect(find.text('1 product'), findsOneWidget);[m
 [m
[31m-    await tester.tap(find.text('ADD TO BAG').first);[m
[32m+[m[32m    // Add to bag.[m
[32m+[m[32m    await tester.tap(find.byTooltip('Add to bag'));[m
     await tester.pump();[m
[31m-    await tester.tap(find.byTooltip('Shopping bag'));[m
[31m-    await tester.pumpAndSettle();[m
[31m-    expect(find.text('Total  Rs 600'), findsOneWidget);[m
[31m-    await tester.tap(find.text('Checkout'));[m
[31m-    await tester.pumpAndSettle();[m
[32m+[m[32m    expect(find.text('Chia Seeds added to your bag'), findsOneWidget);[m
[32m+[m[32m    await tester.pumpAndSettle(const Duration(seconds: 3));[m
 [m
[31m-    final fields = find.byType(TextFormField);[m
[31m-    await tester.enterText(fields.at(0), 'Sam Customer');[m
[31m-    await tester.enterText(fields.at(1), '03001234567');[m
[31m-    await tester.enterText(fields.at(2), '12 Garden Road');[m
[31m-    await tester.tap(find.text('Place order'));[m
[32m+[m[32m    // Bag shows server-style totals: 800 + 200 delivery.[m
[32m+[m[32m    await tester.tap(find.byIcon(Icons.shopping_bag_outlined));[m
     await tester.pumpAndSettle();[m
[32m+[m[32m    expect(find.text('Your bag (1)'), findsOneWidget);[m
[32m+[m[32m    expect(find.text('Checkout · Rs 1,000'), findsOneWidget);[m
 [m
[31m-    expect(find.text('YOUR ACCOUNT'), findsOneWidget);[m
[31m-    expect(find.text('Sam Customer'), findsOneWidget);[m
[31m-    expect(find.textContaining('HF-'), findsNWidgets(2));[m
[31m-[m
[31m-    await tester.tap(find.text('Admin'));[m
[31m-    await tester.pumpAndSettle();[m
[31m-    expect(find.text('ORDER MANAGEMENT'), findsOneWidget);[m
[31m-    expect(find.byType(DropdownButton<OrderStatus>), findsOneWidget);[m
[31m-    await tester.tap(find.byType(DropdownButton<OrderStatus>));[m
[31m-    await tester.pumpAndSettle();[m
[31m-    await tester.tap(find.text('Confirmed').last);[m
[32m+[m[32m    // Signed-out customers are asked to sign in before checkout.[m
[32m+[m[32m    await tester.tap(find.text('Checkout · Rs 1,000'));[m
     await tester.pumpAndSettle();[m
[31m-    expect(find.text('Confirmed'), findsNWidgets(2));[m
[32m+[m[32m    expect(find.text('Welcome back'), findsOneWidget);[m
   });[m
 }[m
[1mdiff --git a/web/index.html b/web/index.html[m
[1mindex 245c679..8d63b47 100644[m
[1m--- a/web/index.html[m
[1m+++ b/web/index.html[m
[36m@@ -23,13 +23,13 @@[m
   <!-- iOS meta tags & icons -->[m
   <meta name="mobile-web-app-capable" content="yes">[m
   <meta name="apple-mobile-web-app-status-bar-style" content="black">[m
[31m-  <meta name="apple-mobile-web-app-title" content="herbal_store">[m
[32m+[m[32m  <meta name="apple-mobile-web-app-title" content="Herbify">[m
   <link rel="apple-touch-icon" href="icons/Icon-192.png">[m
 [m
   <!-- Favicon -->[m
   <link rel="icon" type="image/png" href="favicon.png"/>[m
 [m
[31m-  <title>herbal_store</title>[m
[32m+[m[32m  <title>Herbify</title>[m
   <link rel="manifest" href="manifest.json">[m
 </head>[m
 <body>[m
[1mdiff --git a/windows/flutter/generated_plugin_registrant.cc b/windows/flutter/generated_plugin_registrant.cc[m
[1mindex 8b6d468..785a046 100644[m
[1m--- a/windows/flutter/generated_plugin_registrant.cc[m
[1m+++ b/windows/flutter/generated_plugin_registrant.cc[m
[36m@@ -6,6 +6,12 @@[m
 [m
 #include "generated_plugin_registrant.h"[m
 [m
[32m+[m[32m#include <app_links/app_links_plugin_c_api.h>[m
[32m+[m[32m#include <url_launcher_windows/url_launcher_windows.h>[m
 [m
 void RegisterPlugins(flutter::PluginRegistry* registry) {[m
[32m+[m[32m  AppLinksPluginCApiRegisterWithRegistrar([m
[32m+[m[32m      registry->GetRegistrarForPlugin("AppLinksPluginCApi"));[m
[32m+[m[32m  UrlLauncherWindowsRegisterWithRegistrar([m
[32m+[m[32m      registry->GetRegistrarForPlugin("UrlLauncherWindows"));[m
 }[m
[1mdiff --git a/windows/flutter/generated_plugins.cmake b/windows/flutter/generated_plugins.cmake[m
[1mindex b93c4c3..642b1be 100644[m
[1m--- a/windows/flutter/generated_plugins.cmake[m
[1m+++ b/windows/flutter/generated_plugins.cmake[m
[36m@@ -3,9 +3,12 @@[m
 #[m
 [m
 list(APPEND FLUTTER_PLUGIN_LIST[m
[32m+[m[32m  app_links[m
[32m+[m[32m  url_launcher_windows[m
 )[m
 [m
 list(APPEND FLUTTER_FFI_PLUGIN_LIST[m
[32m+[m[32m  jni[m
 )[m
 [m
 set(PLUGIN_BUNDLED_LIBRARIES)[m
