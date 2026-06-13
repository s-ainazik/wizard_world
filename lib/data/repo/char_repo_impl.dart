import '../../domain/entity/char.dart';
import '../../domain/repo/char_repo.dart';
import '../src/char_api.dart';

class CharRepoImpl implements CharRepo {
  final CharApi api;

  CharRepoImpl({required this.api});

  @override
  Future<List<Char>> getChars() {
    return api.getChars();
  }
}
