defmodule EhrnestinhoiiBot.VirusTotal do
  @base_url "https://www.virustotal.com/vtapi/v2/url/report"
  @api_key Application.compile_env!(:virustotal, :vt_api_key)

  def get_url_report(url) do
    encoded_resource = URI.encode_www_form(url)
    IO.puts("Encoded URL: #{encoded_resource}")

    full_url = "#{@base_url}?apikey=#{@api_key}&resource=#{encoded_resource}&scan=1&allinfo=1"

    headers = [
      {"accept", "application/json"}
    ]

    case HTTPoison.get(full_url, headers) do
      {:ok, %HTTPoison.Response{status_code: 200, body: body}} ->
        IO.puts("Resposta recebida do VirusTotal")
        {:ok, Jason.decode!(body)}

      {:ok, %HTTPoison.Response{status_code: 403, body: _}} ->
        {:error, :invalid_api_key}

      {:ok, %HTTPoison.Response{status_code: status, body: body}} ->
        {:error, {:http, status, body}}

      {:error, reason} ->
        {:error, {:network, reason}}
    end
  end
end
