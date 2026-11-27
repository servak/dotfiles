#* -*- sh -*-
# Alias 設定
alias du='du -h'
alias df='df -h'
alias su='su -l'
# ls エイリアスはプラットフォーム固有設定で定義（ll / la / tree は下の eza ブロック）
alias vi='vim'
alias em='emacsclient -c'
alias v='vim'
alias ur='cd "$(git rev-parse --show-toplevel)"'
alias u='cd ..'
alias uu='cd ../..'
alias uuu='cd ../../..'
alias uuuu='cd ../../../..'
alias be='bundle exec'
alias less='less -gj10R'
alias reload='exec /bin/zsh -l'
alias kn='kubectl config set-context --current --namespace "$(kubectl get ns -o name | fzf -d/ --with-nth=2 | cut -d/ -f2)"'

# ll は eza（Mac / Linux 共通）。ファイル名の色は LS_COLORS（dir_colors）、それ以外の列は EZA_COLORS で灰色に抑える。
# 並びは古い順（新しいファイルが一番下、これまでの ls -ltr と同じ）
export EZA_COLORS='ur=38;5;245:uw=38;5;245:ux=38;5;245:ue=38;5;245:gr=38;5;245:gw=38;5;245:gx=38;5;245:tr=38;5;245:tw=38;5;245:tx=38;5;245:su=38;5;245:sf=38;5;245:xa=38;5;245:sn=38;5;252:sb=38;5;245:uu=38;5;245:un=38;5;245:gu=38;5;245:gn=38;5;245:da=38;5;245:lc=38;5;245:lm=38;5;245:hd=38;5;245:ga=38;2;127;191;127:gm=38;2;240;230;140:gd=38;2;208;113;111:gv=38;2;127;191;255:gt=38;2;180;160;230:gi=38;5;240'
alias ll="eza -lF --sort=modified --git --icons --time-style='+%Y-%m-%d %H:%M'"
alias la='ll -a'
alias tree='eza --tree --color=auto'
alias exa='eza --group-directories-first --color=auto'  # 別名で使用

# git / global pipe 系の短縮は zsh-abbr で定義（~/.zsh/modules/abbreviations.zsh）
