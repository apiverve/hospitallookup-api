"""
Hospital Lookup API - Basic Usage Example

This example demonstrates the basic usage of the Hospital Lookup API.
API Documentation: https://docs.apiverve.com/ref/hospitallookup
"""

import os
import requests
import json

API_KEY = os.getenv('APIVERVE_API_KEY', 'YOUR_API_KEY_HERE')
API_URL = 'https://api.apiverve.com/v1/hospitallookup'

def call_hospitallookup_api():
    """
    Make a GET request to the Hospital Lookup API
    """
    try:
        # Query parameters
        params &#x3D; {&#x27;name&#x27;: &#x27;Northwestern Memorial&#x27;, &#x27;ccn&#x27;: &#x27;140281&#x27;, &#x27;city&#x27;: &#x27;Chicago&#x27;, &#x27;state&#x27;: &#x27;IL&#x27;, &#x27;zip&#x27;: &#x27;60611&#x27;, &#x27;unit&#x27;: &#x27;miles&#x27;, &#x27;type&#x27;: &#x27;critical access&#x27;, &#x27;emergency&#x27;: true, &#x27;limit&#x27;: 10}

        headers = {
            'x-api-key': API_KEY
        }

        response = requests.get(API_URL, headers=headers, params=params)

        # Raise exception for HTTP errors
        response.raise_for_status()

        data = response.json()

        # Check API response status
        if data.get('status') == 'ok':
            print('✓ Success!')
            print('Response data:', json.dumps(data['data'], indent=2))
            return data['data']
        else:
            print('✗ API Error:', data.get('error', 'Unknown error'))
            return None

    except requests.exceptions.RequestException as e:
        print(f'✗ Request failed: {e}')
        return None

if __name__ == '__main__':
    print('📤 Calling Hospital Lookup API...\n')

    result = call_hospitallookup_api()

    if result:
        print('\n📊 Final Result:')
        print(json.dumps(result, indent=2))
    else:
        print('\n✗ API call failed')
