-- The generator is shared with vlm-raylib, expected next to this directory
execute("sh", "-c", "[ -d ../vlm-raylib ] || git clone -q --depth 1 https://github.com/valad47/vlm-raylib.git ../vlm-raylib")
local files = require("../vlm-raylib/generator")("raymath", "../vlm-raylib")

return {
    pkgname = "raymath",
    pkgver = 0.1,
    luau_files = files.luau_files,
    c_files = files.c_files,
    c_args = files.c_args,
}
