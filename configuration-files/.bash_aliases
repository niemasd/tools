# ls aliases
alias l='ls'
alias ll='ls -l'
alias lla='ll -a'
alias llh='ll -h'
alias llt='ll -t'

# alias for recursive case-insensitive grep
alias search='grep -i -r'

# update
alias update='sudo apt-get -y update ; sudo apt-get -y upgrade ; sudo apt-get -y autoremove; sudo apt-get autoclean ; sudo apt-get clean'

# prettify
alias pretty_json='python -m json.tool'
alias pretty_js='js-beautify'

# SSH aliases
alias cse='echo "Connecting to CSE (login.eng.ucsd.edu)..." ; ssh a1moshir@login.eng.ucsd.edu'
