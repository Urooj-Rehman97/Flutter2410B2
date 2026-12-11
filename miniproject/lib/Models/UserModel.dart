class UserModel {
  final String UId;
  final String UserName;
  final String UserEmail;
  final String UserPassword;
  final String Location;
  final bool isAdmin;

  UserModel({
    required this.UId,
    required this.UserName,
    required this.UserEmail,
    required this.UserPassword,
    required this.Location,
    required this.isAdmin,
  });
  Map<String, dynamic> toMap() {
    return {
      "UId": UId,
      "UserName": UserName,
      "UserEmail": UserEmail,
      "UserPassword": UserPassword,
      "Location": Location,
      "isAdmin": false,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> json) {
    return UserModel(
      UId: json["UId"],
      UserName: json["UserName"],
      UserEmail: json["UserEmail"],
      UserPassword: json["UserPassword"],
      Location: json["Location"],
      isAdmin: json["isAdmin"],
    );
  }
}
