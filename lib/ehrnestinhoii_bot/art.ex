defmodule EhrnestinhoiiBot.Art do
  @base_url "https://api.artic.edu/api/v1/artworks/search"

  def get_arts(search, is_public) do
    query_body = %{
      "q" => search,
      "query" => %{
        "term" => %{
          "is_public_domain" => is_public
        }
      }
    }
    headers = [{"content-type", "application/json"}]
    body = Jason.encode!(query_body)

    case HTTPoison.post(@base_url, body, headers) do
      {:ok, %HTTPoison.Response{status_code: 200, body: body}} ->
        case Jason.decode(body) do
          {:ok, anything} ->
            list = Enum.map(anything["data"], fn art -> art["title"] end)
            IO.puts("Artworks: #{inspect(list)}")
            {:ok, list}
          {:error, decode_error} ->
            {:error, {:json_decode_error, decode_error}}
        end

      {:ok, %HTTPoison.Response{status_code: status_code}} ->
        {:error, {:http_error, status_code}}

      {:error, reason} ->
        {:error, {:network_error, reason}}
    end
  end
end
