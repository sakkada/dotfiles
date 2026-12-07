:: This file must be encoded with latin1 codepage encoding
:: Somehow Clink/cmd loads this file in latin1 first time, but if cmd is called
:: from clink, it loads this file in utf-8, so we avoiding loading this part twice.

if not "%CLINK_NO_INIT_INFO%" == "" (goto no_info_fastfetch)

set _ZO_FZF_OPTS=--preview="string-pipeline \"{trim^|split:\\t:1..^|join: }\" {} | eza -lA --tree --icons --git --color=always --header --group-directories-first --level=2 --total-size" --bind=ctrl-z:ignore --bind=tab:down --bind=btab:up --exact --no-sort --cycle --keep-right --border=none --height=80%% --info=default --layout=reverse --tabstop=1 --exit-0 --style=minimal --scrollbar=°° --color=gutter:8,scrollbar:161

:no_info_fastfetch
