PS1="\nDir:\[\033[01;32m\]\W\n\[\033[01;35m\]command >> \[\033[00m\]"

# Sistema de Archivos
DOCUMENTOS=$HOME/storage/shared/Documents
DESCARGAS=$HOME/storage/shared/Download
MUSICAS=$HOME/storage/shared/Music

alias mdview="pandoc $MYFILE -f markdown -t html | lynx -stdin"

# Inicializar tmux de forma segura
if [ -z "$TMUX" ] && [ "$BACKGROUND_JOBS" != 1 ] && [[ $- == *i* ]]; then
	tmux attach-session -t main 2>/dev/null || tmux new-session -s main
fi
