# Hospital Lookup API - Dart/Flutter Client

Hospital Lookup is a US hospital directory API covering every Medicare-registered hospital. Search by name, CMS Certification Number, city, state or ZIP code and get the address, phone, hospital type, ownership, emergency services, county and time zone, while paid plans add radius search around a point, the CMS star rating, bed counts and certification dates.

[![pub package](https://img.shields.io/pub/v/apiverve_hospitallookup.svg)](https://pub.dev/packages/apiverve_hospitallookup)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Hospital Lookup API](https://apiverve.com/marketplace/hospitallookup?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_hospitallookup: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_hospitallookup/apiverve_hospitallookup.dart';

void main() async {
  final client = HospitallookupClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'name': 'Northwestern Memorial',
      'ccn': '140281',
      'city': 'Chicago',
      'state': 'IL',
      'zip': '60611',
      'latitude': 41.8781,
      'longitude': -87.6298,
      'radius': 10,
      'unit': 'miles',
      'type': 'critical access',
      'emergency': true,
      'limit': 10
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "count": 2,
    "totalMatches": 30,
    "hospitals": [
      {
        "ccn": "140182",
        "name": "ADVOCATE ILLINOIS MASONIC MEDICAL CENTER",
        "careType": "Acute Care Hospitals",
        "address": "836 WEST WELLINGTON AVENUE",
        "city": "CHICAGO",
        "state": "IL",
        "zip": "60657",
        "county": "COOK",
        "phone": "(773) 975-1600",
        "ownership": "Voluntary non-profit - Private",
        "emergencyServices": true,
        "birthingFriendly": true,
        "overallRating": 3,
        "fips": "17031",
        "beds": 997,
        "certifiedBeds": 997,
        "medicareParticipationDate": "1966-07-01",
        "certificationDate": "2018-11-09",
        "urbanRural": "urban",
        "medicareActive": true,
        "listedOnCareCompare": true,
        "areaCode": "773",
        "latitude": 41.940832,
        "longitude": -87.65852,
        "coordinatesSource": "zip_centroid",
        "timezone": "America/Chicago"
      },
      {
        "ccn": "140048",
        "name": "ADVOCATE TRINITY HOSPITAL",
        "careType": "Acute Care Hospitals",
        "address": "2320 E 93RD ST",
        "city": "CHICAGO",
        "state": "IL",
        "zip": "60617",
        "county": "COOK",
        "phone": "(773) 967-5002",
        "ownership": "Voluntary non-profit - Church",
        "emergencyServices": true,
        "birthingFriendly": true,
        "overallRating": 2,
        "fips": "17031",
        "beds": 263,
        "certifiedBeds": 263,
        "medicareParticipationDate": "1966-07-01",
        "certificationDate": "2022-09-29",
        "urbanRural": "urban",
        "medicareActive": true,
        "listedOnCareCompare": true,
        "areaCode": "773",
        "latitude": 41.719973,
        "longitude": -87.5557,
        "coordinatesSource": "zip_centroid",
        "timezone": "America/Chicago"
      }
    ]
  }
}
```

## API Reference

- **API Home:** [Hospital Lookup API](https://apiverve.com/marketplace/hospitallookup?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/hospitallookup](https://docs.apiverve.com/ref/hospitallookup?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
