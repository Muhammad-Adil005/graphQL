import 'package:flutter/cupertino.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLConfig {
  static HttpLink httpLink = HttpLink('https://graphqlzero.almansi.me/api');

  static ValueNotifier<GraphQLClient> clientToQuery() {
    return ValueNotifier(GraphQLClient(link: httpLink, cache: GraphQLCache()));
  }
}
