import 'package:flutter/material.dart';
import 'package:translator/translator.dart';

class LanguageTranslation extends StatefulWidget {
  const LanguageTranslation({super.key});

  @override
  State<LanguageTranslation> createState() => _LanguageTranslationState();
}

class _LanguageTranslationState extends State<LanguageTranslation> {

  var languages = [
    "English",
    "Swahili",
    "French",
    "Spanish",
    "Arabic",
    "German",
    "Portuguese",
    "Somali",
    "Zulu",
    "Yoruba",
    "Hausa",
    "Igbo",
  ];

  var originLanguage = "From";
  var destinationLanguage ="To";
  var output = "";
  TextEditingController languageController = TextEditingController();


  void translate(String src,String dest,String input) async{
    if(src=='--'||dest=='--'){
      setState(() {
        output = "Failed to translate";
      });
    }
    GoogleTranslator translator = new GoogleTranslator();
    var translation = await translator.translate(input,from: src,to: dest);
setState(() {
  output =translation.text.toString();
});


  }

  String getLanguageCode(String language) {
    switch (language) {
      case "English":
        return "en";
      case "Swahili":
        return "sw";
      case "French":
        return "fr";
      case "Spanish":
        return "es";
      case "Arabic":
        return "ar";
      case "German":
        return "de";
      case "Portuguese":
        return "pt";
      case "Somali":
        return "so";
      case "Zulu":
        return "zu";
      case "Yoruba":
        return "yo";
      case "Hausa":
        return "ha";
      case "Igbo":
        return "ig";
      default:
        return "--";
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Language Translator'),
        centerTitle: true,
        backgroundColor: Color(0xff10223d),
        elevation: 0,
      ),
      backgroundColor: Color(0xff10223d),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 50,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DropdownButton(
                    focusColor: Colors.white,
                      iconDisabledColor: Colors.white,
                      iconEnabledColor: Colors.white,
                      hint:Text(
                        originLanguage,
                        style: TextStyle(
                          color: Colors.white,
                          // fontSize: 20,
                          // fontWeight: FontWeight.bold,
                        ),
                      ) ,
                      dropdownColor: Colors.white,
                      icon: Icon(Icons.keyboard_arrow_down),
                      items: languages.map((dropdownItem){
                      return DropdownMenuItem(
                          value: dropdownItem,
                          child:Text(dropdownItem),
                      );

                  }).toList(),
                      onChanged: (String? value){
                      setState(() {
                        originLanguage=value!;
                      });
                      }
                  ),
                  SizedBox(width: 40,),
                  Icon(Icons.arrow_right_alt_sharp,color: Colors.white,size: 40,),
                  SizedBox(width: 40,),
                  DropdownButton(
                      focusColor: Colors.white,
                      iconDisabledColor: Colors.white,
                      iconEnabledColor: Colors.white,
                      hint:Text(
                        destinationLanguage,
                        style: TextStyle(
                          color: Colors.white,
                          // fontSize: 20,
                          // fontWeight: FontWeight.bold,
                        ),
                      ) ,
                      dropdownColor: Colors.white,
                      icon: Icon(Icons.keyboard_arrow_down),
                      items: languages.map((dropdownItem){
                        return DropdownMenuItem(
                          value: dropdownItem,
                          child:Text(dropdownItem),
                        );

                      }).toList(),
                      onChanged: (String? value){
                        setState(() {
                          destinationLanguage=value!;
                        });
                      }
                  ),
                ],
              ),
              SizedBox(height: 40,),
              Padding(
                  padding: EdgeInsets.all(8),
                child:TextFormField(
                  cursorColor: Colors.white,
                  autofocus: false,
                  style: TextStyle(
                    color: Colors.white,
                  ),
                  controller: languageController,
                  decoration: InputDecoration(
                    labelText: "Enter Text",
                    labelStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.white,
                        width: 1
                      ),
                      // borderRadius: BorderRadius.circular(10),

                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: Colors.white,
                          width: 1
                      ),


                    ),
                    errorStyle: TextStyle(color: Colors.red,fontSize: 15),


                  ),
                  validator: (value){
                    if(value!.isEmpty || value == null){
                      return "Please enter text to translate";
                    }
                    return null;
                  },

                ) ,
              ),
              Padding(
                  padding: EdgeInsets.all(8),
                child: ElevatedButton(
                    onPressed: (){
                      translate(getLanguageCode(originLanguage), getLanguageCode(destinationLanguage), languageController.text.toString());
                    },
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Color(0xff2b3c5a),
                      // backgroundColor: Color(0xff2b3c5a),
                      elevation: 10,

                    ),
                    child: Text("Translate")
                ),

              ),
              SizedBox(height: 29,),
              Text(
                "\n$output",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,

                )
              )


            ],
          ),
        ),
      ),
    );
  }
}
