class login_model {
  String? message;
  User? user;
  String? token;

  login_model({this.message, this.user, this.token});

  login_model.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    data['token'] = this.token;
    return data;
  }
}

class User {
  String? sId;
  String? userName;
  String? email;
  String? password;
  String? phone;
  String? address;
  String? role;
  String? status;
  bool? isConfirmed;
  String? createdAt;
  String? updatedAt;
  int? iV;
  int? oTP;
  String? id;

  User(
      {this.sId,
        this.userName,
        this.email,
        this.password,
        this.phone,
        this.address,
        this.role,
        this.status,
        this.isConfirmed,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.oTP,
        this.id});

  User.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    userName = json['userName'];
    email = json['email'];
    password = json['password'];
    phone = json['phone'];
    address = json['address'];
    role = json['role'];
    status = json['status'];
    isConfirmed = json['isConfirmed'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    oTP = json['OTP'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['userName'] = this.userName;
    data['email'] = this.email;
    data['password'] = this.password;
    data['phone'] = this.phone;
    data['address'] = this.address;
    data['role'] = this.role;
    data['status'] = this.status;
    data['isConfirmed'] = this.isConfirmed;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['OTP'] = this.oTP;
    data['id'] = this.id;
    return data;
  }
}