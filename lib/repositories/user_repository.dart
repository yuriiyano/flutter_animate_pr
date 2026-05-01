import 'package:injectable/injectable.dart';

import 'package:stx_animations/models/index.dart';
import 'package:stx_animations/services/http/index.dart';

@Injectable(scope: 'auth')
class UserRepository {
  final HttpClient httpClient;

  UserRepository(this.httpClient);

  Future<UserProfile> getUserProfile() async {
    return UserProfile.fromJson({'userName': 'test'});
  }
}
