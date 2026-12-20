local mdkite = require "mdkite"

local PORT = 8421

local function detect_tailscale()
  if vim.fn.executable "tailscale" ~= 1 then
    return nil, nil
  end

  local ip = vim.fn.systemlist({ "tailscale", "ip", "-4" })[1]
  if vim.v.shell_error ~= 0 or not ip or not ip:match "^100%." then
    return nil, nil
  end

  local dns_name
  local raw = vim.fn.system { "tailscale", "status", "--json" }
  if vim.v.shell_error == 0 and raw and raw ~= "" then
    local ok, data = pcall(vim.json.decode, raw)
    if ok and data and data.Self and data.Self.DNSName and data.Self.DNSName ~= "" then
      dns_name = data.Self.DNSName:gsub("%.$", "")
    end
  end

  return ip, dns_name
end

local ts_ip, ts_dns = detect_tailscale()
-- takeover mode only allows "127.0.0.1", "localhost", or "0.0.0.0"
local host = ts_ip and "0.0.0.0" or "127.0.0.1"

mdkite.setup {
  host = host,
  port = PORT,
}

local orig_start = mdkite.start
mdkite.start = function(...)
  orig_start(...)
  if mdkite._server_instance or mdkite._is_primary == false then
    local active_port = mdkite._takeover_port
      or (mdkite._server_instance and mdkite._server_instance.port)
      or PORT
    local msg
    if ts_dns then
      msg = ("MdKite serving at http://%s:%d (http://%s:%d)"):format(ts_dns, active_port, ts_ip, active_port)
    elseif ts_ip then
      msg = ("MdKite serving at http://%s:%d"):format(ts_ip, active_port)
    else
      msg = ("MdKite serving at http://127.0.0.1:%d"):format(active_port)
    end
    vim.notify(msg, vim.log.levels.INFO, { title = "MdKite" })
  end
end
