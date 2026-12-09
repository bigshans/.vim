" mattn/emmet-vim —— 纯 vimscript 的 emmet 展开器
"
" 分工（两边都在，不冲突）：
"   coc-emmet      列表里给「展开预览」的补全建议（LSP 风格，靠选中）
"   emmet-vim      自己 Ctrl-Y 系列映射，按一个键把缩写展开成标签，不依赖 LSP/coc
"
" 用法（插入模式）：
"   div>p*2           光标停在缩写末尾，按 <C-y>, 展开
"   script            <C-y>,  →  <script></script>（括号、闭合都给你补）
"   放在已有内容上     可视模式选中后 <C-y>, 用缩写包裹选中的内容
"   <C-y>;            只展开「光标所在词」到词尾（比如行中间写了个 div，光标在 d 上）
"
" 其余同前缀键（都在 <C-y> 下，按了 `<C-y>` 后看 mini 提示或查 :h emmet-vim）：
"   <C-y>d / <C-y>D   向外/向内选中整个标签块
"   <C-y>n / <C-y>N   跳到下一个/上一个编辑点（$1 $2 ... 或空标签内）
"   <C-y>u            更新当前标签名（改 h1→h2 时连闭合标签一起改）
"   <C-y>k            删掉当前标签（保留内部内容）
"   <C-y>j            把标签拆成两行/合并回去
"   <C-y>/            注释/取消注释当前标签块
"   <C-y>a / <C-y>A   给链接生成 URL 表单 / 带摘要
"   <C-y>m            合并成一行
"   <C-y>i / <C-y>I   给 img 补尺寸 / 把图片转 base64
"
" 想换展开键：let g:user_emmet_leader_key = '<C-e>'（要放在 core/plugins.vim 里，
" 即插件加载之前）。或者直接映射 <Plug>：
"   imap <C-e> <Plug>(emmet-expand-abbr)

" install_global = 0，所以按 filetype 逐个装（buffer 级映射）
augroup user_emmet_install
    autocmd!
    autocmd FileType html,xhtml,phtml,vue,javascriptreact,typescriptreact,
                \css,scss,sass,less,stylus
                \ EmmetInstall
augroup END

" emmet 的缩进跟 vim 的 expandtab 走，这里不覆盖；如需强制可以设：
" let g:user_emmet_settings = {'indentation': '  '}
