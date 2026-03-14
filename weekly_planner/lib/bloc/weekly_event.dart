abstract class WeeklyEvent {}

class AddTrainer extends WeeklyEvent {
  final String name;
  AddTrainer(this.name);
}

class AddActivity extends WeeklyEvent {
  final String title;
  AddActivity(this.title);
}

class AddStudent extends WeeklyEvent {
  final String name;
  AddStudent(this.name);
}

// NEW DELETE EVENTS
class DeleteTrainer extends WeeklyEvent {
  final int index;
  DeleteTrainer(this.index);
}

class DeleteActivity extends WeeklyEvent {
  final int index;
  DeleteActivity(this.index);
}

class DeleteStudent extends WeeklyEvent {
  final int index;
  DeleteStudent(this.index);
}
