bx = {}

bx.command = 'k9search' -- příkaz 
bx.policeJobs = { 'police', 'sheriff' } -- povolené joby
bx.smellDuration = 5 -- v sekundách
bx.Keybind = "M"

bx.allowedPeds = { -- polovený pedy
    'a_c_coyote',
}

bx.searchDistance = 8.0 -- vzdálenost prohledávání hráče
bx.searchItems = { 'marijuana', 'lockpick', 'WEAPON_PISTOL', 'WEAPON_KNIFE' } -- seznam hledaných předmětů

bx.arrow = { -- Šipka nad hlavou hráče
    type = 'ChevronUpx1',
    color = { r = 70, g = 170, b = 255, a = 200 },
    height = 0.85,
    size = 0.25,
    bobUpAndDown = true,
}
