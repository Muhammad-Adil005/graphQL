import 'package:graphql_flutter/graphql_flutter.dart';

import '../core/graphql_client.dart';
import '../models/user_model.dart';

class UserService {
  Future<List<UserModel>> fetchUsers() async {
    final client = GraphQLConfig.clientToQuery().value;

    const String query = r'''
    query {
      users(options:{paginate:{page:1 limit:10}}) {
        data {
          id
          name
          email
        }
      }
    }
    ''';

    final result = await client.query(QueryOptions(document: gql(query)));

    if (result.hasException) {
      throw Exception(result.exception.toString());
    }

    List users = result.data?["users"]["data"];
    print('users : $users');

    return users.map((e) => UserModel.fromJson(e)).toList();
  }
}
