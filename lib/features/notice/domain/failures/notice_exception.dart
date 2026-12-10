enum NoticeFailure {
  /// No connection or the request timed out.
  network,

  /// The server answered with an error, or with a body we can't read.
  server,

  /// The read state couldn't be saved on the device.
  storage,

  unknown,
}

/// The only error type the domain and presentation layers see, so no Dio or
/// storage error ever reaches the UI.
class NoticeException implements Exception {
  const NoticeException(this.failure);

  final NoticeFailure failure;

  @override
  String toString() => 'NoticeException(${failure.name})';
}
