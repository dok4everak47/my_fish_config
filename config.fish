if status is-interactive
			# Commands to run in interactive sessions can go here
			function y
					set tmp (mktemp -t "yazi-cwd.XXXXXX")
					yazi $argv --cwd-file="$tmp"
					if read -z cwd < "$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
						builtin cd -- "$cwd"
					end
					rm -f -- "$tmp"
			end

			set -gx EDITOR nvim
				set -gx VISUAL nvim


		# >>> mamba initialize >>>
		# !! Contents within this block are managed by 'mamba shell init' !!
		set -gx MAMBA_EXE "/home/dok4ever/miniforge3/bin/mamba"
		set -gx MAMBA_ROOT_PREFIX "/home/dok4ever/miniforge3"
		$MAMBA_EXE shell hook --shell fish --root-prefix $MAMBA_ROOT_PREFIX | source
		# <<< mamba initialize <<<

			abbr -a vi nvim


			# >>> conda initialize >>>
			# !! Contents within this block are managed by 'conda init' !!
			# if test -f /home/dok4ever/miniforge3/bin/conda
			#    	eval /home/dok4ever/miniforge3/bin/conda "shell.fish" "hook" $argv | source
			# else
			#    	if test -f "/home/dok4ever/miniforge3/etc/fish/conf.d/conda.fish"
			#        	. "/home/dok4ever/miniforge3/etc/fish/conf.d/conda.fish"
			#    	else
			#        	set -x PATH "/home/dok4ever/miniforge3/bin" $PATH
			#    	end
			# end
			# <<< conda initialize <<<

			function y
				set tmp (mktemp -t "yazi-cwd.XXXXXX")
				yazi $argv --cwd-file="$tmp"
				if read -z cwd < "$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
					builtin cd -- "$cwd"
				end
				rm -f -- "$tmp"
			end

			alias conda="mamba"

			fastfetch

			# 设置 fzf 默认命令
		set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'
		set -gx FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"

		# fzf 颜色主题
		set -gx FZF_DEFAULT_OPTS '--height 40% --layout=reverse --border --preview "bat --color=always {}"'

		# 使用 fd 替代 find
		if type -q fd
			set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'
			set -gx FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"
			set -gx FZF_ALT_C_COMMAND 'fd --type d --hidden --follow --exclude .git'
		end

			# fzf 键绑定
		fzf_configure_bindings --directory=\ct --git_log=\cg --git_status=\cs --processes=\cp --variables=\cv --history=\ch


		# fd 配置
	set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --follow --exclude .git'
	set -gx FZF_CTRL_T_COMMAND "$FZF_DEFAULT_COMMAND"
	set -gx FZF_ALT_C_COMMAND 'fd --type d --hidden --follow --exclude .git'

	# fd 别名
	alias find 'fd'
	alias fdfind 'fd'

	# 常用 fd 命令示例
	alias f. 'fd --type f'                    # 只查找文件
	alias fd. 'fd --type d'                   # 只查找目录
	alias fda 'fd --no-ignore'                # 包括忽略的文件
	alias fdh 'fd --hidden'                   # 包括隐藏文件


		# bat 配置
	set -gx BAT_THEME "TwoDark"  # 可选主题: GitHub, OneHalfDark, Solarized, 等
	set -gx BAT_STYLE "numbers,changes,header"

	# bat 别名
	alias cat 'bat'
	alias less 'bat'  # bat 有更好的语法高亮

	# 常用 bat 命令
	alias batp 'bat --paging=always'          # 总是分页
	alias batn 'bat --no-paging'              # 不分页
	alias batl 'bat --list-themes'            # 列出所有主题
	alias bats 'bat --style=plain'            # 简洁模式


		# ripgrep 配置
	set -gx RIPGREP_CONFIG_PATH "$HOME/.config/ripgreprc"

	# ripgrep 别名
	alias grep 'rg'
	alias rgf 'rg --files | rg'              # 在文件名中搜索

	# 常用 rg 命令
	alias rgi 'rg -i'                         # 忽略大小写
	alias rgh 'rg --hidden'                   # 搜索隐藏文件
	alias rgn 'rg --line-number'              # 显示行号
	alias rgc 'rg --color=always'             # 总是显示颜色
	alias rgu 'rg -uuu'                       # 搜索所有文件（包括忽略的）

		# tree 别名和配置
	alias tree 'tree -a -I ".git|node_modules|__pycache__|*.pyc"'

	# 常用 tree 命令
	alias tree1 'tree -L 1'                   # 只显示一层
	alias tree2 'tree -L 2'                   # 显示两层
	alias tree3 'tree -L 3'                   # 显示三层
	alias treed 'tree -d'                     # 只显示目录
	alias treef 'tree -f'                     # 显示完整路径
	alias treep 'tree -p'                     # 显示权限
	alias trees 'tree -s'                     # 显示文件大小

	# 增强 fzf 预览配置
	set -gx FZF_DEFAULT_OPTS "
	--height 40%
	--layout=reverse
	--border
	--preview-window=right:60%
	--color=fg:#d0d0d0,bg:#121212,hl:#5f87af
	--color=fg+:#d0d0d0,bg+:#262626,hl+:#5fd7ff
	--color=info:#afaf87,prompt:#d7005f,pointer:#af5fff
	--color=marker:#87ff00,spinner:#ff5f00,header:#87afaf
	"

	# 文件预览使用 bat
	set -gx FZF_CTRL_T_OPTS "--preview 'bat --style=numbers --color=always --line-range :500 {} 2>/dev/null || tree -C {} 2>/dev/null | head -200'"

	# 目录预览使用 tree
	set -gx FZF_ALT_C_OPTS "--preview 'tree -C {} | head -200'"

end

