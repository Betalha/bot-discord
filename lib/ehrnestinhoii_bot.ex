defmodule EhrnestinhoiiBot do
  use Nostrum.Consumer
  alias Nostrum.Api

  def handle_event({:MESSAGE_CREATE, msg, _ws_state}) do
    cond do
      String.starts_with?(msg.content, "!tip") ->
        case EhrnestinhoiiBot.Tips.get_tip() do
          {:ok, advice} ->
            Api.Message.create(msg.channel_id, advice)

          {:error, reason} ->
            IO.puts("Erro ao obter dica: #{inspect(reason)}")
        end
      String.starts_with?(msg.content, "!check") ->
        url = String.trim_leading(msg.content, "!check ")
        IO.puts("Verificando URL: #{url}")
        handle_check(msg, url)

      String.starts_with?(msg.content, "!iss") ->
        str = String.trim_leading(msg.content, "!iss ")
        parts = String.split(str, " ")
        loc = Enum.find(parts, fn part -> part == "location" end)
        ast = Enum.find(parts, fn part -> part == "people" end)
        if loc == "location" do
          pars = loc
          case EhrnestinhoiiBot.Iss.get_location() do
            {:ok, {lat, lon}} ->
              response_message = "A Estação Espacial Internacional está atualmente em:\n" <>
                                "Latitude: #{lat}\n" <>
                                "Longitude: #{lon}"
              Api.Message.create(msg.channel_id, response_message)

            {:error, reason} ->
              IO.puts("Erro ao obter localização da ISS: #{inspect(reason)}")
          end
        end

        if ast == "people" do
          case EhrnestinhoiiBot.Iss.get_astros() do
            {:ok, people} ->
              names = Enum.map(people, fn person -> person["name"] end)
              response_message = "Pessoas atualmente no espaço(#{Enum.count(names)}): " <> Enum.join(names, ", ")
              Api.Message.create(msg.channel_id, response_message)
          end
        end
        if ast == nil and loc == nil do
          Api.Message.create(msg.channel_id, "Comando inválido. Use `!iss location` e/ou `!iss people`.")
        end

      String.starts_with?(msg.content, "!got") ->
        str = String.trim_leading(msg.content, "!got ")
        case str do
          "characters" ->
            case EhrnestinhoiiBot.Got.get_character() do
              {:ok, list} ->
                response_message = "Personagens de Game of Thrones: " <> Enum.join(list, ", ")
                Api.Message.create(msg.channel_id, response_message)

              {:error, reason} ->
                IO.puts("Erro ao obter personagens: #{inspect(reason)}")
            end
          "houses" ->
            case EhrnestinhoiiBot.Got.get_house() do
              {:ok, list} ->
                response_message = "Casas de Game of Thrones: " <> Enum.join(list, ", ")
                Api.Message.create(msg.channel_id, response_message)
              {:error, reason} ->
                IO.puts("Erro ao obter casas: #{inspect(reason)}")
            end
          "books" ->
            case EhrnestinhoiiBot.Got.get_book() do
              {:ok, list} ->
                response_message = "Livros de Game of Thrones: " <> Enum.join(list, ", ")
                Api.Message.create(msg.channel_id, response_message)
              {:error, reason} ->
                  IO.puts("Erro ao obter livros: #{inspect(reason)}")
            end
          _ ->
            Api.Message.create(msg.channel_id, "Comando inválido. Use `!got characters`, `!got houses` ou `!got books`.")
        end
      String.starts_with?(msg.content, "!art") ->
        str = String.trim_leading(msg.content, "!art ")
        parts = String.split(str, " ")
        search = Enum.find(parts, fn part -> part != "public" and part != "private" end)
        is_public = if Enum.find(parts, fn part -> part == "public" end), do: true, else: false
        case Enum.count(parts) < 2 or search == nil do
          true ->
            Api.Message.create(msg.channel_id, "Comando inválido. Use `!art <search_term> public` ou `!art <search_term> private`.")
          false ->
            case EhrnestinhoiiBot.Art.get_arts(search, is_public) do
              {:ok, list} ->
                response_message = "Obras de arte encontradas: " <> Enum.join(list, ", ")
                Api.Message.create(msg.channel_id, response_message)
            end
        end

      true ->
        :ignore
    end
  end

  defp handle_check(msg, url) do
    case EhrnestinhoiiBot.VirusTotal.get_url_report(url) do
      {:ok, something} ->
        dangerous_count = something["positives"]
        total_count = something["total"]
        response_message =
          "Análise da URL: #{url}\n" <>
          "Detecções: #{dangerous_count} de #{total_count} motores."
        Api.Message.create(msg.channel_id, response_message)

      {:not_found, _} ->
        IO.puts("URL não encontrada e não pôde ser escaneada")

      {:error, reason} ->
        IO.puts("Erro: #{inspect(reason)}")
    end
  end
end
