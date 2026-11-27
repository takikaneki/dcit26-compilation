
class RandomUser {
  final String fullName;
  final String gender;
  final String email;
  final String phone;
  final String cell;
  final String dateOfBirth;
  final String age;
  final String registrationDate;
  final String registrationAge;
  final String street;
  final String city;
  final String state;
  final String country;
  final String postcode;
  final String timezone;
  final String idName;
  final String idValue;
  final String nationality;
  final String picture;
  final String username;
  final String uuid;

  const RandomUser({
    required this.fullName,
    required this.gender,
    required this.email,
    required this.phone,
    required this.cell,
    required this.dateOfBirth,
    required this.age,
    required this.registrationDate,
    required this.registrationAge,
    required this.street,
    required this.city,
    required this.state,
    required this.country,
    required this.postcode,
    required this.timezone,
    required this.idName,
    required this.idValue,
    required this.nationality,
    required this.picture,
    required this.username,
    required this.uuid,
  });

  static Map<String, dynamic> _map(dynamic value) {
    if (value is Map<String, dynamic>) {
      return value;
    }
    return {};
  }

  static String _value(dynamic value) {
    if (value == null) return 'Not available';

    final result = value.toString().trim();
    return result.isEmpty ? 'Not available' : result;
  }

  static String _date(dynamic value) {
    final date = _value(value);
    if (date == 'Not available') return date;
    return date.split('T').first;
  }

  factory RandomUser.fromJson(Map<String, dynamic> json) {
    final name = _map(json['name']);
    final location = _map(json['location']);
    final street = _map(location['street']);
    final timezone = _map(location['timezone']);
    final dob = _map(json['dob']);
    final registered = _map(json['registered']);
    final id = _map(json['id']);
    final picture = _map(json['picture']);
    final login = _map(json['login']);

    return RandomUser(
      fullName:
          '${_value(name['title'])} ${_value(name['first'])} ${_value(name['last'])}',
      gender: _value(json['gender']),
      email: _value(json['email']),
      phone: _value(json['phone']),
      cell: _value(json['cell']),
      dateOfBirth: _date(dob['date']),
      age: _value(dob['age']),
      registrationDate: _date(registered['date']),
      registrationAge: _value(registered['age']),
      street:
          '${_value(street['number'])} ${_value(street['name'])}',
      city: _value(location['city']),
      state: _value(location['state']),
      country: _value(location['country']),
      postcode: _value(location['postcode']),
      timezone:
          '${_value(timezone['offset'])} - ${_value(timezone['description'])}',
      idName: _value(id['name']),
      idValue: _value(id['value']),
      nationality: _value(json['nat']),
      picture: _value(picture['large']),
      username: _value(login['username']),
      uuid: _value(login['uuid']),
    );
  }
}
