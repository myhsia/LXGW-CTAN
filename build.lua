--[==========================================================================[--
    L3BUILD FILE FOR LXGW                        Copyright (C) by Mingyu Xia
--]==========================================================================]--

--[==========================================================================[--
    Basic Information: Do Check Before Push
--]==========================================================================]--
module              = "lxgw-fonts"
abbrev              = "lxgw"
version             = "v1.530A"
date                = "2026-10-22"
maintainer          = "Mingyu Xia"
uploader            = "Mingyu Xia"
maintainid          = "myhsia"
email               = "myhsia@outlook.com"
repository          = "https://github.com/" .. maintainid .. "/LXGW-CTAN"
summary             = "CJK font family with a comprehensive character set"
description         = "The `LXGW` Font Family provides an open-source CJK font family with a comprehensive character set for Chinese (Simplified/Traditional), Cantonese, and Japanese. A `fontset` configuration of this font family for the `ctex-kit` is also provided in this package."

--[==========================================================================[--
    Configuration: Check, Tag, Pack, Upload     Do NOT Modify if Unnecessary
--]==========================================================================]--
checkengines        = {"pdftex", "xetex", "uptex"}
specialformats      = {}
specialformats.latex= {
  pdftex = {format = "latex"},
  uptex  = {binary = "euptex"}
}
cleanfiles          = {"*.log", "*.pdf", "*.zip", "*.ttf", "*.otf"}
excludefiles        = {"*~"}
installfiles        = {"*.def", "*.tex", "*.spa", "*.ttf", "*.otf"}
sourcefiles         = {"*.dtx", "*.ins", "*.ttf", "*.otf"}
textfiles           = {"README.md", "LICENSE", "*.lua"}
typesetexe          = "latexmk -pdfxe -xelatex=xelatex-dev"
typesetruns         = 1
uploadconfig = {
  note              = "",
  announcement_file = "announcement.md",
  pkg               = module,
  version           = version .. " " .. date,
  author            = maintainer,
  uploader          = uploader,
  email             = email,
  summary           = summary,
  description       = description,
  license           = {"ofl", "other-free"},
  ctanPath          = "/fonts/" .. module,
  home              = "",
  bugtracker        = repository .. "/issues",
  support           = "https://github.com/lxgw",
  repository        = repository,
  development       = "https://github.com/" .. maintainid,
  update            = true
}
function update_tag(file, content, tagname, tagdate)
  tagname = version
  tagdate = date
  if string.match(file, abbrev .. ".dtx$") then
    content = string.gsub(content,
      "%%<%+!driver>\\GetIdInfo $Id: " .. abbrev .. ".dtx " ..
      "v%d+%.%d+%a+ %d+%-%d+%-%d+ (.-)<(.-)>",
      "%%<+!driver>\\GetIdInfo $Id: "  .. abbrev .. ".dtx " ..
      tagname .. " " .. tagdate .. " " .. maintainid .. "<" .. email .. ">")
  end
  return content
end

--[================== "Hacks" to `l3build` | Do not Modify ==================]--
local function sha256_file(path)
  local file = io.open(path, "rb")
  if not file then
    return nil
  end
  local data = file:read("*a")
  file:close()
  return (require("sha2").digest256(data):gsub(".", function(c)
    return string.format("%02x", string.byte(c))
  end))
end
function download(dir, filelist)
  local file = io.open(filelist, "r")
  if not file then
    print("Cannot open download list: " .. filelist)
    return 1
  end
  for line in file:lines() do
    line = line:gsub("^%s+", ""):gsub("%s+$", "")
    if line ~= "" and not line:match("^#") then
      local url, expected, target = line:match("^([^,]+),([^,]+),?([^,]*)$")
      if not url then
        file:close()
        print("Invalid download list line: " .. line)
        return 1
      end
      url = url:gsub("%s+", "")
      expected = expected:gsub("%s+", ""):lower()
      if target then
        target = target:gsub("%s+", "")
        if target == "" then
          target = nil
        end
      end
      local name = target or url:match("([^/]+)$")
      local path = dir .. "/" .. name
      if sha256_file(path) ~= expected then
        os.remove(path)
        local cmd = 'curl -f -L --output "' .. name .. '" "' .. url .. '"'
        local errorlevel = run(dir, cmd)
        if errorlevel ~= 0 then
          os.remove(path)
          file:close()
          print("Download failed: " .. name .. " (" .. url .. ")")
          return errorlevel
        end
        local actual = sha256_file(path)
        if actual ~= expected then
          os.remove(path)
          file:close()
          print("SHA-256 mismatch: " .. name
            .. " (expected " .. expected .. ", got " .. tostring(actual) .. ")")
          return 1
        end
      end
    end
  end
  file:close()
  return 0
end
function bundleunpack(sourcedirs, sources)
  errorlevel = download(currentdir, "lxgw-fetch.csv")
  if errorlevel ~=0 then
    return errorlevel
  end
  if os.getenv("WINDIR") ~= nil or os.getenv("COMSPEC") ~= nil then
    errorlevel = run(currentdir, "tar -xf ZhuqueFangsong-v0.212.zip")
  else
    errorlevel = run(currentdir, "unzip ZhuqueFangsong-v0.212.zip")
  end
  if errorlevel ~=0 then
    return errorlevel
  end
  errorlevel = rm(currentdir, "ZhuqueFangsong-v0.212.zip")
  if errorlevel ~=0 then
    return errorlevel
  end
  errorlevel = ren(currentdir, "ZhuqueFangsong-Regular.ttf", "LXGWZhuqueFangsong-Regular.ttf")
  if errorlevel ~=0 then
    return errorlevel
  end
  local errorlevel = mkdir(localdir)
  if errorlevel ~=0 then
    return errorlevel
  end
  errorlevel = cleandir(unpackdir)
  if errorlevel ~=0 then
    return errorlevel
  end
  for _,i in ipairs(sourcedirs or {sourcefiledir}) do
    for _,j in ipairs(sources or {sourcefiles}) do
      for _,k in ipairs(j) do
        errorlevel = cp(k, i, unpackdir)
        if errorlevel ~=0 then
          return errorlevel
        end
      end
    end
  end
  for _,i in ipairs(unpacksuppfiles) do
    errorlevel = cp(i, supportdir, localdir)
    if errorlevel ~=0 then
      return errorlevel
    end
  end
  local popen = io.popen
  for _,i in ipairs(unpackfiles) do
    for _,p in ipairs(tree(unpackdir, i)) do
      local path, name = splitpath(p.src)
      local localdir = abspath(localdir)
      local success = assert(popen(
        "cd " .. unpackdir .. "/" .. path .. os_concat ..
        os_setenv .. " TEXINPUTS=." .. os_pathsep
          .. localdir .. (unpacksearch and os_pathsep or "") ..
        os_concat  ..
        os_setenv .. " LUAINPUTS=." .. os_pathsep
          .. localdir .. (unpacksearch and os_pathsep or "") ..
        os_concat ..
        unpackexe .. " " .. unpackopts .. " " .. name
          .. (options["quiet"] and (" > " .. os_null) or ""),
        "w"
      ):write(string.rep("y\n", 300))):close()
      if not success then
        return 1
      end
    end
  end
  return 0
end
function docinit_hook()
  cp(ctanreadme, unpackdir, currentdir)
  return 0
end
local function read_spa(path)
  local file = io.open(path, "r")
  if not file then
    return nil
  end
  local entries = {}
  for line in file:lines() do
    local name, value = line:match("^\\ctexspadef{([^}]+)}{(.*)}$")
    if name then
      entries[#entries + 1] = { name = name, value = value }
    end
  end
  file:close()
  return entries
end
function checkinit_hook()
  local spadir = unpackdir .. "/spa-check"
  local errorlevel = cleandir(spadir)
  if errorlevel ~= 0 then
    return errorlevel
  end
  local cmd = os_setenv .. " TEXINPUTS=" .. abspath(unpackdir) .. os_pathsep
    .. os_concat .. os_setenv .. " TEXFONTS="
    .. abspath(unpackdir) .. "//"
    .. os_concat .. " xetex -interaction=nonstopmode ctex-spa-make-lxgw"
  errorlevel = run(spadir, cmd)
  if errorlevel ~= 0 then
    print("Spa generation failed")
    return errorlevel
  end
  local reference = read_spa(unpackdir .. "/ctexspa-lxgw.def")
  local generated = read_spa(spadir    .. "/ctexpunct-lxgw.spa")
  if not reference or not generated then
    print("Spa check failed: missing spa file")
    return 1
  end
  if #reference ~= #generated then
    print("Spa check failed: expected " .. #reference
      .. " entries, got " .. #generated)
    return 1
  end
  for i = 1, #reference do
    if reference[i].name ~= generated[i].name
      or reference[i].value ~= generated[i].value then
      print("Spa check failed for " .. reference[i].name)
      print("  expected: " .. reference[i].value)
      print("  got:      " .. generated[i].value)
      return 1
    end
  end
  rmdir(spadir)
  return 0
end
function tex(file,dir,cmd)
  dir = dir or "."
  cmd = cmd or typesetexe
  if os.getenv("WINDIR") ~= nil or os.getenv("COMSPEC") ~= nil then
    upretex_aux = "-usepretex=\"" .. typesetcmds .. "\""
    makeidx_aux = "-e \"$makeindex=q/makeindex -s " .. indexstyle .. " %O %S/\""
    sandbox_aux = "set \"TEXINPUTS=../unpacked;%TEXINPUTS%;\" &&"
  else
    upretex_aux = "-usepretex=\'" .. typesetcmds .. "\'"
    makeidx_aux = "-e \'$makeindex=q/makeindex -s " .. indexstyle .. " %O %S/\'"
    sandbox_aux = "TEXINPUTS=\"../unpacked:$(kpsewhich -var-value=TEXINPUTS):\""
  end
  return run(dir, sandbox_aux .. " " .. cmd         .. " " ..
                  upretex_aux .. " " .. makeidx_aux .. " " .. file)
end
