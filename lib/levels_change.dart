import 'package:flutter/material.dart';

class LevelChange extends StatefulWidget {
  const LevelChange({super.key});

  @override
  State<LevelChange> createState() => _LevelChangeState();
}

class _LevelChangeState extends State<LevelChange> {
  int level = 8;

  void increasing(){
    setState(() {
      level = level < 12 ? level = level + 1 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(30.0, 40.0, 30.0, 0.0),
      child: Column(


        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/thumb.jpg'),
              radius: 50,
            ),
          ),

          Divider(
            height: 90.0,
            color: Colors.grey[800],
          ),

          Text('NAME',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              letterSpacing: 2.0,
            ),
          ),

          SizedBox(height: 0,),

          Text('Abdul Muhsin',
            style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: Colors.yellow,
                letterSpacing: 2.0
            ),
          ),

          SizedBox(height: 40,),

          Text('CURRENT NINJA LEVEL',
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                letterSpacing: 2.0
            ),
          ),

          Text('$level',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w900,
              color: Colors.yellow,
            ),
          ),

          if(level == 12)
            Text('Level Completed. Congratulations!!!',
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  letterSpacing: 2.0
              ),
            ),

          SizedBox(height: 20,),

          Row(
            children: [
              Icon(
                Icons.mail,
                size: 20.0,
                color: Colors.white,
              ),

              SizedBox(width: 15,),

              Text('abdulmuhsin@gmail.com',
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.normal,
                    color: Colors.white,
                    letterSpacing: 2.0
                ),
              ),
            ],
          ),


          SizedBox(height: 70,),

          Center(
            child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.grey[600],
                ),
                onPressed: increasing,
                child: const Text('Click Me',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      letterSpacing: 2.0
                  ),
                )
            ),
          )

        ],
      ),
    );
  }
}