# export PS1='\n\e[1m\e[38;5;197m[\e[m\e[1;9m\e[38;5;240m_\e[m\e[3m\e[38;5;197mCROSH\e[m\e[1;9m\e[38;5;240m-\e[m\e[38;5;197mitsamus\e[m\e[1;9m\e[38;5;240m_\e[m\e[3m\e[38;5;21m\W\e[m\e[1;9m\e[38;5;240m_\e[m\e[1m\e[38;5;197m]\e[m\e[38;5;250m$ \e[m'
#
# export PS1='
# \e[3m
# \e[38;5;197m crs
# \e[m
# \e[3m
# \e[38;5;21m\W
# \e[m
# \e[38;5;250m 
#  \e[m
#  '

# export PS1='\n\e[3m\e[38;5;197mC.\e[m\e[3m\e[38;5;21m\W\e[m\e[38;5;21m$\e[m '

# set_custom_prompt() {
#   local red_dot blue_dir reset dir_name
#
#   # #ff5e5e = RGB(255, 94, 94)
#   red_dot="\[\033[38;2;255;94;94m\]"
#   # #6699cc = RGB(102, 153, 204)
#   blue_dir="\[\033[38;2;102;153;204m\]"
#   reset="\[\033[0m\]"
#
#   # Naam van de huidige map (zoals \W, maar dan als variabele)
#   if [[ "$PWD" == "$HOME" ]]; then
#     dir_name="~"
#   elif [[ "$PWD" == "/" ]]; then
#     dir_name="/"
#   else
#     dir_name="${PWD##*/}"
#   fi
#
#   if [ "$EUID" -ne 0 ]; then
#     # Normale gebruiker: rode punt + rode HOOFDLETTER map + >
#     PS1="${red_dot}. ${dir_name^^} >${reset} "
#   else
#     # Root gebruiker: rode punt + blauwe huidige map
#     PS1="${red_dot}.${blue_dir} ${dir_name}${reset} "
#   fi
# }
#
# PROMPT_COMMAND=set_custom_prompt
