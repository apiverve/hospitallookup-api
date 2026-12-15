/**
 * Basic Example - Hospital Lookup API
 *
 * This example demonstrates how to use the Hospital Lookup API.
 * Make sure to set your API key in the .env file or replace '[YOUR_API_KEY]' below.
 */

require('dotenv').config();
const hospitallookupAPI = require('../index.js');

// Initialize the API client
const api = new hospitallookupAPI({
    api_key: process.env.API_KEY || '[YOUR_API_KEY]'
});

// Example query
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

// Make the API request using callback
console.log('Making request to Hospital Lookup API...\n');

api.execute(query, function (error, data) {
    if (error) {
        console.error('Error occurred:');
        if (error.error) {
            console.error('Message:', error.error);
            console.error('Status:', error.status);
        } else {
            console.error(JSON.stringify(error, null, 2));
        }
        return;
    }

    console.log('Response:');
    console.log(JSON.stringify(data, null, 2));
});
