import '../entity/char.dart';

abstract class CharRepo {
  Future<List<Char>> getChars();
}
