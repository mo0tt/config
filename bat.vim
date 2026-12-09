" bat.vim: the colors bat uses by default (its "Monokai Extended" theme),
" for nvim/vim with 'termguicolors'.
"
" The background is never painted: the terminal's own background shows
" through, as it does under bat. Only UI that needs a fill (selection,
" popups, status line, the 'colorcolumn' marker) gets one.
"
" Token colors were read from bat's own output (bat 0.26, truecolor):
"   pink    keywords, operators, #include/#define, static/const
"   cyan    built-in types, library calls
"   green   names being defined: functions, macros, types
"   orange  function parameters
"   purple  numbers, NULL/true, escapes like \n
"   yellow  strings and characters
"   gray    comments
" Tree-sitter (nvim) can tell definitions, calls and parameters apart; the
" regex syntax files fall back to the standard groups below.

highlight clear
if exists('syntax_on')
  syntax reset
endif
set background=dark
let g:colors_name = 'bat'

let s:fg        = '#f8f8f2'
let s:comment   = '#75715e'
let s:pink      = '#f92672'
let s:cyan      = '#66d9ef'
let s:green     = '#a6e22e'
let s:orange    = '#fd971f'
let s:purple    = '#be84ff'
let s:yellow    = '#e6db74'
" UI shades, chosen to sit on a dark terminal background (~#1d1f21).
let s:dim       = '#4e4d45'
let s:line      = '#2f302a'
let s:fill      = '#3e3d32'
let s:selection = '#49483e'
let s:ink       = '#1d1f21'

" s:hi(group, fg, bg, attr [, sp])
function! s:hi(group, fg, bg, attr, ...) abort
  let l:sp = a:0 ? ' guisp=' . a:1 : ''
  execute 'highlight' a:group 'guifg=' . a:fg 'guibg=' . a:bg 'gui=' . a:attr
        \ 'ctermfg=NONE ctermbg=NONE cterm=' . a:attr . l:sp
endfunction

" --- Editor UI -------------------------------------------------------------
call s:hi('Normal',       s:fg,      'NONE',      'NONE')
call s:hi('NormalNC',     s:fg,      'NONE',      'NONE')
call s:hi('NormalFloat',  s:fg,      s:fill,      'NONE')
call s:hi('FloatBorder',  s:comment, s:fill,      'NONE')
call s:hi('Cursor',       s:ink,     s:fg,        'NONE')
call s:hi('Visual',       'NONE',    s:selection, 'NONE')
call s:hi('CursorLine',   'NONE',    s:line,      'NONE')
call s:hi('CursorColumn', 'NONE',    s:line,      'NONE')
call s:hi('ColorColumn',  'NONE',    s:line,      'NONE')
call s:hi('LineNr',       s:comment, 'NONE',      'NONE')
call s:hi('CursorLineNr', s:fg,      'NONE',      'bold')
call s:hi('SignColumn',   'NONE',    'NONE',      'NONE')
call s:hi('FoldColumn',   s:comment, 'NONE',      'NONE')
call s:hi('Folded',       s:comment, 'NONE',      'italic')
call s:hi('VertSplit',    s:selection, 'NONE',    'NONE')
call s:hi('WinSeparator', s:selection, 'NONE',    'NONE')
call s:hi('StatusLine',   s:fg,      s:selection, 'bold')
call s:hi('StatusLineNC', s:comment, s:line,      'NONE')
call s:hi('TabLine',      s:comment, s:line,      'NONE')
call s:hi('TabLineFill',  'NONE',    'NONE',      'NONE')
call s:hi('TabLineSel',   s:fg,      s:selection, 'bold')
call s:hi('Pmenu',        s:fg,      s:fill,      'NONE')
call s:hi('PmenuSel',     s:ink,     s:cyan,      'bold')
call s:hi('PmenuSbar',    'NONE',    s:fill,      'NONE')
call s:hi('PmenuThumb',   'NONE',    s:comment,   'NONE')
call s:hi('Search',       s:ink,     s:yellow,    'NONE')
call s:hi('IncSearch',    s:ink,     s:orange,    'NONE')
call s:hi('CurSearch',    s:ink,     s:orange,    'NONE')
call s:hi('Substitute',   s:ink,     s:pink,      'NONE')
call s:hi('MatchParen',   s:pink,    'NONE',      'bold,underline')
call s:hi('NonText',      s:dim,     'NONE',      'NONE')
call s:hi('EndOfBuffer',  s:dim,     'NONE',      'NONE')
call s:hi('Whitespace',   s:dim,     'NONE',      'NONE')
call s:hi('SpecialKey',   s:dim,     'NONE',      'NONE')
call s:hi('Directory',    s:cyan,    'NONE',      'NONE')
call s:hi('Title',        s:green,   'NONE',      'bold')
call s:hi('ErrorMsg',     s:pink,    'NONE',      'bold')
call s:hi('WarningMsg',   s:orange,  'NONE',      'NONE')
call s:hi('ModeMsg',      s:fg,      'NONE',      'bold')
call s:hi('MoreMsg',      s:green,   'NONE',      'NONE')
call s:hi('Question',     s:green,   'NONE',      'NONE')
call s:hi('WildMenu',     s:ink,     s:cyan,      'NONE')
call s:hi('QuickFixLine', 'NONE',    s:selection, 'NONE')
call s:hi('SpellBad',     'NONE',    'NONE',      'undercurl', s:pink)
call s:hi('SpellCap',     'NONE',    'NONE',      'undercurl', s:cyan)
call s:hi('SpellRare',    'NONE',    'NONE',      'undercurl', s:purple)
call s:hi('SpellLocal',   'NONE',    'NONE',      'undercurl', s:orange)
call s:hi('DiffAdd',      'NONE',    '#2e3a1f',   'NONE')
call s:hi('DiffChange',   'NONE',    '#2a3036',   'NONE')
call s:hi('DiffDelete',   s:pink,    'NONE',      'NONE')
call s:hi('DiffText',     'NONE',    '#3c4c5c',   'bold')

" --- Standard syntax groups (regex syntax: Go, C++, Java, PHP, shell...) ----
call s:hi('Comment',      s:comment, 'NONE',      'NONE')
call s:hi('Constant',     s:purple,  'NONE',      'NONE')
call s:hi('String',       s:yellow,  'NONE',      'NONE')
call s:hi('Character',    s:yellow,  'NONE',      'NONE')
call s:hi('Number',       s:purple,  'NONE',      'NONE')
call s:hi('Boolean',      s:purple,  'NONE',      'NONE')
call s:hi('Float',        s:purple,  'NONE',      'NONE')
call s:hi('Identifier',   s:fg,      'NONE',      'NONE')
call s:hi('Function',     s:green,   'NONE',      'NONE')
call s:hi('Statement',    s:pink,    'NONE',      'NONE')
call s:hi('Conditional',  s:pink,    'NONE',      'NONE')
call s:hi('Repeat',       s:pink,    'NONE',      'NONE')
call s:hi('Label',        s:pink,    'NONE',      'NONE')
call s:hi('Operator',     s:pink,    'NONE',      'NONE')
call s:hi('Keyword',      s:pink,    'NONE',      'NONE')
call s:hi('Exception',    s:pink,    'NONE',      'NONE')
call s:hi('PreProc',      s:pink,    'NONE',      'NONE')
call s:hi('Include',      s:pink,    'NONE',      'NONE')
call s:hi('Define',       s:pink,    'NONE',      'NONE')
call s:hi('Macro',        s:pink,    'NONE',      'NONE')
call s:hi('PreCondit',    s:pink,    'NONE',      'NONE')
call s:hi('Type',         s:cyan,    'NONE',      'NONE')
call s:hi('StorageClass', s:pink,    'NONE',      'NONE')
call s:hi('Structure',    s:cyan,    'NONE',      'NONE')
call s:hi('Typedef',      s:cyan,    'NONE',      'NONE')
call s:hi('Special',      s:purple,  'NONE',      'NONE')
call s:hi('SpecialChar',  s:purple,  'NONE',      'NONE')
call s:hi('Tag',          s:pink,    'NONE',      'NONE')
call s:hi('Delimiter',    s:fg,      'NONE',      'NONE')
call s:hi('SpecialComment', s:comment, 'NONE',    'NONE')
call s:hi('Debug',        s:orange,  'NONE',      'NONE')
call s:hi('Underlined',   'NONE',    'NONE',      'underline')
call s:hi('Error',        s:pink,    'NONE',      'bold,underline')
call s:hi('Todo',         s:yellow,  'NONE',      'bold')

" vim-go
call s:hi('goReceiverVar',  s:orange, 'NONE',     'NONE')
call s:hi('goParamName',    s:orange, 'NONE',     'NONE')
call s:hi('goReceiverType', s:green,  'NONE',     'NONE')
call s:hi('goFunctionCall', s:cyan,   'NONE',     'NONE')
call s:hi('goVarDefs',      s:fg,     'NONE',     'NONE')
call s:hi('goVarAssign',    s:fg,     'NONE',     'NONE')
call s:hi('goBuiltins',     s:cyan,   'NONE',     'NONE')

" --- nvim: tree-sitter captures and diagnostics ------------------------------
if has('nvim')
  call s:hi('@comment',                  s:comment, 'NONE', 'NONE')
  call s:hi('@keyword',                  s:pink,    'NONE', 'NONE')
  call s:hi('@keyword.type',             s:cyan,    'NONE', 'NONE')
  call s:hi('@keyword.function',         s:cyan,    'NONE', 'NONE')
  call s:hi('@operator',                 s:pink,    'NONE', 'NONE')
  call s:hi('@type',                     s:green,   'NONE', 'NONE')
  call s:hi('@type.builtin',             s:cyan,    'NONE', 'NONE')
  call s:hi('@type.definition',          s:green,   'NONE', 'NONE')
  call s:hi('@function',                 s:green,   'NONE', 'NONE')
  call s:hi('@function.call',            s:cyan,    'NONE', 'NONE')
  call s:hi('@function.builtin',         s:cyan,    'NONE', 'NONE')
  call s:hi('@function.macro',           s:green,   'NONE', 'NONE')
  call s:hi('@function.method',          s:green,   'NONE', 'NONE')
  call s:hi('@function.method.call',     s:cyan,    'NONE', 'NONE')
  call s:hi('@constructor',              s:cyan,    'NONE', 'NONE')
  " No color of its own: the identifier inside a pointer parameter (*head)
  " is captured as @variable too, and must not hide @variable.parameter.
  call s:hi('@variable',                 'NONE',    'NONE', 'NONE')
  call s:hi('@variable.parameter',       s:orange,  'NONE', 'NONE')
  call s:hi('@variable.builtin',         s:purple,  'NONE', 'NONE')
  call s:hi('@variable.member',          s:fg,      'NONE', 'NONE')
  call s:hi('@property',                 s:fg,      'NONE', 'NONE')
  " Like bat: enum values and macros in use stay plain; NULL/true are purple.
  call s:hi('@constant',                 'NONE',    'NONE', 'NONE')
  call s:hi('@constant.builtin',         s:purple,  'NONE', 'NONE')
  call s:hi('@constant.macro',           s:green,   'NONE', 'NONE')
  call s:hi('@module',                   s:fg,      'NONE', 'NONE')
  call s:hi('@label',                    s:pink,    'NONE', 'NONE')
  call s:hi('@attribute',                s:green,   'NONE', 'NONE')
  call s:hi('@string',                   s:yellow,  'NONE', 'NONE')
  call s:hi('@string.escape',            s:purple,  'NONE', 'NONE')
  call s:hi('@string.special',           s:purple,  'NONE', 'NONE')
  call s:hi('@character',                s:yellow,  'NONE', 'NONE')
  call s:hi('@character.special',        s:purple,  'NONE', 'NONE')
  call s:hi('@number',                   s:purple,  'NONE', 'NONE')
  call s:hi('@number.float',             s:purple,  'NONE', 'NONE')
  call s:hi('@boolean',                  s:purple,  'NONE', 'NONE')
  call s:hi('@punctuation',              s:fg,      'NONE', 'NONE')
  call s:hi('@punctuation.special',      s:pink,    'NONE', 'NONE')
  call s:hi('@tag',                      s:pink,    'NONE', 'NONE')
  call s:hi('@tag.attribute',            s:green,   'NONE', 'NONE')
  call s:hi('@tag.delimiter',            s:fg,      'NONE', 'NONE')
  " Markdown, help files
  call s:hi('@markup.heading',           s:green,   'NONE', 'bold')
  call s:hi('@markup.strong',            'NONE',    'NONE', 'bold')
  call s:hi('@markup.italic',            'NONE',    'NONE', 'italic')
  call s:hi('@markup.strikethrough',     'NONE',    'NONE', 'strikethrough')
  call s:hi('@markup.link',              s:cyan,    'NONE', 'NONE')
  call s:hi('@markup.link.url',          s:cyan,    'NONE', 'underline')
  call s:hi('@markup.raw',               s:yellow,  'NONE', 'NONE')
  call s:hi('@markup.list',              s:pink,    'NONE', 'NONE')
  call s:hi('@markup.quote',             s:comment, 'NONE', 'italic')
  " Diagnostics (LSP)
  call s:hi('DiagnosticError',           s:pink,    'NONE', 'NONE')
  call s:hi('DiagnosticWarn',            s:orange,  'NONE', 'NONE')
  call s:hi('DiagnosticInfo',            s:cyan,    'NONE', 'NONE')
  call s:hi('DiagnosticHint',            s:green,   'NONE', 'NONE')
  call s:hi('DiagnosticOk',              s:green,   'NONE', 'NONE')
  call s:hi('DiagnosticUnderlineError',  'NONE',    'NONE', 'undercurl', s:pink)
  call s:hi('DiagnosticUnderlineWarn',   'NONE',    'NONE', 'undercurl', s:orange)
  call s:hi('DiagnosticUnderlineInfo',   'NONE',    'NONE', 'undercurl', s:cyan)
  call s:hi('DiagnosticUnderlineHint',   'NONE',    'NONE', 'undercurl', s:green)
endif
