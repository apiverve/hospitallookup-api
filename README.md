# [Hospital Lookup API](https://apiverve.com/marketplace/hospitallookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

Hospital Lookup is a US hospital directory API covering every Medicare-registered hospital. Search by name, CMS Certification Number, city, state or ZIP code and get the address, phone, hospital type, ownership, emergency services, county and time zone, while paid plans add radius search around a point, the CMS star rating, bed counts and certification dates.

The Hospital Lookup API provides a simple, reliable way to integrate hospital lookup functionality into your applications. Built for developers who need production-ready hospital lookup capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/hospitallookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/hospitallookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/hospitallookup)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.HospitalLookup)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-hospitallookup/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_hospitallookup)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/hospitallookup)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_hospitallookup)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callHospitalLookupAPI() {
    try {
        const params = new URLSearchParams({
            name: 'Northwestern Memorial',
            ccn: '140281',
            city: 'Chicago',
            state: 'IL',
            zip: '60611',
            unit: 'miles',
            type: 'critical access',
            emergency: true,
            limit: 10
        });

        const response = await fetch(`https://api.apiverve.com/v1/hospitallookup?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callHospitalLookupAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/hospitallookup?name=Northwestern%20Memorial&ccn=140281&city=Chicago&state=IL&zip=60611&unit=miles&type=critical%20access&emergency=true&limit=10" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/hospitallookup
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/hospitallookup) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.HospitalLookup
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.HospitalLookup) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-hospitallookup
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-hospitallookup/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_hospitallookup
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_hospitallookup) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/hospitallookup
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/hospitallookup) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_hospitallookup
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_hospitallookup) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:hospitallookup-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/hospitallookup-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [Hospital Lookup API](https://apiverve.com/marketplace/hospitallookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/hospitallookup](https://docs.apiverve.com/ref/hospitallookup)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The Hospital Lookup API is commonly used for:

- **Web Applications** - Add hospital lookup features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with hospital lookup capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the Hospital Lookup API:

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

---

## Support & Community

- 🏠 **API Home**: [Hospital Lookup API](https://apiverve.com/marketplace/hospitallookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
