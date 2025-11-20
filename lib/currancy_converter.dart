import 'package:flutter/material.dart';

class CurrancyConverterPages extends StatefulWidget {
  const CurrancyConverterPages({super.key});

  @override
  State<CurrancyConverterPages> createState() => _CurrancyConverterPagesState();
}

class _CurrancyConverterPagesState extends State<CurrancyConverterPages> {
   double result = 0;
   final TextEditingController textEdit = TextEditingController();

  @override
  void initState() {
    
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
   
    final border =  OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.black,
                          width: 1.5,
                          style: BorderStyle.solid,
                          strokeAlign: BorderSide.strokeAlignInside
                        ),
                        borderRadius: BorderRadius.circular(20)
                      );
    return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.blueGrey,
            title: Text(" Currancy Converter ",
            style: TextStyle(
            color: Colors.white
            ),
            ),
            centerTitle: true,
            
          ),
          backgroundColor: Colors.blueGrey,
          body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
              'INR ${result.toString()}',
              style: TextStyle(
              fontSize: 45,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 255, 255, 255)
              ),
              ),
              Container(
                padding: const EdgeInsets.all(15),
                margin: const EdgeInsets.all(10),
                
                child: TextField(
                  controller: textEdit,
                  style: TextStyle(
                    color: Colors.black,
                  ),
                    decoration: InputDecoration(
                      hintText:'Enter amount want to convert in INR.',
                       hintStyle:TextStyle(
                        color: Colors.black
                        ) ,
                        prefix: Icon(Icons.monetization_on),
                        prefixIconColor: Colors.black,
                        filled: true,
                        fillColor: Colors.white,
                        focusedBorder: border,
                        enabledBorder:border
                      ),
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true
                      ),
                    ),
              ),
              TextButton(
                onPressed: () {
                
                setState(() {
                  result = double.parse(textEdit.text)*86;
                });
                }, 
                style: ButtonStyle(
                  shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                  backgroundColor: WidgetStatePropertyAll(Colors.black),
                  foregroundColor: WidgetStatePropertyAll(Colors.white),
                  fixedSize: WidgetStatePropertyAll(Size(300, 60))
                ),
                child: Text("Convert"),
                  ),
                ],
              ),
           ),
        );
     }
  }




 