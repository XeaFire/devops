# tp-1 — API Lua / Pegasus

Petit serveur HTTP en Lua qui renvoie les headers de la requête en JSON.

## Prérequis

- `lua5.1`
- `luarocks`

## Installation

Les dépendances sont installées dans un arbre local au projet (`lua_modules/`) :

```sh
luarocks install --tree lua_modules pegasus
luarocks install --tree lua_modules dkjson
```

## Lancer

Le port est lu depuis la variable d'environnement `PORT` :

```sh
PORT=8080 lua5.1 app.lua
```

Le serveur écoute sur `127.0.0.1:$PORT` (override possible avec `HOST`).

## Route

### `GET /ping`

Renvoie les headers de la requête au format JSON.

```sh
curl -H "X-Demo: hello" http://127.0.0.1:8080/ping
```

```json
{
  "user-agent": "curl/8.14.1",
  "x-demo": "hello",
  "host": "127.0.0.1:8080",
  "accept": "*/*"
}
```

Toute autre méthode que `GET` sur `/ping` (ou toute route inconnue) renvoie `404`.

## Structure

```
app.lua       # tout le serveur (une route : GET /ping)
lua_modules/  # dépendances (non commitées)
```
