-- Forever Ledger Sync
-- Records each character's professions and skill levels in ForeverLedgerSyncDB.
-- WoW writes that table to WTF\Account\<account>\SavedVariables\ForeverLedgerSync.lua
-- when you log out or type /reload. The Forever AH Ledger web app reads that file.
-- Nothing is sent anywhere: the add-on only saves to your own computer.

local PREFIX = "|cffffd100Forever Ledger Sync|r: "

-- Profession skill line IDs (language independent).
local SKILL_LINES = {
  [171] = "alchemy", [164] = "blacksmithing", [185] = "cooking", [333] = "enchanting",
  [202] = "engineering", [129] = "first-aid", [165] = "leatherworking", [186] = "mining",
  [197] = "tailoring", [182] = "herbalism", [393] = "skinning", [356] = "fishing",
  [755] = "jewelcrafting", [773] = "inscription",
}

-- English names, used when the client only gives a name.
local NAMES = {
  ["alchemy"] = "alchemy", ["blacksmithing"] = "blacksmithing", ["cooking"] = "cooking",
  ["enchanting"] = "enchanting", ["engineering"] = "engineering", ["first aid"] = "first-aid",
  ["leatherworking"] = "leatherworking", ["mining"] = "mining", ["tailoring"] = "tailoring",
  ["herbalism"] = "herbalism", ["skinning"] = "skinning", ["fishing"] = "fishing",
  ["jewelcrafting"] = "jewelcrafting", ["inscription"] = "inscription",
}

local function collect()
  local found, seen = {}, {}

  local function add(name, skillLine, rank, maxRank)
    if type(name) ~= "string" or type(rank) ~= "number" then return end
    local slug = (skillLine and SKILL_LINES[skillLine]) or NAMES[string.lower(name)]
    if not slug or seen[slug] then return end
    seen[slug] = true
    found[#found + 1] = { slug = slug, name = name, skillLine = skillLine, rank = rank, max = maxRank }
  end

  -- Modern interface: GetProfessions returns up to six indexes, any of which may be nil.
  if type(GetProfessions) == "function" and type(GetProfessionInfo) == "function" then
    local ok, p1, p2, p3, p4, p5, p6 = pcall(GetProfessions)
    if ok then
      for _, index in pairs({ p1, p2, p3, p4, p5, p6 }) do
        local ok2, name, _, rank, maxRank, _, _, skillLine = pcall(GetProfessionInfo, index)
        if ok2 then add(name, skillLine, rank, maxRank) end
      end
    end
  end

  -- Classic interface: professions are listed among the character's skill lines.
  if type(GetNumSkillLines) == "function" and type(GetSkillLineInfo) == "function" then
    local ok, count = pcall(GetNumSkillLines)
    if ok and type(count) == "number" then
      for i = 1, count do
        local ok2, name, isHeader, _, rank, _, _, maxRank = pcall(GetSkillLineInfo, i)
        if ok2 and not isHeader then add(name, nil, rank, maxRank) end
      end
    end
  end

  return found
end

local function save(quiet)
  local name, realm = UnitFullName("player")
  if not name then return end
  if not realm or realm == "" then realm = GetRealmName() or "" end

  ForeverLedgerSyncDB = ForeverLedgerSyncDB or {}
  local db = ForeverLedgerSyncDB
  db.version = 1
  db.chars = db.chars or {}

  local key = name .. "-" .. realm
  local professions = collect()
  local old = db.chars[key]
  -- Skill data can be empty for a moment after logging in; keep what we had.
  if #professions == 0 and old and old.professions and #old.professions > 0 then
    professions = old.professions
  end

  local region = nil
  if type(GetCurrentRegion) == "function" then
    local ok, r = pcall(GetCurrentRegion)
    if ok then region = r end
  end

  db.chars[key] = {
    name = name,
    realm = realm,
    faction = UnitFactionGroup("player"),
    region = region,
    level = UnitLevel("player"),
    updated = time(),
    professions = professions,
  }

  if not quiet then
    local parts = {}
    for _, p in ipairs(professions) do
      parts[#parts + 1] = p.name .. " " .. p.rank .. (p.max and ("/" .. p.max) or "")
    end
    print(PREFIX .. name .. ": " .. (#parts > 0 and table.concat(parts, ", ") or "no professions found") ..
      ". Type /reload or log out to save, then import in the web app.")
  end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("SKILL_LINES_CHANGED")
frame:RegisterEvent("PLAYER_LOGOUT")
frame:SetScript("OnEvent", function(_, event)
  if event == "PLAYER_LOGIN" then
    -- Give the client a few seconds to load skill data before saving.
    if C_Timer and C_Timer.After then
      C_Timer.After(5, function() save(true) end)
    else
      save(true)
    end
  else
    save(true)
  end
end)

SLASH_FOREVERLEDGERSYNC1 = "/fls"
SlashCmdList.FOREVERLEDGERSYNC = function() save(false) end
