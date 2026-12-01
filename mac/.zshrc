alias sshcm="ssh -i /Users/namansethi/.ssh/naman-dev_key.pem naman@74.225.135.225"

alias cmpf="ssh -i /Users/namansethi/.ssh/naman-dev_key.pem \
-L 3000:localhost:3000 \
-L 8000:localhost:8000 \
-L 27017:localhost:27017 \
-L 8888:localhost:8888 \
-L 3500:localhost:3500 \
-L 6379:localhost:6379 \
naman@74.225.135.225"
alias gcb='git branch --show-current'

. "$HOME/.local/bin/env"
eval "$(starship init zsh)"
