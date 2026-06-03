local here = arg[0]:match("^(.*)[/\\]") or "."
package.path = here .. "/lua_modules/share/lua/5.1/?.lua;" .. here .. "/lua_modules/share/lua/5.1/?/init.lua;" .. package.path
package.cpath = here .. "/lua_modules/lib/lua/5.1/?.so;" .. package.cpath

local Pegasus = require("pegasus")
local json = require("dkjson")

local port = assert(os.getenv("PORT"), "Variable d'environnement PORT non définie")

Pegasus:new({ host = "127.0.0.1", port = port }):start(function(req, res)
  res:addHeader("Content-Type", "application/json; charset=utf-8")
  if req:method() == "GET" and req:path() == "/ping" then
    res:write(json.encode(req:headers()))
  else
    res:statusCode(404)
    res:write("{}")
  end
end)
