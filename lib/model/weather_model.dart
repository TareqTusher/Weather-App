// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class WeatherModel {
final Location? location;
final Current? current;
  WeatherModel({
    this.location,
    this.current,
  });

  WeatherModel copyWith({
    Location? location,
    Current? current,
  }) {
    return WeatherModel(
      location: location ?? this.location,
      current: current ?? this.current,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location?.toMap(),
      'current': current?.toMap(),
    };
  }

  factory WeatherModel.fromMap(Map<String, dynamic> map) {
    return WeatherModel(
      location: map['location'] != null ? Location.fromMap(map['location'] as Map<String,dynamic>) : null,
      current: map['current'] != null ? Current.fromMap(map['current'] as Map<String,dynamic>) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory WeatherModel.fromJson(String source) => WeatherModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'WeatherModel(location: $location, current: $current)';

  @override
  bool operator ==(covariant WeatherModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.location == location &&
      other.current == current;
  }

  @override
  int get hashCode => location.hashCode ^ current.hashCode;
}
class Location {


   final String? name;
       final String? region;
        final String? country;
        final double? lat;
        final double? lon;
       final String? tz_id;
        final int? localtime_epoch;
        final String? localtime;
  Location({
    this.name,
    this.region,
    this.country,
    this.lat,
    this.lon,
    this.tz_id,
    this.localtime_epoch,
    this.localtime,
  });

  Location copyWith({
    String? name,
    String? region,
    String? country,
    double? lat,
    double? lon,
    String? tz_id,
    int? localtime_epoch,
    String? localtime,
  }) {
    return Location(
      name: name ?? this.name,
      region: region ?? this.region,
      country: country ?? this.country,
      lat: lat ?? this.lat,
      lon: lon ?? this.lon,
      tz_id: tz_id ?? this.tz_id,
      localtime_epoch: localtime_epoch ?? this.localtime_epoch,
      localtime: localtime ?? this.localtime,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'region': region,
      'country': country,
      'lat': lat,
      'lon': lon,
      'tz_id': tz_id,
      'localtime_epoch': localtime_epoch,
      'localtime': localtime,
    };
  }

  factory Location.fromMap(Map<String, dynamic> map) {
    return Location(
      name: map['name'] != null ? map['name'] as String : null,
      region: map['region'] != null ? map['region'] as String : null,
      country: map['country'] != null ? map['country'] as String : null,
      lat: map['lat'] != null ? map['lat'] as double : null,
      lon: map['lon'] != null ? map['lon'] as double : null,
      tz_id: map['tz_id'] != null ? map['tz_id'] as String : null,
      localtime_epoch: map['localtime_epoch'] != null ? map['localtime_epoch'] as int : null,
      localtime: map['localtime'] != null ? map['localtime'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Location.fromJson(String source) => Location.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Location(name: $name, region: $region, country: $country, lat: $lat, lon: $lon, tz_id: $tz_id, localtime_epoch: $localtime_epoch, localtime: $localtime)';
  }

  @override
  bool operator ==(covariant Location other) {
    if (identical(this, other)) return true;
  
    return 
      other.name == name &&
      other.region == region &&
      other.country == country &&
      other.lat == lat &&
      other.lon == lon &&
      other.tz_id == tz_id &&
      other.localtime_epoch == localtime_epoch &&
      other.localtime == localtime;
  }

  @override
  int get hashCode {
    return name.hashCode ^
      region.hashCode ^
      country.hashCode ^
      lat.hashCode ^
      lon.hashCode ^
      tz_id.hashCode ^
      localtime_epoch.hashCode ^
      localtime.hashCode;
  }
}

class Current {
final int? last_updated_epoch;

        final String? last_updated;
       final double? temp_c;
        final double? temp_f;
        final int? is_day;
       final Condition? condition;
  Current({
    this.last_updated_epoch,
    this.last_updated,
    this.temp_c,
    this.temp_f,
    this.is_day,
    this.condition,
  });
        // "wind_mph": 6.9,
        // "wind_kph": 11.2,
        // "wind_degree": 306,
        // "wind_dir": "NW",
        // "pressure_mb": 1016.0,
        // "pressure_in": 30.01,
        // "precip_mm": 0.0,
        // "precip_in": 0.0,
        // "humidity": 45,
        // "cloud": 0,
        // "feelslike_c": 16.9,
        // "feelslike_f": 62.4,
        // "windchill_c": 16.9,
        // "windchill_f": 62.4,
        // "heatindex_c": 16.9,
        // "heatindex_f": 62.4,
        // "dewpoint_c": 4.9,
        // "dewpoint_f": 40.8,
        // "vis_km": 10.0,
        // "vis_miles": 6.0,
        // "uv": 0.0,
        // "gust_mph": 14.6,
        // "gust_kph": 23.4,
        // "short_rad": 0,
        // "diff_rad": 0,
        // "dni": 0,
        // "gti": 0
    


  Current copyWith({
    int? last_updated_epoch,
    String? last_updated,
    double? temp_c,
    double? temp_f,
    int? is_day,
    Condition? condition,
  }) {
    return Current(
      last_updated_epoch: last_updated_epoch ?? this.last_updated_epoch,
      last_updated: last_updated ?? this.last_updated,
      temp_c: temp_c ?? this.temp_c,
      temp_f: temp_f ?? this.temp_f,
      is_day: is_day ?? this.is_day,
      condition: condition ?? this.condition,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'last_updated_epoch': last_updated_epoch,
      'last_updated': last_updated,
      'temp_c': temp_c,
      'temp_f': temp_f,
      'is_day': is_day,
      'condition': condition?.toMap(),
    };
  }

  factory Current.fromMap(Map<String, dynamic> map) {
    return Current(
      last_updated_epoch: map['last_updated_epoch'] != null ? map['last_updated_epoch'] as int : null,
      last_updated: map['last_updated'] != null ? map['last_updated'] as String : null,
      temp_c: map['temp_c'] != null ? map['temp_c'] as double : null,
      temp_f: map['temp_f'] != null ? map['temp_f'] as double : null,
      is_day: map['is_day'] != null ? map['is_day'] as int : null,
      condition: map['condition'] != null ? Condition.fromMap(map['condition'] as Map<String,dynamic>) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Current.fromJson(String source) => Current.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Current(last_updated_epoch: $last_updated_epoch, last_updated: $last_updated, temp_c: $temp_c, temp_f: $temp_f, is_day: $is_day, condition: $condition)';
  }

  @override
  bool operator ==(covariant Current other) {
    if (identical(this, other)) return true;
  
    return 
      other.last_updated_epoch == last_updated_epoch &&
      other.last_updated == last_updated &&
      other.temp_c == temp_c &&
      other.temp_f == temp_f &&
      other.is_day == is_day &&
      other.condition == condition;
  }

  @override
  int get hashCode {
    return last_updated_epoch.hashCode ^
      last_updated.hashCode ^
      temp_c.hashCode ^
      temp_f.hashCode ^
      is_day.hashCode ^
      condition.hashCode;
  }
}

class Condition {

final String? text;
final String? icon;
final int? code;
  Condition({
    this.text,
    this.icon,
    this.code,
  });



  Condition copyWith({
    String? text,
    String? icon,
    int? code,
  }) {
    return Condition(
      text: text ?? this.text,
      icon: icon ?? this.icon,
      code: code ?? this.code,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'text': text,
      'icon': icon,
      'code': code,
    };
  }

  factory Condition.fromMap(Map<String, dynamic> map) {
    return Condition(
      text: map['text'] != null ? map['text'] as String : null,
      icon: map['icon'] != null ? map['icon'] as String : null,
      code: map['code'] != null ? map['code'] as int : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Condition.fromJson(String source) => Condition.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Condition(text: $text, icon: $icon, code: $code)';

  @override
  bool operator ==(covariant Condition other) {
    if (identical(this, other)) return true;
  
    return 
      other.text == text &&
      other.icon == icon &&
      other.code == code;
  }

  @override
  int get hashCode => text.hashCode ^ icon.hashCode ^ code.hashCode;
}
