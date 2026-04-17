module Billetto
  class TestAdapter
    def fetch_events
      [
        {
          'id' => '1904358',
          'title' => 'Children Theater Adventure Show',
          'description' => 'A wonderful theater event for children with entertainment, homemade snacks and refreshments.',
          'state' => 'published',
          'kind' => 'regular',
          'image_link' => 'https://billetto.imgix.net/sample-image-1.jpg',
          'url' => 'https://billetto.in/e/event-1',
          'startdate' => '2026-07-21T08:00:00Z',
          'enddate' => '2026-07-21T11:00:00Z',
          'location' => {
            'location_name' => 'Mumbai Arts Theater',
            'address_line' => '42 Fort Street, Kala Ghoda',
            'city' => 'Mumbai',
            'postal_code' => '400 023',
            'country' => 'India',
            'coordinates' => {
              'latitude' => 18.9652,
              'longitude' => 72.8295
            }
          },
          'organiser' => {
            'id' => 4274883,
            'name' => 'Mumbai Arts Theater'
          }
        },
        {
          'id' => '1904359',
          'title' => 'Jazz Night Performance',
          'description' => 'An evening of live jazz music featuring local and international artists.',
          'state' => 'published',
          'kind' => 'regular',
          'image_link' => 'https://billetto.imgix.net/sample-image-2.jpg',
          'url' => 'https://billetto.in/e/event-2',
          'startdate' => '2026-08-10T19:00:00Z',
          'enddate' => '2026-08-10T23:00:00Z',
          'location' => {
            'location_name' => 'Bangalore Concert Hall',
            'address_line' => '123 Indiranagar Main Road',
            'city' => 'Bangalore',
            'postal_code' => '560 038',
            'country' => 'India',
            'coordinates' => {
              'latitude' => 12.9716,
              'longitude' => 77.5946
            }
          },
          'organiser' => {
            'id' => 4274884,
            'name' => 'Jazz India Production'
          }
        },
        {
          'id' => '1904000',
          'title' => 'Jazz Night Performance',
          'description' => 'An evening of live jazz music featuring local and international artists.',
          'state' => 'draft',
          'kind' => 'regular',
          'image_link' => 'https://billetto.imgix.net/sample-image-2.jpg',
          'url' => 'https://billetto.in/e/event-2',
          'startdate' => '2026-08-10T19:00:00Z',
          'enddate' => '2026-08-10T23:00:00Z',
          'location' => {
            'location_name' => 'Bangalore Concert Hall',
            'address_line' => '123 Indiranagar Main Road',
            'city' => 'Bangalore',
            'postal_code' => '560 038',
            'country' => 'India',
            'coordinates' => {
              'latitude' => 12.9716,
              'longitude' => 77.5946
            }
          },
          'organiser' => {
            'id' => 4274884,
            'name' => 'Jazz India Production'
          }
        }
      ]
    end
  end
end
