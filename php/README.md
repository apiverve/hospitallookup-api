# Hospital Lookup API - PHP Package

Hospital Lookup is a US hospital directory API covering every Medicare-registered hospital. Search by name, CMS Certification Number, city, state or ZIP code and get the address, phone, hospital type, ownership, emergency services, county and time zone, while paid plans add radius search around a point, the CMS star rating, bed counts and certification dates.

## Installation

Install via Composer:

```bash
composer require apiverve/hospitallookup
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Hospitallookup\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'name' => 'Northwestern Memorial',
    'ccn' => '140281',
    'city' => 'Chicago',
    'state' => 'IL',
    'zip' => '60611',
    'latitude' => 41.8781,
    'longitude' => -87.6298,
    'radius' => 10,
    'unit' => 'miles',
    'type' => 'critical access',
    'emergency' => true,
    'limit' => 10
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Hospitallookup\Client;
use APIVerve\Hospitallookup\Exceptions\APIException;
use APIVerve\Hospitallookup\Exceptions\ValidationException;

try {
    $response = $client->execute(['name' => 'Northwestern Memorial', 'ccn' => '140281', 'city' => 'Chicago', 'state' => 'IL', 'zip' => '60611', 'latitude' => 41.8781, 'longitude' => -87.6298, 'radius' => 10, 'unit' => 'miles', 'type' => 'critical access', 'emergency' => true, 'limit' => 10]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/hospitallookup?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/hospitallookup?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/hospitallookup?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
