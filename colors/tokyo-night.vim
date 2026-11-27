hi clear
if exists('syntax_on')
	syntax reset
endif
let g:colors_name='tokyo-night'

" GUI colors
let s:g_aqua='#73daca'
let s:g_blue='#7aa2f7'
let s:g_bubblegum='#f7768e'
let s:g_clay='#e0af68'
let s:g_gray='#2a2f45'
let s:g_icy='#b4f9f8'
let s:g_periwinkle='#a9b1d6'
let s:g_shadow='#1a1b26'
let s:g_sky='#7dcfff'
let s:g_space='#1e202e'
let s:g_surge='#2ac3de'
let s:g_tangerine='#ff9e64'
let s:g_twilight='#565f89'
let s:g_white='#c0caf5'
let s:g_willow='#9ece6a'
let s:g_wisteria='#bb9af7'

" term256 colors
let s:t_aqua=116
let s:t_blue=111
let s:t_bubblegum=211
let s:t_clay=180
let s:t_gray=236
let s:t_icy=159
let s:t_periwinkle=146
let s:t_shadow=234
let s:t_sky=117
let s:t_space=235
let s:t_surge=38
let s:t_tangerine=215
let s:t_twilight=60
let s:t_white=189
let s:t_willow=150
let s:t_wisteria=183

" 16-color fallback
if &t_Co<256
	let s:t_aqua=6
	let s:t_blue=4
	let s:t_bubblegum=9
	let s:t_clay=11
	let s:t_gray=8
	let s:t_icy=14
	let s:t_periwinkle=13
	let s:t_shadow=0
	let s:t_sky=11
	let s:t_space=8
	let s:t_surge=4
	let s:t_tangerine=3
	let s:t_twilight=7
	let s:t_white=15
	let s:t_willow=10
	let s:t_wisteria=5
endif

" This theme has both 'dark' and 'storm' styles
let s:style=get(g:,'tokyo_style','night')
if s:style=='storm'
	let s:g_background=s:g_space
	let s:t_background=s:t_space
	let s:g_visual=s:g_gray
	let s:t_visual=s:t_gray
" TODO light variant
"elseif s:style=='light'
else
	let s:g_background=s:g_shadow
	let s:t_background=s:t_shadow
	let s:g_visual=s:g_space
	let s:t_visual=s:t_space
endif

" Basic colors
exec 'hi TokyoAqua ctermfg='.s:t_aqua.' guifg='.s:g_aqua
exec 'hi TokyoBlue ctermfg='.s:t_blue.' guifg='.s:g_blue
exec 'hi TokyoBubblegum ctermfg='.s:t_bubblegum.' guifg='.s:g_bubblegum
exec 'hi TokyoClay ctermfg='.s:t_clay.' guifg='.s:g_clay
exec 'hi TokyoGray ctermfg='.s:t_gray.' guifg='.s:g_gray
exec 'hi TokyoIcy ctermfg='.s:t_icy.' guifg='.s:g_icy
exec 'hi TokyoPeriwinkle ctermfg='.s:t_periwinkle.' guifg='.s:g_periwinkle
exec 'hi TokyoShadow ctermfg='.s:t_shadow.' guifg='.s:g_shadow
exec 'hi TokyoSky ctermfg='.s:t_sky.' guifg='.s:g_sky
exec 'hi TokyoSpace ctermfg='.s:t_space.' guifg='.s:g_space
exec 'hi TokyoSurge ctermfg='.s:t_surge.' guifg='.s:g_surge
exec 'hi TokyoTangerine ctermfg='.s:t_tangerine.' guifg='.s:g_tangerine
exec 'hi TokyoTwilight ctermfg='.s:t_twilight.' guifg='.s:g_twilight
exec 'hi TokyoWhite ctermfg='.s:t_white.' guifg='.s:g_white
exec 'hi TokyoWillow ctermfg='.s:t_willow.' guifg='.s:g_willow
exec 'hi TokyoWisteria ctermfg='.s:t_wisteria.' guifg='.s:g_wisteria

exec 'hi ColorColumn cterm=NONE ctermfg='.s:t_background.' guifg='.s:g_background.' ctermbg='.s:t_periwinkle.' guibg='.s:g_periwinkle
exec 'hi Conceal cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg='.s:t_twilight.' guibg='.s:g_twilight
exec 'hi CursorColumn cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg='.s:t_twilight.' guibg='.s:g_twilight
exec 'hi CursorLine cterm=NONE ctermbg='.s:t_visual.' guibg='.s:g_visual
exec 'hi CursorLineNr cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg='.s:t_visual.' guibg='.s:g_visual
exec 'hi DiffAdd ctermfg=NONE guifg=NONE ctermbg='.s:t_background.' guibg='.s:g_background
exec 'hi DiffChange cterm=NONE ctermfg=NONE ctermbg='.s:t_background.' guibg='.s:g_background
exec 'hi DiffDelete ctermfg='.s:t_bubblegum.' guifg='.s:g_bubblegum.' ctermbg='.s:t_background.' guibg='.s:g_background
exec 'hi DiffText ctermfg=NONE guifg=NONE cterm=bold ctermbg='.s:t_twilight.' guibg='.s:g_twilight
exec 'hi ErrorMsg cterm=NONE ctermfg='.s:t_background.' guifg='.s:g_background.' ctermbg='.s:t_bubblegum.' guibg='.s:g_bubblegum
exec 'hi FoldColumn cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg='.s:t_twilight.' guibg='.s:g_twilight
exec 'hi Folded cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg='.s:t_visual.' guibg='.s:g_visual
exec 'hi MatchParen cterm=underline ctermbg='.s:t_background.' guibg='.s:g_background
exec 'hi PmenuSbar cterm=NONE ctermfg='.s:t_background.' guifg='.s:g_background.' ctermbg='.s:t_twilight.' guibg='.s:g_twilight
exec 'hi PmenuThumb cterm=NONE ctermfg='.s:t_background.' guifg='.s:g_background.' ctermbg='.s:t_periwinkle.' guibg='.s:g_periwinkle
exec 'hi Search cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg='.s:t_twilight.' guibg='.s:g_twilight
exec 'hi SpellBad cterm=underline ctermbg='.s:t_background.' guibg='.s:g_background
exec 'hi SpellCap cterm=underline ctermbg='.s:t_background.' guibg='.s:g_background
exec 'hi SpellLocal cterm=underline ctermbg='.s:t_background.' guibg='.s:g_background
exec 'hi SpellRare cterm=underline ctermbg='.s:t_background.' guibg='.s:g_background
exec 'hi StatusLine cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg='.s:t_twilight.' guibg='.s:g_twilight
exec 'hi StatusLineNC cterm=NONE ctermfg='.s:t_twilight.' guifg='.s:g_twilight.' ctermbg='.s:t_background.' guibg='.s:g_background
exec 'hi StatusLineTerm cterm=NONE ctermfg='.s:t_background.' guifg='.s:g_background.' ctermbg='.s:t_aqua.' guibg='.s:g_aqua
exec 'hi StatusLineTermNC cterm=NONE ctermfg='.s:t_background.' guifg='.s:g_background.' ctermbg='.s:t_blue.' guibg='.s:g_blue
exec 'hi TabLine cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg=NONE guibg=NONE'
exec 'hi TabLineFill cterm=NONE ctermfg='.s:t_twilight.' guifg='.s:g_twilight.' ctermbg=NONE guibg=NONE'
exec 'hi TabLineSel cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg='.s:t_twilight.' guibg='.s:g_twilight
exec 'hi ToolbarButton cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg='.s:t_twilight.' guibg='.s:g_twilight
exec 'hi ToolbarLine cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg=NONE guibg=NONE'
exec 'hi VertSplit cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg='.s:t_twilight.' guibg='.s:g_twilight
exec 'hi Visual cterm=NONE ctermfg=NONE guifg=NONE ctermbg='.s:t_visual.' guibg='.s:g_visual

" Putting Normal here
if exists('tokyo_transparent') && g:tokyo_transparent
	exec 'hi Normal cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg=NONE guibg=NONE'
else
	set background=dark
	exec 'hi Normal cterm=NONE ctermfg='.s:t_white.' guifg='.s:g_white.' ctermbg='.s:t_background.' guibg='.s:g_background
endif

hi! link Directory  TokyoSky
hi! link Ignore     TokyoTwilight
hi! link LineNr     TokyoTwilight
hi! link ModeMsg    TokyoPeriwinkle
hi! link MoreMsg    TokyoPeriwinkle
hi! link NonText    TokyoPeriwinkle
hi! link Pmenu      CursorLine
hi! link PmenuSel   TokyoBlue
hi! link Question   TokyoClay
hi! link SignColumn Normal
hi! link SpecialKey Comment
hi! link Title      TokyoPeriwinkle
hi! link WarningMsg TokyoTangerine
hi! link WildMenu   TokyoSky

" Syntax links
hi! link Added TokyoAqua
hi! link Boolean TokyoTangerine
hi! link Changed TokyoAqua
hi! link Comment TokyoTwilight
hi! link Character TokyoWillow
hi! link Conditional TokyoWisteria
hi! link Constant TokyoTangerine
hi! link Error TokyoBubblegum
hi! link Function TokyoBlue
hi! link Identifier TokyoBubblegum
hi! link Keyword TokyoWisteria
hi! link Macro TokyoBlue
hi! link Number TokyoTangerine
hi! link Operator TokyoAqua
hi! link PreProc TokyoAqua
hi! link Statement TokyoWisteria
hi! link Special TokyoWhite
hi! link String TokyoWillow
hi! link Todo TokyoClay
hi! link Type TokyoWisteria

" Per-language specifics
hi! link cppSTLnamespace TokyoSurge
hi! link diffAdded TokyoWillow
hi! link diffBDiffer TokyoTangerine
hi! link diffLine TokyoSky
hi! link diffRemoved TokyoBubblegum
hi! link diffSubname TokyoWhite
hi! link markdownCode TokyoSky
hi! link markdownH1 TokyoIcy
hi! link markdownH2 TokyoAqua
hi! link markdownH3 TokyoSky
hi! link gitcommitSummary TokyoBlue

" Plugin highlights
hi! link GitGutterAdd TokyoWillow
hi! link GitGutterChange TokyoTangerine
hi! link GitGutterDelete TokyoBubblegum

" Automatic reloading
augroup TokyoReload
	autocmd!
	autocmd OptionSet t_Co if exists('g:colors_name') && g:colors_name=='tokyo-night' | source <sfile> | endif
augroup END
