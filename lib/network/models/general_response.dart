class GeneralResponse {
  dynamic data;
  dynamic status;
  /// Some endpoints report the result as "success": true/false.
  dynamic success;
  String? message;

  GeneralResponse({this.data, this.status, this.message});

  GeneralResponse.fromJson(dynamic json) {
    data = json["data"];
    status = json["status"];
    success = json["success"];
    message = json["message"];
  }

  Map<String, dynamic> toJson() {
    var map = <String, dynamic>{};
    map["data"] = data;
    map["status"] = status;
    map["message"] = message;
    return map;
  }
}
