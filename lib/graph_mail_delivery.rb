# frozen_string_literal: true

# Artesiana: Mailversand über Microsoft Graph statt SMTP (wie im TelefonCockpit).
# Aktiv, sobald alle vier MS_GRAPH_*-Variablen gesetzt sind. Fehler werden geworfen,
# damit Sidekiq den Versand wiederholt.
class GraphMailDelivery
  Error = Class.new(StandardError)

  ENV_KEYS = %w[MS_GRAPH_TENANT_ID MS_GRAPH_CLIENT_ID MS_GRAPH_CLIENT_SECRET MS_GRAPH_SENDER].freeze

  # Graph nimmt höchstens 4 MB je Anfrage an. Anhänge werden zweimal base64-kodiert (MIME und Anfrage).
  MAX_ATTACHMENTS_SIZE = 2.megabytes

  def self.configured?
    ENV_KEYS.all? { |key| ENV[key].present? }
  end

  def self.sender
    ENV.fetch('MS_GRAPH_SENDER')
  end

  attr_reader :settings

  def initialize(settings = {})
    @settings = settings
  end

  def deliver!(mail)
    response = connection.post("https://graph.microsoft.com/v1.0/users/#{self.class.sender}/sendMail") do |request|
      request.headers['Authorization'] = "Bearer #{fetch_token}"
      request.headers['Content-Type'] = 'text/plain'
      request.body = Base64.strict_encode64(mail.encoded)
    end

    raise_error!('sendMail', response) unless response.status == 202

    response
  end

  private

  def fetch_token
    response = connection.post(
      "https://login.microsoftonline.com/#{ENV.fetch('MS_GRAPH_TENANT_ID')}/oauth2/v2.0/token",
      URI.encode_www_form(client_id: ENV.fetch('MS_GRAPH_CLIENT_ID'),
                          client_secret: ENV.fetch('MS_GRAPH_CLIENT_SECRET'),
                          scope: 'https://graph.microsoft.com/.default',
                          grant_type: 'client_credentials'),
      'Content-Type' => 'application/x-www-form-urlencoded'
    )

    raise_error!('Anmeldung', response) unless response.status == 200

    JSON.parse(response.body).fetch('access_token')
  end

  def connection
    @connection ||= Faraday.new(request: { open_timeout: 15, timeout: 60 })
  end

  def raise_error!(step, response)
    raise Error, "Microsoft Graph #{step}: HTTP #{response.status} #{response.body.to_s.truncate(500)}"
  end
end
