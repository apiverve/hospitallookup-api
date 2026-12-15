/**
 * Hospital Lookup API - Basic Usage Example
 *
 * This example demonstrates the basic usage of the Hospital Lookup API.
 * API Documentation: https://docs.apiverve.com/ref/hospitallookup
 */

const API_KEY = process.env.APIVERVE_API_KEY || 'YOUR_API_KEY_HERE';
const API_URL = 'https://api.apiverve.com/v1/hospitallookup';

/**
 * Make a GET request to the Hospital Lookup API
 */
async function callHospitalLookupAPI() {
  try {
    // Query parameters
    const params &#x3D; new URLSearchParams({
            name: &#x27;Northwestern Memorial&#x27;,
            ccn: &#x27;140281&#x27;,
            city: &#x27;Chicago&#x27;,
            state: &#x27;IL&#x27;,
            zip: &#x27;60611&#x27;,
            unit: &#x27;miles&#x27;,
            type: &#x27;critical access&#x27;,
            emergency: true,
            limit: 10
        });

    const response = await fetch(`${API_URL}?${params}`, {
      method: 'GET',
      headers: {
        'x-api-key': API_KEY
      }
    });

    // Check if response is successful
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }

    const data = await response.json();

    // Check API response status
    if (data.status === 'ok') {
      console.log('✓ Success!');
      console.log('Response data:', data.data);
      return data.data;
    } else {
      console.error('✗ API Error:', data.error || 'Unknown error');
      return null;
    }

  } catch (error) {
    console.error('✗ Request failed:', error.message);
    return null;
  }
}

// Run the example
callHospitalLookupAPI()
  .then(result => {
    if (result) {
      console.log('\n📊 Final Result:');
      console.log(JSON.stringify(result, null, 2));
    }
  });
