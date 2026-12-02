let s:bookmarks_file = '~/.vim/bookmarks'

function! s:OpenBookmarkFile() abort
  execute 'edit' fnameescape(s:bookmarks_file)
endfunction

function! s:OpenBookmark(cmd) abort
  let path = trim(getline('.'))
  if path == '' || path[0] == '#'
    return
  endif
  execute a:cmd fnameescape(path)
endfunction

function! s:SetupBookmarkBuffer() abort
  setlocal nobuflisted bufhidden=wipe
  nnoremap <buffer> <silent> <cr> :call <sid>OpenBookmark('edit')<cr>
  nnoremap <buffer> <silent> <s-cr> :call <sid>OpenBookmark('split')<cr>
  nnoremap <buffer> <silent> <leader>a :put =fnamemodify(expand('#:p'), ':~')<cr>
endfunction

function! s:SavePosition() abort
  let s:position = getcurpos()
endfunction

function! s:RestorePosition() abort
  if exists('s:position')
    call setpos('.', s:position)
  endif
endfunction

augroup bookmarks
  autocmd!
  execute 'autocmd BufRead,BufNewFile' s:bookmarks_file 'call <sid>SetupBookmarkBuffer()'
  execute 'autocmd BufWinLeave' s:bookmarks_file 'call <sid>SavePosition()'
  execute 'autocmd BufWinEnter' s:bookmarks_file 'call <sid>RestorePosition()'
augroup end

command! BookmarksOpen call s:OpenBookmarkFile()
