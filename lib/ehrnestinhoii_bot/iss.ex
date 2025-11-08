defmodule EhrnestinhoiiBot.Iss do
  @base_url "http://api.open-notify.org"

  def get_location() do
    case HTTPoison.get("#{@base_url}/iss-now.json") do
      {:ok, %HTTPoison.Response{status_code: 200, body: body}} ->
        case Jason.decode(body) do
          {:ok, %{"iss_position" => %{"latitude" => lat, "longitude" => lon}}} ->
            IO.puts("Latitude: #{lat}")
            IO.puts("Longitude: #{lon}")
            {:ok, {lat, lon}}

          {:error, decode_error} ->
            {:error, {:json_decode_error, decode_error}}
        end

      {:ok, %HTTPoison.Response{status_code: status_code}} ->
        {:error, {:http_error, status_code}}

      {:error, reason} ->
        {:error, {:network_error, reason}}
    end

  end
  def get_astros() do
    case HTTPoison.get("#{@base_url}/astros.json") do
      {:ok, %HTTPoison.Response{status_code: 200, body: body}} ->
        case Jason.decode(body) do
          {:ok, %{"people" => people}} ->
            IO.puts("Pessoas no espaço: #{inspect(people)}")
            {:ok, people}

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
