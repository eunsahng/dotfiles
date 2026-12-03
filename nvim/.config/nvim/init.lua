vim.cmd('source ~/.config/.vim&nvimrc')

require("config.lazy")

require("lazy").setup({
	-- 🎨 테마 (Tokyo Night)
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd.colorscheme('tokyonight-night')
		end
	},

	-- 📂 파일 탐색기 (Neo-tree)
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons", "MunifTanjim/nui.nvim" }
	},

	-- 🔍 강력한 파일/텍스트 검색 (Telescope)
	{
		'nvim-telescope/telescope.nvim', tag = '0.1.8',
		dependencies = { 'nvim-lua/plenary.nvim' }
	},

	-- 🌳 코드 하이라이팅 및 구문 분석 (Treesitter)
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			-- configs를 빼고 메인 모듈을 바로 호출합니다.
			require("nvim-treesitter").setup({
				-- 주의: ensure_installed는 최신 버전에서 선택 사항이 되었습니다.
				-- 꼭 필요한 언어가 있다면 유지하시되, 에러가 나면 이 라인을 지우셔도 됩니다.
				ensure_installed = { "lua", "vim", "vimdoc", "query", "java", "html", "css", "javascript", "cpp", "python" }, 
				highlight = {
					enable = true, -- 코드 하이라이팅 활성화
				},
			})
		end
	},

	-- 괄호 자동 완성
	{ "windwp/nvim-autopairs", event = "InsertEnter", config = true },

	-- 하단 상태바 이쁘게 만들기
	{ "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" }, config = true },

	"neovim/nvim-lspconfig",
	"stevearc/quicker.nvim",
	"lewis6991/gitsigns.nvim",

	-- 📂 NERDTree (파일 탐색기)
	{
		"preservim/nerdtree",
		dependencies = { "ryanoasis/vim-devicons" }, -- 파일 아이콘 표시용
		cmd = { "NERDTreeToggle", "NERDTree" }, -- 메모리 절약을 위해 명령어를 쓸 때만 로드
	},

	-- 🏷️ Tagbar (코드 구조/함수 리스트 보기)
	{
		"preservim/tagbar",
		cmd = { "TagbarToggle" }, -- 명령어를 쓸 때만 로드
	},

	-- ⭐️ VS Code 스타일 자동완성 끝판왕 세팅
	{
		'Saghen/blink.cmp',
		version = '*', -- 최신 안정 버전 강제
		dependencies = {
			'rafamadriz/friendly-snippets', -- VS Code 스타일 스니펫 모음
			'nvim-tree/nvim-web-devicons',	 -- 메뉴 옆에 예쁜 아이콘 출력용
		},
		-- 상세 설정은 아래 2번 항목에서 별도로 분리하여 작성합니다.
		opts = {
			keymap = {
				preset = 'default',
				-- VS Code처럼 강제로 팝업창을 켜고 끌 때 사용 (Ctrl + Space)
				['<C-space>'] = { 'show', 'show_documentation', 'hide_documentation' },
				['<Tab>'] = { 'select_next', 'fallback' },
				['<S-Tab>'] = { 'select_prev', 'fallback' },
			},
			sources = {
				-- LSP 결과, 파일 경로(./), 스니펫, 현재 버퍼 단어를 모두 한 UI에 통합
				default = { 'lsp', 'path', 'snippets', 'buffer' },
			},
			completion = {
				-- 글자를 타이핑할 때 메뉴가 자동으로 팝업 (VS Code와 동일)
				autocomplete = { selection = 'preselect' },
				-- 메뉴 옆에 함수 설명/문서 창을 부드럽게 자동 팝업
				documentation = { auto_show = true, auto_show_delay_ms = 100 },
				-- 팝업 메뉴 배치 (왼쪽에 아이콘, 오른쪽에 텍스트)
				menu = {
					draw = {
						columns = { { "kind_icon", gap = 1 }, { "label", "kind" } },
					},
				},
			},
		},
	},

	-- <C-a>, <C-x> 순환 기능 확장
	{
		"monaqa/dial.nvim",
		keys = {
			{ "<C-a>", function() require("dial.map").manipulate("increment", "normal") end },
			{ "<C-x>", function() require("dial.map").manipulate("decrement", "normal") end },
			{ "g<C-a>", function() require("dial.map").manipulate("increment", "gnormal") end },
			{ "g<C-x>", function() require("dial.map").manipulate("decrement", "gnormal") end },
			{ "<C-a>", function() require("dial.map").manipulate("increment", "visual") end, mode = "v" },
			{ "<C-x>", function() require("dial.map").manipulate("decrement", "visual") end, mode = "v" },
		},
		config = function()
			local augend = require("dial.augend")
			require("dial.config").augends:register_group({
				default = {
					augend.integer.alias.decimal,
					augend.integer.alias.hex,
					augend.constant.alias.bool,	 -- true <-> false
					augend.constant.new({ elements = { "True", "False" } }), -- Python
					augend.constant.new({ elements = { "on", "off" } }),
					augend.constant.new({ elements = { "yes", "no" } }),
					augend.date.alias["%Y-%m-%d"],
					augend.semver.alias.semver,
				},
			})
		end,
	},

	-- glow(Markdown Viewer) Preview
	{
		"ellisonleao/glow.nvim",
		cmd = "Glow",
		keys = {
			{ "<leader>mp", "<cmd>Glow<cr>", desc = "Markdown Preview (Glow)" },
		},
		opts = {
			border = "rounded",
			width_ratio = 0.8,
			height_ratio = 0.8,
		},
	}
})




---------------------------------------
---             OPTIONS             ---
---------------------------------------
-- See `:h vim.o`
-- NOTE: You can change these options as you wish!
-- For more options, you can see `:h option-list`
-- To see documentation for an option, you can use `:h 'optionname'`, for example `:h 'number'`
-- (Note the single quotes)



vim.o.number = true -- Show line numbers in a column.

-- Show line numbers relative to where the cursor is.
-- Affects the 'number' option above, see `:h number_relativenumber`.
vim.o.relativenumber = true

-- Sync clipboard between OS and Neovim. Schedule the setting after `UIEnter` because it can
-- increase startup-time. Remove this option if you want your OS clipboard to remain independent.
-- See `:h 'clipboard'`
vim.api.nvim_create_autocmd('UIEnter', {
	callback = function()
		vim.o.clipboard = 'unnamedplus'
	end,
})

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.cursorline = true -- Highlight the line where the cursor is on.
vim.o.scrolloff = 10 -- Keep this many screen lines above/below the cursor.
vim.o.list = true -- Show <tab>s and spaces.

-- If performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s). See `:h 'confirm'`
vim.o.confirm = true

vim.g.have_nerd_font = true
vim.opt.inccommand = "nosplit" -- 입력 중 치환 결과를 실시간으로 본문에 반영




---------------------------------------
---             KEYMAPS             ---
---------------------------------------
-- See `:h vim.keymap.set()`, `:h mapping`, `:h keycodes`


-- Use <Esc> to exit terminal mode
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')

-- Map <A-j>, <A-k>, <A-h>, <A-l> to navigate between windows in any modes
vim.keymap.set({ 't', 'i' }, '<A-h>', '<C-\\><C-n><C-w>h')
vim.keymap.set({ 't', 'i' }, '<A-j>', '<C-\\><C-n><C-w>j')
vim.keymap.set({ 't', 'i' }, '<A-k>', '<C-\\><C-n><C-w>k')
vim.keymap.set({ 't', 'i' }, '<A-l>', '<C-\\><C-n><C-w>l')
vim.keymap.set({ 'n' }, '<A-h>', '<C-w>h')
vim.keymap.set({ 'n' }, '<A-j>', '<C-w>j')
vim.keymap.set({ 'n' }, '<A-k>', '<C-w>k')
vim.keymap.set({ 'n' }, '<A-l>', '<C-w>l')


-- 1. 마우스 드래그 시 줄 번호를 제외한 순수 텍스트만 Visual 모드로 선택
vim.opt.mouse = "a"
-- 2. Visual 모드에서 Ctrl+Shift+C로 시스템 클립보드(wl-copy) 복사
vim.keymap.set("v", "<C-S-c>", '"+y', { desc = "Copy clean text to system clipboard" })
-- 3. Normal / Visual / Insert 모드에서 Ctrl+Shift+V로 시스템 클립보드(wl-paste) 붙여넣기
vim.keymap.set({ "n", "v" }, "<C-S-v>", '"+p', { desc = "Paste from system clipboard" })
vim.keymap.set("i", "<C-S-v>", '<C-r>+', { desc = "Paste from system clipboard in insert mode" })





---------------------------------------
---  AUTOCOMMANDS (EVENT HANDLERS)  ---
---------------------------------------
-- See `:h lua-guide-autocommands`, `:h autocmd`, `:h nvim_create_autocmd()`


-- Highlight when yanking (copying) text.
-- Try it with `yap` in normal mode. See `:h vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
	desc = 'Highlight when yanking (copying) text',
	callback = function()
		vim.hl.on_yank()
	end,
})




---------------------------------------------
--- USER COMMANDS: DEFINE CUSTOM COMMANDS ---
---------------------------------------------
-- See `:h nvim_create_user_command()` and `:h user-commands`


-- Create a command `:GitBlameLine`: print the git blame for the current line
vim.api.nvim_create_user_command('GitBlameLine', function()
	local line_number = vim.fn.line('.') -- Get the current line number. See `:h line()`
	local filename = vim.api.nvim_buf_get_name(0)
	print(vim.system({ 'git', 'blame', '-L', line_number .. ',+1', filename }):wait().stdout)
end, { desc = 'Print the git blame for the current line' })


-- Create a command: `:RegEx`: same as `:s`. RegEx replace
vim.api.nvim_create_user_command(
	'RegEx',
	function(opts)
		-- 입력된 범위(예: %, '<,'>)와 인자들을 조합해 원래 s 명령어로 실행합니다.
		local range = opts.range == 0 and "" or (opts.line1 == opts.line2 and opts.line1 or opts.line1 .. "," .. opts.line2)
		-- 만약 %를 명시적으로 입력하지 않고 비주얼 모드도 아니라면 범위를 비워둡니다.
		if opts.range == 2 and opts.line1 == 1 and opts.line2 == vim.api.nvim_buf_line_count(0) then
			range = "%"
		end
		vim.cmd(range .. 's' .. opts.args)
	end,
	{ nargs = 1, range = true }
)


-- Neovim 시작 시 커스텀 도움말 태그 자동으로 갱신
local doc_path = vim.fn.expand('~/.config/nvim/doc')
if vim.fn.isdirectory(doc_path) == 1 then
	vim.cmd('helptags ' .. vim.fn.fnameescape(doc_path))
end




---------------------------------------
---             PLUGINS             ---
---------------------------------------
-- See `:h :packadd`, `:h vim.pack`



-- Add the "nohlsearch" package to automatically disable search highlighting after
-- 'updatetime' and when going to insert mode.
vim.cmd('packadd! nohlsearch')

require('quicker').setup {}
require('gitsigns').setup {}





---------------------------------------
---         붙여넣기용 공백         ---
---------------------------------------
-- `cat >> (이 파일 경로)`
-- 위 명령어 등을 통해 덧붙인 것들이 들어오는 곳



