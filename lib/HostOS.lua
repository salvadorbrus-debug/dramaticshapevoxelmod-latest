-- The host operating system, asked once.
--
-- love.system is sandboxed away from mods: reading it can raise, so every
-- caller used to wrap its own pcall around getOS. Five modules did, and each
-- one asked the engine again on every call. The answer cannot change while
-- the game runs, so this asks once and remembers it.
--
-- A blocked or missing getOS answers nil ("unknown platform"), which every
-- caller already treats as "not iOS / not Android" -- the same as before.

local HostOS = {}

local resolved = false
local osName = nil

-- "iOS", "Android", "Windows", ... or nil when the sandbox will not say.
function HostOS.name()
  if not resolved then
    local ok, value = pcall(function() return love.system.getOS() end)
    osName = ok and value or nil
    resolved = true
  end
  return osName
end

function HostOS.isIOS()
  return HostOS.name() == "iOS"
end

function HostOS.isAndroid()
  return HostOS.name() == "Android"
end

return HostOS
