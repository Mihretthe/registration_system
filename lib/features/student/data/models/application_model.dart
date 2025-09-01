class ApplicationModel {
  final String collegeId;
  final String description;
  final String title;

  ApplicationModel({required this.collegeId, required this.description, required this.title});


  factory ApplicationModel.fromJson(Map<String, dynamic> json){
    return ApplicationModel(collegeId: json['collegeId'], description: json['description'], title: json['title']);
  }

  Map<String, dynamic> toJson(){
    return {
      'collegeId': collegeId,
      'description': description,
      'title': title
    };
  }

}