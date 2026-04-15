
import 'package:ftoast/ftoast.dart';

emptyFieldsWarning(context) {
  return FToast.toast(context,
  msg: 'oops',
  subMsg: 'Please fill all fields',
  duration: 2100,

  );
}

noThingChangedWarning(context) {
  return FToast.toast(context,
  msg: 'oops',
  subMsg: 'No changes made to the task!',
  duration: 2100,
  );
}

noTasksToDeleteWarning(context) {
  return FToast.toast(context,
  msg: 'oops',
  subMsg: 'No tasks to delete',
  duration: 2100,
  );
}

taskGotDeletedWarning(context) {
  return FToast.toast(context,
  msg: 'Task has been deleted',
  duration: 2100,
  );
}

allTasksDeletedWarning(context) {
  return FToast.toast(context,
  msg: 'All tasks have been deleted',
  duration: 2100,
  );
}