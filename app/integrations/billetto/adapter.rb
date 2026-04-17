module Billetto
    class Adapter
        BASE_URL = 'https://billetto.co.uk/api/v1'

        def initialize(api_key: nil)
            @api_key = api_key || ENV['BILLETTO_API_KEY']
        end

        def fetch_events
            begin
                response = Faraday.get("#{BASE_URL}/events") do |req|
                    req.headers["Api-Keypair"] = @api_key
                end

                handle_response(response)
            rescue Faraday::Error => e
                raise Billetto::Error, e.message
            end
        end

        private

        def handle_response(response)
            raise Billetto::Error, "HTTP Error: #{response.status}" unless response.success?

            JSON.parse(response.body)
        end
    end
end