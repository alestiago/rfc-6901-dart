import 'package:rfc_6901/src/_internal/object_member.dart';

/// A reference to a value in a List or Map
class ArrayIndex extends ObjectMember {
  ArrayIndex(this.index) : super(index.toString());

  /// Returns an instance of ArrayIndex if it can be parsed from the [unescapedExpression].
  static ArrayIndex? tryParse(String unescapedExpression) =>
      regex.hasMatch(unescapedExpression)
          ? ArrayIndex(int.parse(unescapedExpression))
          : null;

  /// Array index regex. An array index MUST be either "0" or an unsigned
  /// base-10 integer starting with a non-zero digit.
  static final regex = RegExp(r'^(0|([1-9][0-9]*))$');

  /// int value of the index.
  final int index;

  @override
  Object? read(Object? document) =>
      (document is List && _applicableTo(document))
          ? document[index]
          : super.read(document);

  @override
  Object? write(Object? document, Object? newValue) {
    if (document is List && _applicableTo(document)) {
      return [...document]..[index] = newValue;
    }
    return super.write(document, newValue);
  }

  @override
  Object? add(Object? document, Object? newValue) {
    if (document is List && index >= 0 && index <= document.length) {
      return [...document]..insert(index, newValue);
    }
    return super.add(document, newValue);
  }

  @override
  Object? addAt(Object? document, Object? newValue) {
    if (document is List && index >= 0 && index <= document.length) {
      document.insert(index, newValue);
      return document;
    }
    return super.addAt(document, newValue);
  }

  @override
  Object? remove(Object? document) {
    if (document is List && _applicableTo(document)) {
      return [...document]..removeAt(index);
    }
    return super.remove(document);
  }

  @override
  Object? removeAt(Object? document) {
    if (document is List && _applicableTo(document)) {
      document.removeAt(index);
      return document;
    }
    return super.removeAt(document);
  }

  @override
  Object? writeAt(Object? document, Object? newValue) {
    if (document is List && _applicableTo(document)) {
      document[index] = newValue;
      return document;
    }
    return super.writeAt(document, newValue);
  }

  bool _applicableTo(List document) => index >= 0 && index < document.length;
}
