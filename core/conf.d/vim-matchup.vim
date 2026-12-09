let g:matchup_matchpref = {
\   'html': {'tagnameonly': 1},
\   'xml': {'tagnameonly': 1},
\   'vue': {'tagnameonly': 1}
\ }

" ===== 与 coc 的 snippet 插入冲突（上游 issue: andymass/vim-matchup#67）=====
" 现象：snippet 展开后光标乱、缓冲区留下错位文本（如 <script></script>script）。
" 这个 issue 里其实叠了两件事：
"   1) coc 的 coc#snippet#_select_mappings() 用 `:redir` 抓 `:smap`，被
"      TextChangedI 自动命令在 execute() 上下文里重入 → E930 → 会话中断。
"      这一半已在 core/conf.d/coc.vim 末尾覆盖该函数修掉了（日志里 E930 已消失）。
"   2) matchup 在**插入模式**的 CursorMovedI/TextChangedI 处理会在 snippet
"      插入过程中移动光标、触发事件，导致 snippet 的 $0 落错位置、文本错位。
"      这一半 coc 侧修不了，就是上游建议下面这个开关的原因。
"
" 所以：插入模式不做匹配高亮，普通/可视模式的配对高亮保留。
" 代价：插入模式下没有配对高亮；好处：补全/片段展开不再被干扰。
let g:matchup_matchparen_nomode = 'i'
"
" 上游提到的其他两个方案（已对比过，不需要）：
"   let g:matchup_matchparen_pumvisible = 0   " 补全菜单显示时不匹配
"   let g:matchup_matchparen_deferred = 1     " 默认值，只解决部分情况
" 若哪天想彻底回到「插入模式也高亮」，删掉上面那行，并注意 issue #67 可能复现。
