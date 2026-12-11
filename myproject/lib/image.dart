import 'package:flutter/material.dart';
import 'package:image_network/image_network.dart';

class MyImage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    // return Image.asset("assets/images/image1.png");
    //   return Image.network("https://cdn.shopaccino.com/igmguru/products/flutter-igmguru1527424732l-80388335842952_m.webp?v=548",
    //   width:300,
    //   height:300,
    //   fit: BoxFit.cover,
    //   );
    // }
    return ImageNetwork(
      image: "https://cdn.shopaccino.com/igmguru/products/flutter-igmguru1527424732l-80388335842952_m.webp?v=548",
      height: 300,
      width: 300,
    );
  }
}
