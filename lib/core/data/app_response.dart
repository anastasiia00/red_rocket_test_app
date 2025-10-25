class AppResponse<T> {
  final T? data;
  final bool success;
  final String? error;
  AppResponse({this.data, required this.success, this.error});
}
