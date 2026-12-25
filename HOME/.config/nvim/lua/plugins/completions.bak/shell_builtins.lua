-- Bash shell builtin commands
local bash_builtins = {
  source   = "Execute commands from file in current shell",
  -- ["."]    = "Execute commands from file in current shell",
  eval     = "Concatenate arguments and execute as shell command",
  exec     = "Replace current shell or apply redirections",
  set      = "Set or unset shell options or positional parameters",
  shopt    = "Enable or disable Bash-specific shell options",
  alias    = "Define command alias",
  unalias  = "Remove command alias",
  read     = "Read a line from stdin into variable(s)",
  printf   = "Format and print data according to format specifiers",
  echo     = "Print arguments to stdout",
  exit     = "Exit the shell with status code",
  ["return"] = "Return from a function with exit status",
  shift    = "Shift positional parameters left",
  getopts  = "Parse short command-line options",
  trap     = "Run handler on specified signals",
  coproc   = "Run command asynchronously as a coprocess",
  jobs     = "List active jobs",
  fg       = "Bring job to foreground",
  bg       = "Resume job in background",
  wait     = "Wait for process/job completion",
  kill     = "Send signal to PID or job",
  disown   = "Remove job from shell job table",
  unset    = "Remove variable or function",
  declare  = "Declare variable with attributes (-i, -r, -a, -A, -x, -l, -u)",
  ["local"]  = "Declare variable local to current function scope",
  readonly = "Mark variable as read-only",
  export   = "Mark variable for export to child processes",
  ["let"]  = "Evaluate arithmetic expression",
}

local builtin_flags = {}

return {
  commands = bash_builtins,
  flags = builtin_flags,
}
