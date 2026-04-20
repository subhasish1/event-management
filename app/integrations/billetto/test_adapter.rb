module Billetto
  class TestAdapter
    def fetch_events
      [
        {
          'id' => '1905269',
          'object' => 'public_event',
          'kind' => 'regular',
          'state' => 'published',
          'title' => 'Kreative kopper og finurlige figurer',
          'description' => 'Drømmer du om at sidde med din morgenkaffe i en kop du selv har formet? Så har du muligheden på denne workshop i Galleri Mynster.',
          'url' => 'https://billetto.dk/e/kreative-kopper-og-finurlige-figurer-billetter-1905269',
          'image_link' => 'https://billetto.imgix.net/m68s15xlt4ij8yw7dnx0jku5gp2e?w=1200&h=675&fit=crop&auto=compress%2Cformat',
          'startdate' => '2026-07-03T08:00:00Z',
          'enddate' => '2026-07-03T10:00:00Z',
          'location' => {
            'location_name' => 'Galleri Mynster',
            'address_line' => 'Alrøvej 359',
            'city' => 'Odder',
            'postal_code' => '8300',
            'country' => 'Danmark',
            'coordinates' => { 'latitude' => 55.8563, 'longitude' => 10.0724 }
          },
          'organiser' => { 'id' => 6208532, 'name' => 'Mynster' }
        },
        {
          'id' => '1904358',
          'object' => 'public_event',
          'kind' => 'regular',
          'state' => 'published',
          'title' => 'En herlig dag med Skidt og Pyt',
          'description' => 'En herlig dag med Skidt og Pyt. Arrangementet er inkl. teater, hjemmebagt kage og drikkevarer.',
          'url' => 'https://billetto.dk/e/en-herlig-dag-med-skidt-og-pyt-billetter-1904358',
          'image_link' => 'https://billetto.imgix.net/9i0xc77nq98q89l8bd9w59hsd5as?w=1200&h=675&fit=crop&auto=compress%2Cformat',
          'startdate' => '2026-07-21T08:00:00Z',
          'enddate' => '2026-07-21T11:00:00Z',
          'location' => {
            'location_name' => 'Teatergården',
            'address_line' => 'Gl. Skovvej 120',
            'city' => 'Holbæk',
            'postal_code' => '4300',
            'country' => 'Danmark',
            'coordinates' => { 'latitude' => 55.6578, 'longitude' => 11.6597 }
          },
          'organiser' => { 'id' => 4274883, 'name' => 'Teatergården' }
        },
        {
          'id' => '1904406',
          'object' => 'public_event',
          'kind' => 'regular',
          'state' => 'published',
          'title' => 'hypoxia p3',
          'description' => 'Hypoxia p3 præsenterer igen tre acts, der gennem lyd udforsker vores relation til havet.',
          'url' => 'https://billetto.dk/e/hypoxia-p3-billetter-1904406',
          'image_link' => 'https://billetto.imgix.net/qpoyiv3dmqrkkht9lc1nsz0xc0qi?w=1200&h=675&fit=crop&auto=compress%2Cformat',
          'startdate' => '2026-05-17T16:30:00Z',
          'enddate' => '2026-05-17T20:00:00Z',
          'location' => {
            'location_name' => 'Valby Kulturhus',
            'address_line' => 'Valgårdsvej 4',
            'city' => 'København',
            'postal_code' => '2500',
            'country' => 'Danmark',
            'coordinates' => { 'latitude' => 55.6612, 'longitude' => 12.5184 }
          },
          'organiser' => { 'id' => 5882128, 'name' => 'Nanna' }
        },
        {
          'id' => '1904999',
          'object' => 'public_event',
          'kind' => 'regular',
          'state' => 'draft',
          'title' => 'Unpublished Draft Event',
          'description' => 'This event is still in draft and should not appear in the read model.',
          'url' => 'https://billetto.dk/e/draft-event',
          'image_link' => nil,
          'startdate' => '2026-09-01T10:00:00Z',
          'enddate' => '2026-09-01T12:00:00Z',
          'location' => {
            'location_name' => 'TBD',
            'address_line' => 'TBD',
            'city' => 'København',
            'postal_code' => '1000',
            'country' => 'Danmark',
            'coordinates' => { 'latitude' => 55.6761, 'longitude' => 12.5683 }
          },
          'organiser' => { 'id' => 9999999, 'name' => 'Draft Organiser' }
        }
      ]
    end
  end
end
