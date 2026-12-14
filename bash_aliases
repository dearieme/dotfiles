# Global aliases, normally available on all machines
#
alias cp='cp -i'
alias du1='du -h --max-depth=1'
alias fuck='sudo $(history -p \!\!)'
alias grep='grep --color=auto'
alias l.='ls -A'
alias l10='ls -lt | head'
alias l='ls'
alias less='less -FRX'
alias ll.='ls -al'
alias ll='ls -l'
alias ls='ls --color=auto'
alias mv='mv -i'
alias rm='rm -i'

# Local aliases
#
[ -x /usr/bin/notify-send ] && alias tea='echo "notify-send -i dialog-information -t 0 \"Tea!\" \"Your tea is nicely brewed\"" | at now +4 minutes'
[ -x /usr/bin/ack-grep ]    && alias ack='ack-grep'
[ -x /usr/bin/tmux ]        && alias tmux='tmux -2'
[ -x /usr/bin/niri ]        && alias niri='niri-session'
[ -x /usr/bin/kitty ]       && alias s='kitten ssh'
[ -x /usr/local/bin/nvim ]  && alias nv='NVIM_APPNAME=nvim-pack nvim'

if [ -x /usr/bin/git ]; then
  alias gim='vim -O2 `git status -uall --short | awk '"'"'{print $2}'"'"'`'
  alias gtasks='git log -p -G "(FIXME|TODO)" origin/master.. | grep -E "FIXME|TODO" | sed -e "s/^+ \+//"'
fi

if [ -x /usr/bin/bw ]; then
  alias bwul='export BW_SESSION=`bw unlock --raw`; [[ x"${BW_SESSION}" != x"" ]]'
  alias vpno='bw get password "Oleeo VPN" | wl-copy --primary --paste-once; nmcli con --ask up scott.thomson_vxdev'
fi

if [ -x /usr/bin/reflector ]; then
  alias mirrors='sudo reflector --latest 20 --protocol http,https --country gb --sort rate --save /etc/pacman.d/mirrorlist'
fi

ping -q -w 1 bignasty > /dev/null 2>&1
[ $? -eq 0 ] && alias mntaud='sudo mount -t nfs -o vers=4,user bignasty:/volume1/music /media/music' && alias mntvid='sudo mount -t nfs -o vers=4,user bignasty:/volume1/video /media/video'

