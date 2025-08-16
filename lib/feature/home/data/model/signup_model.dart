class SignupModel {
  String? message;
  User? user;

  SignupModel({this.message, this.user});

  SignupModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  String? userName;
  String? email;
  String? password;
  String? phone;
  String? address;
  String? role;
  String? status;
  bool? isConfirmed;
  String? sId;
  String? createdAt;
  String? updatedAt;
  int? iV;
  String? id;

  User(
      {this.userName,
        this.email,
        this.password,
        this.phone,
        this.address,
        this.role,
        this.status,
        this.isConfirmed,
        this.sId,
        this.createdAt,
        this.updatedAt,
        this.iV,
        this.id});

  User.fromJson(Map<String, dynamic> json) {
    userName = json['userName'];
    email = json['email'];
    password = json['password'];
    phone = json['phone'];
    address = json['address'];
    role = json['role'];
    status = json['status'];
    isConfirmed = json['isConfirmed'];
    sId = json['_id'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userName'] = this.userName;
    data['email'] = this.email;
    data['password'] = this.password;
    data['phone'] = this.phone;
    data['address'] = this.address;
    data['role'] = this.role;
    data['status'] = this.status;
    data['isConfirmed'] = this.isConfirmed;
    data['_id'] = this.sId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    data['id'] = this.id;
    return data;
  }
}