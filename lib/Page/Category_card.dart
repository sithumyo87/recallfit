import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:workout/Constant.dart';

class CategoryCard extends StatelessWidget {
  final String svgSrc;
  final String title;
  final String press;

  const CategoryCard({Key? key,required this.svgSrc,required this.title,required this.press}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return  ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Container(
                    // padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 33, 42, 49),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                      BoxShadow(
                        offset: Offset(0,17),
                        blurRadius: 17,
                        spreadRadius: -23,
                        color: Colors.black
                      )
                    ]
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, '${press}');
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(children: [
                            Spacer(),
                            SvgPicture.asset(svgSrc),
                            Spacer(),
                            Text(title,textAlign: TextAlign.center,style: Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 15,color: Constant.primary),),
                //             Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     Text("Workout", style: Constant.buildTitle(20)),
                //     Icon(
                //       Icons.play_circle_fill,
                //       size: 35,
                //       color: Constant.primary,
                //     )
                //   ],
                // ),
                          ]),
                        ),
                      ),
                    ),
                    
                  ),
      ),
    );
  }
}