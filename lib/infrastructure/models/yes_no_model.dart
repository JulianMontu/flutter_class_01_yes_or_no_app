// class YesNoModel {
//   String answer;
//   String image;
//   bool forced;

//   YesNoModel({required this.answer, required this.image, required this.forced});

//   factory YesNoModel.fromJson(Map<String, dynamic> json) => YesNoModel(
//     answer: json['answer'],
//     image: json['image'],
//     forced: json['forced'],
//   );
// }

//
// import 'dart:convert';

// YesNoModel yesNoModelFromJson(String str) => YesNoModel.fromJson(json.decode(str));

// String yesNoModelToJson(YesNoModel data) => json.encode(data.toJson());

import 'package:yes_no_app/domain/entities/message.dart';

class YesNoModel {
    String answer;
    bool forced;
    String image;

    YesNoModel({
        required this.answer,
        required this.forced,
        required this.image,
    });

    factory YesNoModel.fromJson(Map<String, dynamic> json) => YesNoModel(
        answer: json["answer"],
        forced: json["forced"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "answer": answer,
        "forced": forced,
        "image": image,
    };

    Message toMessageEntity() => Message(
      text: answer == 'yes' ? 'Si' : 'No',
      fromWho: FromWho.her,
      url: image,
    );
}