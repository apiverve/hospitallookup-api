# Hospital Lookup API

Hospital Lookup is a US hospital directory API covering every Medicare-registered hospital. Search by name, CMS Certification Number, city, state or ZIP code and get the address, phone, hospital type, ownership, emergency services, county and time zone, while paid plans add radius search around a point, the CMS star rating, bed counts and certification dates.

[![npm version](https://img.shields.io/npm/v/@apiverve/hospitallookup.svg)](https://www.npmjs.com/package/@apiverve/hospitallookup)

This is a JavaScript wrapper for the [Hospital Lookup API](https://apiverve.com/marketplace/hospitallookup?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/hospitallookup
```

Using yarn:
```shell
yarn add @apiverve/hospitallookup
```

---

## Configuration

Before using the Hospital Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Hospital Lookup API documentation is found here: [https://docs.apiverve.com/ref/hospitallookup](https://docs.apiverve.com/ref/hospitallookup?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const hospitallookupAPI = require('@apiverve/hospitallookup');
const api = new hospitallookupAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  name: "Northwestern Memorial",
  ccn: "140281",
  city: "Chicago",
  state: "IL",
  zip: "60611",
  latitude: 41.8781,
  longitude: -87.6298,
  radius: 10,
  unit: "miles",
  type: "critical access",
  emergency: true,
  limit: 10
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  name: "Northwestern Memorial",
  ccn: "140281",
  city: "Chicago",
  state: "IL",
  zip: "60611",
  latitude: 41.8781,
  longitude: -87.6298,
  radius: 10,
  unit: "miles",
  type: "critical access",
  emergency: true,
  limit: 10
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  name: "Northwestern Memorial",
  ccn: "140281",
  city: "Chicago",
  state: "IL",
  zip: "60611",
  latitude: 41.8781,
  longitude: -87.6298,
  radius: 10,
  unit: "miles",
  type: "critical access",
  emergency: true,
  limit: 10
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
