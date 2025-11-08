import Config

if Mix.env() == :dev do
  env_file = ".env"

  if File.exists?(env_file) do
    env_file
    |> File.stream!()
    |> Stream.map(&String.trim/1)
    |> Stream.reject(&(&1 == "" || String.starts_with?(&1, "#")))
    |> Stream.each(fn line ->
      case String.split(line, "=", parts: 2) do
        [key, value] ->
          System.put_env(key, value)

        _ ->
          IO.warn("Linha inválida no .env: #{line}")
      end
    end)
    |> Stream.run()
  end
end

discord_token = System.fetch_env!("DISC_TOKEN")
vt_api_key = System.fetch_env!("VT_API_KEY")

# --- Configurações ---
config :nostrum,
  token: discord_token,
  gateway_intents: :all

config :virustotal,
  vt_api_key: vt_api_key
