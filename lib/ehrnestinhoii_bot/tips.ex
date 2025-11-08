defmodule EhrnestinhoiiBot.Tips do
  @base_url "https://api.adviceslip.com/advice"

  def get_tip() do
    case HTTPoison.get(@base_url) do
      {:ok, %HTTPoison.Response{status_code: 200, body: body}} ->
        case Jason.decode(body) do
          {:ok, %{"slip" => %{"advice" => advice}}} ->
            {:ok, advice}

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
