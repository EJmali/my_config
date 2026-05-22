set t_Co=256
syntax on
colorscheme desert

set number "Numeros de linea
set cursorline "Resaltar la linea actual
set guioptions-=m "Quitar la barra de menu (en GVim)
set guioptions-=T "Quitar la barra de herramientas
set laststatus=2  "Muestra siempre las linea de estado

let &t_SI = "\e[6 q" "Cursor de barra al entrar en modo insertar
let &t_EI = "\e[2 q" "Cursor de bloque al salir del modo insertar

" ATAJOS DE TECLADO
let mapleder = " "
"Guardar con ctrl+s (En modo normal e insertar)
nnoremap <C-s> :w<CR>
inoremap <C-s> <Esc>:w<CR>a
	"Salir con ctrl+q (En modo normal e insertar)
nnoremap <C-q> :q<CR>
inoremap <C-q> <Esc>:q<CR>a
"Moverse entre ventanas divididas (ctrl h/j/k/l)
nnoremap <C-h> <C-w>h
nnoremap <C-h> <C-w>j
nnoremap <C-h> <C-w>k
nnoremap <C-h> <C-w>l
"Quitar el resaltado de busqueda con Leader + Enter
nnoremap <Leader><CR> :noh<CR>
"Identar el bloque de codigo en modo visual y mantener la seleccion
vnoremap < <gv
noremap > >gv
"Terminal empotrada (ctrl T)"
nnoremap <C-T> :botright split +terminal<CR>
inoremap <C-T> :botright split +terminal<CR>a
" Colocar la ñ en modo insertar
inoremap <C-h> ñ

