alias emberssl='ember s --ssl --ssl-key ~/.tls/imtapps-active.key --ssl-cert ~/.tls/imtapps-active.crt'
alias mrssl="./manage.py dev runsslserver --key ~/.tls/imtapps-active.key --certificate ~/.tls/imtapps-active.crt"
alias dart_dev="dart run dart_dev"
alias ddevt="dart run dart_dev test"
wk_workiva_dir="$HOME/dev/go_workspace/src/github.com/Workiva"
wk_doc_plat_client_dir="$wk_workiva_dir/doc_plat_client"
wk_skaardb_dir="$wk_workiva_dir/skaardb"
wk_local_dir="$wk_workiva_dir/wk-local"

alias workiva='cd "$wk_workiva_dir"'
alias dpc='cd "$wk_doc_plat_client_dir"'
alias skaar='cd "$wk_skaardb_dir"'
alias wcontent="cd ~/dev/go_workspace/src/github.com/Workiva/wContent"
alias wtranslate="cd ~/dev/go_workspace/src/github.com/Workiva/wTranslate"
alias wcrdt="cd ~/dev/go_workspace/src/github.com/Workiva/wCRDT"
alias wklocal='cd "$wk_local_dir"'
alias gt="go test"
alias gpt="GO111MODULE=off gopherjs test -v --tags=jstest"
alias gptr='GO111MODULE=off gopherjs test -v --tags=jstest --run $1'
function twork() {
    if ! tmux has-session -t work 2>/dev/null; then
        tmux new-session -d -s work -n doc_plat_client -c "$wk_doc_plat_client_dir"
        tmux new-window -t work -n skaardb -c "$wk_skaardb_dir"
        tmux new-window -t work -n wk-local -c "$wk_local_dir"
        tmux select-window -t work:doc_plat_client
    fi

    tmux attach-session -t work
}
alias tls='tmux ls'
alias wk-local-config='nvim ~/.wk-local/user.build.json'
alias plans='cd ~/.cursor/plans'
alias rebuild='wk-local rebuild'

alias makeinitserve='make ready -j && make serve'
alias makebindserve='make bindings min=false local=true && make serve'
alias makeinitbindserve='make ready -j && make bindings min=false local=true && make serve'
