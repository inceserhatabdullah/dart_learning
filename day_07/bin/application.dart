typedef NotificationCallback = void Function(String message);
void sendNotification(
  String message,
  NotificationCallback notificationCallback,
) {
  notificationCallback(message);
}

void main() {
  sendNotification('Hello Dart', (message) {
    print('Notification: $message');
  });
}
