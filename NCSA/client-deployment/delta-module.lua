-- Module file for the Delta HPC-GPT OpenCode AI coding agent CLI
local root = "/sw/external/opencode"
local version = "2.2.27"

help([[
Delta HPC-GPT OpenCode AI coding agent CLI

Usage:
  module load hpc-gpt/]] .. version .. [[

  hpc-gpt

Documentation: https://opencode.ai/docs
]])

whatis("Name: HPC-GPT opencode")
whatis("Version: " .. version)
whatis("Description: Delta HPC-GPT OpenCode AI coding agent CLI")
whatis("URL: https://opencode.ai")

prepend_path("PATH", pathJoin(root, "bin"))
setenv("OPENCODE_CONFIG", pathJoin(root, "delta-opencode.jsonc")) -- Set this to your own config file
setenv("OPENCODE_TUI_CONFIG", pathJoin(root, "tui.jsonc"))
setenv("NCSA_LLM_URL", "https://example.endpoint/v1") -- Set this to your own hosted model URL
setenv("HPCGPT_FEEDBACK_EMAIL", "feedback@example.edu") -- Set to site's feedback emailaddress
setenv("HPCGPT_FEEDBACK_FROM", "noreply@example.edu") -- Set to email you want feedback to be sent from
setenv("HPCGPT_USAGE_URL", "http://dt-hpcgpt:8005") -- Address to send usage stats to; Should be where your usage-stats server is running
setenv("HPCGPT_VERSION", version) -- Module/OpenCode version reported with usage stats

-- Pick a free port and configure the OpenCode service (execute cmd is eval'd by the shell).
execute{
  cmd = [[port=$(/sw/rh9.4/python/miniforge3/bin/python -c 'import socket; s=socket.socket(); s.bind(("", 0)); print(s.getsockname()[1]); s.close()') && opencode service set port "$port" && echo "OpenCode service port: $port"]],
  modeA = {"load"},
}

if (mode() == "load") then
  -- LmodMsgRaw avoids LmodMessage's line-wrapping ("Fill"), which distorts ASCII art.
  -- Use explicit per-line strings so Lua indentation is not included in the output.
  local banner = table.concat({
    " ____      _ _          _____                     _     ",
    "|    \\ ___| | |_ ___   |  |  |___ ___ ___ ___ ___| |_    ",
    "|  |  | -_| |  _| .'|  |     | . |  _|___| . | . |  _|   ",
    "|____/|___|_|_| |__,|  |__|__|  _|___|   |_  |  _|_|     ",
    "                             |_|         |___|_|         ",
    "       use `hpc-gpt` to get started chatting",
    "",
  }, "\n")
  LmodMsgRaw(banner)
end
