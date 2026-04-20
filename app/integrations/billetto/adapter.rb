module Billetto
    class Adapter
        BASE_URL = 'https://billetto.dk/api/v3/public'

        def initialize(api_key: nil)
            @api_key = api_key || ENV['BILLETTO_API_KEY']
        end

        def fetch_events
            response = Faraday.get("#{BASE_URL}/events") do |req|
                req.headers["Api-Keypair"] = @api_key
            end

            handle_response(response)
        rescue Faraday::Error => e
            raise Billetto::Error, e.message
        end

        private

        def handle_response(response)
            raise Billetto::Error, "HTTP Error: #{response.status}" unless response.success?

            parsed = JSON.parse(response.body)
            parsed.is_a?(Hash) ? parsed.fetch('data', []) : parsed
        end
    end
end