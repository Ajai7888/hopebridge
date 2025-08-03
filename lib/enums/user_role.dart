enum UserRole {
  citizen,
  admin;

  String get label {
    switch (this) {
      case UserRole.citizen:
        return 'Citizen';
      case UserRole.admin:
        return 'NGO Admin';
    }
  }
}
