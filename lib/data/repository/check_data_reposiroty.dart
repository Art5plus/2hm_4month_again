class CheckDataRepository {
  String checkData(dynamic value) {
    if (value is int) {
      return "Это число";
    } else {
      return "Что то другое";
    }
  }
}