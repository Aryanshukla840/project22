import 'package:get/get.dart';

class CalendarController extends GetxController {
  final focusedDate = DateTime(2023, 10, 27).obs;
  final selectedDate = DateTime(2023, 10, 27).obs;

  void selectDate(DateTime date) => selectedDate.value = date;
}
