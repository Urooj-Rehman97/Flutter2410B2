import 'package:flutter/material.dart';

class MyCard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 300,
        width: 280,
        // color: Colors.amber,
        decoration: BoxDecoration(
          // color: Colors.amber,
          border: Border.all(
            color: Colors.black,
            width: 3.0,
            style: BorderStyle.solid
          ),
        ),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.only(left: 5.0),
              height: 160,
              width: 280,
              // color: Colors.amber,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/visual.jpg"),
                ),
              ),
            ),
            SizedBox(height: 10),

            Container(
              margin: EdgeInsets.only(left: 22.0),
              child: Text(
                "Visual Creations",
                // textAlign: TextAlign.left,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
            SizedBox(height: 5),

            Container(
              margin: EdgeInsets.only(left: 22.0, right: 16.0),
              child: Text(
                "Visual Creations is a visual media company specializing in video production. We create visual media for our clients and their marketing campaigns.",
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 8),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              children: [
                
                Container(
                  height: 25,
                  width: 100,
                  margin: EdgeInsets.only(left: 20.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3.0)
                  ),
  
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.tealAccent,
                      
                    ),
                    child: Text(
                      "Read More",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                 Container(
                  height: 25,
                  width: 100,
                  margin: EdgeInsets.only(left: 10.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(3.0)
                  ),
  
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      
                    ),
                    child: Text(
                      "Comments",
                      style: TextStyle(
                        color: Colors.tealAccent,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
