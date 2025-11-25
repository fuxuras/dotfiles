if status is-interactive
    # Commands to run in interactive sessions can go here
    function fish_greeting
	    echo
	    fortune | lolcat -f
	    echo
    end
end
if not set -q SSH_AUTH_SOCK
    eval (ssh-agent -c) > /dev/null
    set -gx SSH_AUTH_SOCK $SSH_AUTH_SOCK
    set -gx SSH_AGENT_PID $SSH_AGENT_PID
end

alias fuckin="sudo"
alias fucking="sudo"
alias fuck="sudo"

alias vim="nvim"
alias vi="nvim"
