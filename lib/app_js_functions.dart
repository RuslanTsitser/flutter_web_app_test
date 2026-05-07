import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

/// Показать диалог в браузере
void showBrowserAlert(String message) {
  web.window.alert(message);
}

void openNewWindow(String url) {
  web.window.open(url);
}

@JS('window.alert')
external void alert(JSString message);

@JS('window.confirm')
external JSBoolean confirm(JSString message);

bool showConfirm(String message) {
  final JSString jsMessage = message.toJS;
  final JSBoolean jsResult = confirm(jsMessage);
  final bool result = jsResult.toDart;
  return result;
}

/// Показать confirm в браузере
bool showBrowserConfirm(String message) {
  return web.window.confirm(message);
}

/// Открыть новое окно браузера
void openBrowserWindow(String url) {
  web.window.open(url);
}

/// Печать сообщения в консоль браузера
void consoleLog(String message) {
  web.document.callMethod('console.log'.toJS, message.toJS);
}

void _onChange(web.Event e) {
  consoleLog('onChange: $e');
}

void setCallback() {
  web.window.onfocus = _onChange.toJS;
}

void addTextOnPage(String text) {
  final div = web.HTMLVideoElement()
    ..src = 'http://miro.medium.com/v2/resize:fit:2000/format:webp/1*EP3FBW5lC3Dj0gZciTSYDA.png'
    ..text = text
    ..style.width = '50%'
    ..style.height = '50%'
    ..style.border = '1px solid black'
    ..style.padding = '10px'
    ..style.margin = '10px'
    ..style.backgroundColor = 'lightblue'
    ..style.color = 'black';
  // web.document.body!.append(div);
  web.document.body?.insertAdjacentElement(
    'afterEnd',
    div,
  );
}

void addVideoElement() {
  final video = web.HTMLVideoElement()
    ..src = 'https://www.w3schools.com/html/mov_bbb.mp4'
    ..style.width = '50%'
    ..style.height = '50%'
    ..controls = true
    ..autoplay = true;
  web.document.body!.append(video);
}

extension type JSPerson._(JSObject _) implements JSObject {
  external JSPerson({
    JSString? name,
    JSNumber? age,
  });

  external JSString? get name;
  external JSNumber? get age;
}

@JS()
external JSPerson getPerson();

void printPerson() {
  final JSPerson person = getPerson();
  final String? name = person.name?.toDart;
  final int? age = person.age?.toDartInt;
  print('Name: $name, Age: $age');
}
