

class NetworkResponse{
final bool isSuccess;
final int statusCode;
final Map<String,dynamic> jsonResponse;

NetworkResponse( {required this.isSuccess, required this.statusCode, required this.jsonResponse});


}