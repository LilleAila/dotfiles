-- TODO: package this properly as a plugin in the same repo as the rest

local keymap_opts = { noremap = true, silent = true }
local notes_dir = vim.fn.expand("~/devel/typst-roam/notes")

local function insert_typst_link(note_id)
	local link_target = string.format('#link("typst-roam://%s")', note_id)
	local full_snippet = link_target .. "[]"

	local win = vim.api.nvim_get_current_win()
	local buf = vim.api.nvim_get_current_buf()
	local pos = vim.api.nvim_win_get_cursor(win)
	local row = pos[1]
	local col = pos[2]
	local line = vim.api.nvim_get_current_line()

	local before = line:sub(1, col)
	local after = line:sub(col + 1)
	vim.api.nvim_set_current_line(before .. full_snippet .. after)

	local target_col = col + #link_target + 1
	vim.api.nvim_win_set_cursor(win, { row, target_col })

	if vim.bo[buf].modifiable then
		vim.defer_fn(function()
			if vim.api.nvim_win_is_valid(win) and vim.api.nvim_buf_is_valid(buf) then
				vim.api.nvim_set_current_win(win)
				vim.api.nvim_win_set_cursor(win, { row, target_col })
				vim.cmd.startinsert()
			end
		end, 50)
	end
end

local function typst_roam_picker(opts)
	local fzf = require("fzf-lua")
	local builtin = require("fzf-lua.previewer.builtin")
	opts = opts or {}

	local url_fn = function(query)
		return "http://127.0.0.1:8765/api/search/notes?q=" .. vim.uri_encode(query)
	end

	local function query_cmd(args)
		local query = args[1] or ""
		local url = url_fn(query)
		-- <title>\t<id>\t<file_path>
		local jq_expr = '.[] | "\\(.title)\\t\\u001b[38;5;242m\\(.id)\\u001b[0m\\t\\(.file_path)"'

		return string.format(
			"curl -sS --fail-with-body -G %s | jq -r %s",
			vim.fn.shellescape(url),
			vim.fn.shellescape(jq_expr)
		)
	end

	local function parse_line(line)
		local parts = vim.split(line or "", "\t", { plain = true })
		return {
			title = parts[1],
			id = parts[2],
			file_path = parts[3],
		}
	end

	local NotePreviewer = builtin.buffer_or_file:extend()

	function NotePreviewer:new(o, preview_opts, fzf_win) --
		NotePreviewer.super.new(self, o, preview_opts, fzf_win) --
		setmetatable(self, NotePreviewer)
		return self
	end

	function NotePreviewer:parse_entry(entry_str) --
		if not entry_str or entry_str == "" then
			return {}
		end
		local item = parse_line(entry_str)
		if not item.file_path or item.file_path == "" then
			return {}
		end
		return {
			path = vim.fs.joinpath(notes_dir, item.file_path),
			title = item.title,
		}
	end

	fzf.fzf_live(
		query_cmd,
		vim.tbl_extend("force", {
			prompt = "Typst-roam> ",
			query_delay = 50,
			winopts = {
				title = " Find note | <C-l> Insert link ",
				title_pos = "center",
			},
			previewer = NotePreviewer,
			fzf_opts = {
				["--delimiter"] = "\t",
				["--with-nth"] = "1,2",
			},
			actions = {
				["default"] = function(selected)
					if selected and not selected[1] then
						return
					end
					local item = parse_line(selected[1])
					if not item.file_path or item.file_path == "" then
						vim.notify("File path not found", vim.log.levels.WARN)
						return
					end
					local full_path = vim.fs.joinpath(notes_dir, item.file_path)
					vim.cmd.edit(vim.fn.fnameescape(full_path))
				end,
				["ctrl-l"] = function(selected)
					if selected and not selected[1] then
						return
					end
					local item = parse_line(selected[1])
					if not item.id or item.id == "" then
						vim.notify("Note ID not found", vim.log.levels.WARN)
						return
					end
					insert_typst_link(item.id)
				end,
			},
		}, opts)
	)
end

local function typst_roam_grep()
	require("fzf-lua").live_grep({
		prompt = "Typst Notes❯ ",
		cwd = notes_dir,
		cmd = "rg --column --line-number --no-heading --color=always --smart-case --max-columns=4096 --glob '*.typ' --glob '!_*' --glob '!**/_*' -e",
	})
end

local function typst_roam_new()
	local timestamp = os.date("%Y%m%dT%H%M%S")
	local template_path = vim.fs.joinpath(notes_dir, "_template.typ")
	local file_path = vim.fs.joinpath(notes_dir, timestamp .. ".typ")

	local template_lines = vim.fn.filereadable(template_path) == 1 and vim.fn.readfile(template_path) or nil
	if not template_lines then
		vim.notify("Template not found: " .. template_path, vim.log.levels.ERROR)
	end

	local content = table.concat(template_lines, "\n")
	content = content:gsub("{id}", timestamp, 1)
	content = content:gsub("{date}", os.date("%Y-%m-%d"), 1)

	vim.fn.writefile(vim.split(content, "\n", { plain = true }), file_path)
	vim.cmd.edit(vim.fn.fnameescape(file_path))

	local last_line = vim.api.nvim_buf_line_count(0)
	vim.api.nvim_win_set_cursor(0, { last_line, 0 })
end

local function is_valid_note_file(file_path)
	if not file_path or file_path == "" then
		return false
	end

	local abs_notes = vim.fs.normalize(vim.uv.fs_realpath(notes_dir) or notes_dir)
	local abs_file = vim.fs.normalize(vim.uv.fs_realpath(file_path) or file_path)

	local prefix = abs_notes:sub(-1) == "/" and abs_notes or (abs_notes .. "/")
	if abs_file:sub(1, #prefix) ~= prefix then
		return false
	end

	local basename = vim.fs.basename(abs_file)
	if basename:sub(1, 1) == "_" or not basename:match("%.typ$") then
		return false
	end

	return vim.fn.filereadable(abs_file) == 1
end

local function typst_roam_delete()
	local buf = vim.api.nvim_get_current_buf()
	if vim.bo[buf].buftype ~= "" then
		vim.notify("Active buffer is not a file buffer", vim.log.levels.WARN)
		return
	end

	local file_path = vim.api.nvim_buf_get_name(buf)
	if not is_valid_note_file(file_path) then
		vim.notify("Active buffer is not a valid note", vim.log.levels.WARN)
		return
	end

	local abs_notes = vim.fs.normalize(vim.uv.fs_realpath(notes_dir) or notes_dir)
	local abs_file = vim.fs.normalize(vim.uv.fs_realpath(file_path) or file_path)
	local rel_path = vim.fs.relpath(abs_notes, abs_file) or vim.fs.basename(file_path)
	local choice = vim.fn.confirm(string.format("Delete note '%s' permanently?", rel_path), "&Yes\n&No", 2)

	if choice ~= 1 then
		return
	end

	local ok, err = vim.uv.fs_unlink(file_path)
	if not ok then
		vim.notify("Failed to delete note: " .. tostring(err), vim.log.level.ERROR)
		return
	end

	vim.api.nvim_buf_delete(buf, { force = true })
	vim.notify("Deleted note: " .. rel_path, vim.log.levels.INFO)
end

local function extract_note_id(buf)
	local lines = vim.api.nvim_buf_get_lines(buf, 0, math.min(25, vim.api.nvim_buf_line_count(buf)), false)
	for _, line in ipairs(lines) do
		local id = line:match('^%s*id:%s*"([^"]+)"')
		if id and id ~= "" then
			return id
		end
	end
	return nil
end

local function typst_roam_open_browser()
	local buf = vim.api.nvim_get_current_buf()
	local file_path = vim.api.nvim_buf_get_name(buf)
	if not is_valid_note_file(file_path) then
		vim.notify("Active buffer is not a valid note", vim.log.levels.WARN)
		return
	end

	local id = extract_note_id(buf)
	if not id then
		vim.notify("Could not find note id in metadata", vim.log.levels.WARN)
		return
	end

	local url = string.format("http://127.0.0.1:5173/#/notes/%s", vim.uri_encode(id))
	vim.ui.open(url)
end

vim.keymap.set({ "n", "i" }, "<C-c>nf", typst_roam_picker, keymap_opts)
vim.keymap.set("n", "<C-c>ns", typst_roam_grep, keymap_opts)
vim.keymap.set("n", "<C-c>nn", typst_roam_new, keymap_opts)
vim.keymap.set("n", "<C-c>nd", typst_roam_delete, keymap_opts)
vim.keymap.set("n", "<C-c>no", typst_roam_open_browser, keymap_opts)
