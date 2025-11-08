defmodule EhrnestinhoiiBot.Got do
  @api_url "https://anapioficeandfire.com/api/"

  def get_character() do
    case HTTPoison.get(@api_url <> "characters/") do
      {:ok, %HTTPoison.Response{status_code: 200, body: body}} ->
        case Jason.decode(body) do
          {:ok, characters} ->
            list = Enum.map(characters, fn character -> character["name"] end)
            IO.puts("Characters: #{inspect(list)}")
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
  def get_house() do
    case HTTPoison.get(@api_url <> "houses/") do
      {:ok, %HTTPoison.Response{status_code: 200, body: body}} ->
        case Jason.decode(body) do
          {:ok, houses} ->
            list = Enum.map(houses, fn house -> house["name"] end)
            IO.puts("Houses: #{inspect(list)}")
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
  def get_book() do
    case HTTPoison.get(@api_url <> "books/") do
      {:ok, %HTTPoison.Response{status_code: 200, body: body}} ->
        case Jason.decode(body) do
          {:ok, books} ->
            list = Enum.map(books, fn book -> book["name"] end)
            IO.puts("Books: #{inspect(list)}")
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
