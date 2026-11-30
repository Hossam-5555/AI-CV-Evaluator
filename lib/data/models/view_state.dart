enum ViewStatus { loading, success, empty, error }

class ViewState<T> {
  const ViewState({
    required this.status,
    this.data,
    this.message,
  });

  const ViewState.loading() : this(status: ViewStatus.loading);
  const ViewState.success(T data) : this(status: ViewStatus.success, data: data);
  const ViewState.empty([String? message])
      : this(status: ViewStatus.empty, message: message);
  const ViewState.error(String message)
      : this(status: ViewStatus.error, message: message);

  final ViewStatus status;
  final T? data;
  final String? message;

  bool get isLoading => status == ViewStatus.loading;
  bool get isSuccess => status == ViewStatus.success;
  bool get isEmpty => status == ViewStatus.empty;
  bool get isError => status == ViewStatus.error;
}
