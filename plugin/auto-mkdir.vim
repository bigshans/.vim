"======================================================================
"
" auto-mkdir.vim - :Save 保存时自动创建不存在的父目录
"
"   :Save            写回当前文件（父目录不存在则自动创建）
"   :Save new/dir/x  另存为指定路径（同样自动创建目录）
"   :Save!           强制写入（相当于 :write!）
"
"======================================================================

if exists('g:loaded_auto_mkdir') || &cp
  finish
endif

let g:loaded_auto_mkdir = 1

command! -nargs=? -bang -complete=file Save call <SID>save(<bang>0, <q-args>)

" <leader>fw 保存（自动建目录），<leader>fW 另存为（预填当前目录）
if !get(g:, 'auto_mkdir_no_maps', 0)
  if empty(maparg('<leader>fw', 'n'))
    nnoremap <silent> <leader>fw :Save<CR>
  endif
  if empty(maparg('<leader>fW', 'n'))
    nnoremap <silent> <leader>fW :Save <C-r>=expand('%:p:h') . '/'<CR>
  endif
endif

"----------------------------------------------------------------------
" 如果目标文件所在目录不存在则递归创建；远程/特殊协议路径直接跳过
"----------------------------------------------------------------------
function! s:mkdir_p(file) abort
  " 跳过 scp://, fugitive://, oil://, term://, zipfile:// 等
  if a:file =~# '^\a[[:alnum:]+.-]*:' && a:file !~# '^[A-Za-z]:[\\/]'
    return
  endif
  let l:dir = fnamemodify(a:file, ':p:h')
  if empty(l:dir) || isdirectory(l:dir) || l:dir =~# '[*?]'
    return
  endif
  try
    call mkdir(l:dir, 'p')
  catch
    " 创建失败就让 write 自己报错，不额外打断
  endtry
endfunction

function! s:save(force, name) abort
  let l:name = empty(a:name) ? (empty(bufname('%')) ? '' : expand('%:p')) : a:name
  if empty(l:name)
    echohl ErrorMsg | echomsg 'E32: No file name' | echohl None
    return
  endif
  call s:mkdir_p(l:name)
  execute 'write' . (a:force ? '!' : '') . ' ' . fnameescape(l:name)
endfunction
