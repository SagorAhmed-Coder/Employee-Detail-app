import 'package:employe_details_app_api/model/user_model.dart';
import 'package:flutter/material.dart';

class ScreenDetails extends StatelessWidget {
  final  Users user;
  const ScreenDetails({super.key,required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(
          child: Column(
            children: [
              //image
              Image.network(user.image.toString()),
              const SizedBox(height: 20,),
              Padding(
                padding: const EdgeInsets.all(25.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        myText(text: 'Name'),
                        myText(text: 'Adress'),
                        myText(text: 'City'),
                        myText(text: 'State'),
                        myText(text: 'Email'),
                        myText(text: 'Gender'),
                        myText(text: 'Age'),
                        myText(text: 'blod Group'),
                        myText(text: 'Contact'),
                        myText(text: 'Height '),
                      ],
                    ),
                    Column(
                      children: [
                        Row(
                          children: [
                            Text("${user.firstName}"),
                            Text("${user.lastName}"),
                          ],
                        ),
                        Text(":- ${user.address!.city},",style: TextStyle(
                          fontSize: 20,
                        ),),
                        const SizedBox(height: 15,),
                        Text(":- ${user.address!.city},",style: TextStyle(
                          fontSize: 15,
                        ),),
                        const SizedBox(height: 15,),
                        Text(":- ${user.address!.state},",style: TextStyle(
                          fontSize: 15,
                        ),),
                        const SizedBox(height: 15,),
                        Text(":- ${user.email},",style: TextStyle(
                          fontSize: 15,
                        ),),
                        const SizedBox(height: 20,),
                        Text(":- ${user.gender},",style: TextStyle(
                          fontSize: 15,
                        ),),
                        const SizedBox(height: 15,),
                        Text(":- ${user.age},",style: TextStyle(
                          fontSize: 15,
                        ),),
                        const SizedBox(height: 15,),

                        Text(":- ${user.bloodGroup},",style: TextStyle(
                          fontSize: 15,
                        ),),
                        const SizedBox(height: 15,),
                        Text(":- ${user.address!.country},",style: TextStyle(
                          fontSize: 15,
                        ),),
                        const SizedBox(height: 15,),
                        Text(":- ${user.height},",style: TextStyle(
                          fontSize: 15,
                        ),),



                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
    );
  }
}

class another_text extends StatelessWidget {
  final String text;
  const another_text({
    super.key,
     required this.text,
  });



  @override
  Widget build(BuildContext context) {
    return Text(text,style: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 15,
    ),);
  }
}


class myText extends StatelessWidget {
  final String text;
  const myText({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Text(text,style: TextStyle(
      color: Colors.black87,
      fontWeight: FontWeight.bold,
      fontSize: 22,
    ),);
  }
}
