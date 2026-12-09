scriptencoding utf-8

" ===============
" 自动判断
" ===============
" 单个英文词 / 短词组（如 give up）先查词典，其余走机器翻译
let g:translate_auto_dict = 1
" 认为「这是查词」的上限
" let g:translate_word_maxlen = 30
" let g:translate_word_maxwords = 3

" ===============
" 三类 provider
" ===============
" dict=词典(有道，免费)  translate=普通机翻(Google，免费)  ai=AI 翻译(DeepSeek，要钱)
let g:translate_dict_provider = 'youdao'
let g:translate_translate_provider = 'google'
let g:translate_ai_provider = 'deepseek'

" AI 要花钱：默认不参与自动流程。:TranslateAI 显式用；设成 1 才会进 ! 轮换
let g:translate_ai_in_rotation = 0

" ===============
" 显示
" ===============
" 原文行的前缀标记（设成 '' 就只靠高亮区分）
let g:translate_source_mark = '   │ '

" 弹窗刚打开多久内忽略「光标移动/进命令行」自动关闭（秒）。
" 视觉选区命令收尾时 Vim 会把光标挪回选区开头，不忽略就会秒关
let g:translate_close_grace = 0.25

" 高亮组都是 default link，想改直接 highlight 覆盖：
"   TranslateWord / TranslatePhone / TranslatePos / TranslateDef
"   TranslateTrans / TranslateSource / TranslateIndex / TranslateNote

" ===============
" 词典展示
" ===============
" 词典命中后，是否在下面附一行普通机翻
let g:translate_dict_with_translation = 1
" 最多显示几条释义；每条释义最多几行（超出打 …）
let g:translate_dict_max_senses = 6
let g:translate_dict_sense_lines = 4
" 是否附双语例句
let g:translate_dict_examples = 0

" ===============
" 语言
" ===============
let g:translate_source_lang = 'auto'
let g:translate_target_lang = 'zh-CN'
" 多句结果时是否在译文下方显示原文
let g:translate_show_source = 1

" ===============
" 替换
" ===============
" :TranslateReplace 一次最多替换多少行
let g:translate_replace_maxlines = 20

" ===============
" 弹窗
" ===============
let g:translate_width = 60
let g:translate_maxheight = 20

" ===============
" 网络 / 代理
" ===============
" 代理：curl 本来会自己读 https_proxy / all_proxy，这里设了就用 --proxy
" 支持 http:// socks4:// socks5:// socks5h://
" 你 coc-settings.json 里 translator.proxy 是 socks://127.0.0.1:1080，
" 需要时把这行打开对齐即可（curl 也认 socks:// ）
" let g:translate_proxy = 'socks5h://127.0.0.1:1080'

" Google 接口地址，可换成镜像 / 自建。认两种形态：
"   .../translate_a/single   (默认，按句分段，能对齐原文)
"   .../translate_a/t        (整段返回，例如 https://clients5.google.com/translate_a/t)
" let g:translate_google_url = 'https://translate.googleapis.com/translate_a/single'

" 有道 / DeepSeek 的地址也能换（自建反代之类）
" let g:translate_youdao_url = 'https://dict.youdao.com/jsonapi'
" let g:translate_youdao_voice = 'https://dict.youdao.com/dictvoice'
" let g:translate_deepseek_url = 'https://api.deepseek.com/chat/completions'

" Google 单次请求最大字符数，超长按句子边界切块
let g:translate_max_chars = 1200
let g:translate_timeout = 15

" DeepSeek：key 不要写在这里（本仓库会被 git 跟踪）。
" 查找顺序：g:translate_deepseek_key -> $DEEPSEEK_API_KEY -> 密钥文件
" 默认密钥文件：~/.config/vim-translate/deepseek.key（chmod 600）
" 详见 :help translate-deepseek-key
let g:translate_deepseek_model = 'deepseek-chat'

" ===============
" 发音
" ===============
" 1 = 英音，2 = 美音；播放器默认找 mpv，其次 ffplay
let g:translate_speech_accent = 2
" let g:translate_player = 'mpv --no-video --really-quiet'

" 本插件默认不带快捷键。要的话自己 map：
"   nmap <Leader>tt <Plug>(translate-sentence)
"   xmap <Leader>tt <Plug>(translate-selection)
"   nmap <Leader>tr <Plug>(translate-replace)
"   xmap <Leader>tr <Plug>(translate-replace)
"   nmap <Leader>ts <Plug>(translate-speak)
