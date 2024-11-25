import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter/src/widgets/placeholder.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerList extends StatefulWidget {
  const ShimmerList({super.key});

  @override
  State<ShimmerList> createState() => _ShimmerListState();
}

class _ShimmerListState extends State<ShimmerList> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(child: 
    ListView.builder(itemCount: 10,itemBuilder: (context,index){
      return Padding(padding: EdgeInsets.symmetric(horizontal: 15),
      child:  Shimmer.fromColors(child: ShimmerLayout(),baseColor: Colors.grey.withOpacity(0.5),highlightColor: Colors.white,),
      );
    })
    );
  }
}


class ShimmerLayout extends StatefulWidget {
  const ShimmerLayout({super.key});

  @override
  State<ShimmerLayout> createState() => _ShimmerLayoutState();
}

class _ShimmerLayoutState extends State<ShimmerLayout> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Row(children: [
          Container(
            height: 50,
            width: 100,
            color: Colors.grey,
          ),
          SizedBox(width: 20,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 15,
                width: MediaQuery.of(context).size.width -200,
                color: Colors.grey,
              ),
              const SizedBox(height: 20,)
            ],
          )
        ]),
      ),
    );
  }
}