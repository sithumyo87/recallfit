

class Workout{
  String? id;
  String? name;
  String? desciption;
  String? training_id;
  String? video;
  String? disable;
  String? image;

  Workout(
      {this.id,
      this.name,
      this.desciption,
      this.training_id,
      this.video,
      this.disable,
      this.image,
      });

  factory Workout.fromJson(Map<String, dynamic> data) {
    return Workout(
      id: data['id'].toString(),
      training_id: data['training_id'].toString(),
      name: data['name'],
      desciption: data['desciption'],
      disable: data['disable'].toString(),
      video: data['video'],
      image: data['image'],
    );
  }
}
