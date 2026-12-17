class ClaimsRequestResponse {
  String? message;
  String? id;

  /// Building guidance text (in the app language) shown after submitting.
  /// Null when the company did not set one for this building.
  String? guidanceMessage;

  /// "success" / "status" flag when the server sends one (a rejected
  /// claim can come back as HTTP 200 with success: false).
  dynamic success;

  ClaimsRequestResponse({this.message, this.id, this.guidanceMessage});

  ClaimsRequestResponse.fromJson(Map<String, dynamic> json) {
    message = json['message']?.toString();
    success = json['success'] ?? json['status'];
    id = json['id']?.toString();
    final g = json['maintenance_guidance_message'];
    guidanceMessage = (g is String && g.trim().isNotEmpty) ? g.trim() : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['id'] = this.id;
    return data;
  }
}
