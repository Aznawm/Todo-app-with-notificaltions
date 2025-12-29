class Task {
  int? id;
  String title;
  String note;
  String date;
  String startTime;
  String endTime;
  int remind;
  String repeat;
  int color;
  bool isCompleted;

  Task({
    this.id,
    required this.title,
    required this.note,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.remind,
    required this.repeat,
    required this.color,
    this.isCompleted = false,
  });

  Map<String, dynamic> toJson() => {
    if (id != null) 'id': id,
    'title': title,
    'note': note,
    'date': date,
    'startTime': startTime,
    'endTime': endTime,
    'remind': remind,
    'repeat': repeat,
    'color': color,
    'isCompleted': isCompleted ? 1 : 0,
  };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['id'],
    title: json['title'],
    note: json['note'],
    date: json['date'],
    startTime: json['startTime'],
    endTime: json['endTime'],
    remind: json['remind'],
    repeat: json['repeat'],
    color: json['color'],
    isCompleted: json['isCompleted'] == 1,
  );
}
