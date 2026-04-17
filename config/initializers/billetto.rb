Rails.application.config.to_prepare do
  if Rails.env.test?
    Rails.configuration.billetto = Billetto::TestAdapter.new
  else
    api_key = Rails.application.credentials.dig(:billetto, :api_key)
    
    if api_key.blank?
      Rails.logger.warn("API key not configured.")
    else
      Rails.configuration.billetto = Billetto::Adapter.new(api_key: api_key)
    end
  end
end
