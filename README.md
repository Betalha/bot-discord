# EhrnestinhoiiBot

EhrnestinhoiiBot é um bot para Discord construído com Elixir e a biblioteca Nostrum. O bot oferece diversos utilitários e comandos de informação incluindo dicas, rastreamento da ISS, dados de Game of Thrones, verificação de segurança de URLs e busca de artes.

## Funcionalidades

- **!tip** - Obter conselhos ou dicas aleatórias
- **!check [URL]** - Verificar se uma URL é segura usando o VirusTotal
- **!iss [location|people]** - Obter informações sobre a Estação Espacial Internacional:
  - `!iss location` - Obter as coordenadas atuais da ISS
  - `!iss people` - Obter astronautas atualmente no espaço
- **!got [characters|houses|books]** - Obter dados de Game of Thrones:
  - `!got characters` - Obter lista de personagens
  - `!got houses` - Obter lista de casas
  - `!got books` - Obter lista de livros
- **!art [search_term] [public|private]** - Procurar por obras de arte

## Instalação

### Pré-requisitos

- Elixir 1.18 ou superior
- Token do Bot do Discord
- (Opcional) Chave de API do VirusTotal para verificação de URLs

### Configuração

1. Clone o repositório:
   ```bash
   git clone https://github.com/seuusuario/ehrnestinhoiibot.git
   cd ehrnestinhoiibot
   ```

2. Instale as dependências:
   ```bash
   mix deps.get
   ```

3. Crie um arquivo `.env` no diretório raiz com suas variáveis de ambiente:
   ```env
   DISCORD_TOKEN=seu_token_do_bot_discord
   VIRUSTOTAL_API_KEY=sua_chave_virustotal_api (opcional)
   ```

4. Inicie o bot:
   ```bash
   mix run --no-halt
   ```

## Configuração

O bot usa variáveis de ambiente para configuração. Certifique-se de definir:

- `DISCORD_TOKEN` - Seu token de bot do Discord do Portal de Desenvolvedor do Discord
- `VIRUSTOTAL_API_KEY` - (Opcional) Sua chave de API do VirusTotal para funcionalidade de verificação de URLs

## Dependências

- [Nostrum](https://hex.pm/packages/nostrum) - Biblioteca de API do Discord para Elixir
- [Finch](https://hex.pm/packages/finch) - Cliente HTTP
- [HTTPoison](https://hex.pm/packages/httpoison) - Cliente HTTP para requisições de API
- [dotenvy](https://hex.pm/packages/dotenvy) - Carregador de variáveis de ambiente
- [Jason](https://hex.pm/packages/jason) - Parser de JSON

## Comandos

### !tip
Retorna conselhos ou dicas aleatórias.

### !check [URL]
Analisa uma URL quanto à segurança usando a API do VirusTotal.
Exemplo: `!check https://google.com`

### !iss location
Retorna as coordenadas atuais da Estação Espacial Internacional.

### !iss people
Retorna a lista de astronautas atualmente a bordo da ISS.

### !got [characters|houses|books]
Obtém informações relacionadas a Game of Thrones:
- `!got characters` - Obter nomes dos personagens
- `!got houses` - Obter nomes das casas
- `!got books` - Obter títulos dos livros

### !art [search_term] [public|private]
Busca por obras de arte com base no termo de pesquisa fornecido.
Exemplo: `!art nature public`

## Desenvolvimento

Para executar em modo de desenvolvimento:

```bash
mix run --no-halt
```

Para executar testes:

```bash
mix test
```

## Contribuindo

1. Faça um fork do repositório
2. Crie seu branch de funcionalidade (`git checkout -b feature/FuncionalidadeIncrivel`)
3. Faça commit de suas mudanças (`git commit -m 'Adiciona alguma FuncionalidadeIncrivel'`)
4. Faça push para o branch (`git push origin feature/FuncionalidadeIncrivel`)
5. Abra um Pull Request
