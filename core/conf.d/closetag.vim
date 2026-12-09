" html 的 '>' 自动闭合交给 coc-html（coc-settings.json 的 html.autoClosingTags）：
" 它走 LSP 的 doTagComplete + snippet 插入，不离开插入模式、单个 undo 块；
" 而本插件把 '>' 映射成「插入 + 退出插入模式 + normal 改整行」，两者都开会互相踩，
" 表现为重复标签（如 <script><script>script）。所以这里只保留 coc-html 不覆盖的类型：
" jsx/tsx（vim filetype 是 javascriptreact/typescriptreact）、vue，以及 xhtml/phtml。
"
" filenames like *.xml, *.html, *.xhtml, ...
" These are the file extensions where this plugin is enabled.
"
let g:closetag_filenames = '*.xhtml,*.phtml,*.vue,*.jsx,*.tsx'

" filenames like *.xml, *.xhtml, ...
" This will make the list of non-closing tags self-closing in the specified files.
"
let g:closetag_xhtml_filenames = '*.xhtml,*.jsx,*.tsx,*.vue'

" filetypes like xml, html, xhtml, ...
" These are the file types where this plugin is enabled.
"
let g:closetag_filetypes = 'xhtml,vue,javascriptreact,typescriptreact'

" filetypes like xml, xhtml, ...
" This will make the list of non-closing tags self-closing in the specified files.
"
let g:closetag_xhtml_filetypes = 'xhtml,javascriptreact,typescriptreact,vue'

" integer value [0|1]
" This will make the list of non-closing tags case-sensitive (e.g. `<Link>` will be closed while `<link>` won't.)
"
let g:closetag_emptyTags_caseSensitive = 1

" dict
" Disables auto-close if not in a "valid" region (based on filetype)
"
let g:closetag_regions = {
    \ 'typescript.tsx': 'jsxRegion,tsxRegion',
    \ 'javascript.jsx': 'jsxRegion',
    \ 'typescriptreact': 'jsxRegion,tsxRegion',
    \ 'javascriptreact': 'jsxRegion',
    \ 'vue': 'htmlTag,htmlTemplateBlock',
    \ }

" Shortcut for closing tags, default is '>'
"
let g:closetag_shortcut = '>'

" Add > at current position without closing the current tag, default is ''
"
let g:closetag_close_shortcut = '<leader>>'
