-- Adds "Previous news" / "Next news" links at the bottom of each News post.
-- Built at render time from the posts/*/index.qmd files (category "News", sorted by date).

local function script_dir()
  local p = PANDOC_SCRIPT_FILE or ""
  return p:match("(.*[/\\])") or "./"
end

local function read_header(path)
  local f = io.open(path, "r")
  if not f then return nil end
  local txt = f:read("*a"); f:close()
  local yaml = txt:match("^%-%-%-\n(.-)\n%-%-%-")
  if not yaml then return nil end
  local title = yaml:match('\ntitle:%s*"(.-)"') or yaml:match("^title:%s*\"(.-)\"") or yaml:match("title:%s*([^\n]+)")
  local date = yaml:match("date:%s*([%d%-]+)")
  local cats = yaml:match("categories:%s*%[(.-)%]") or ""
  local is_news = (", " .. cats .. ","):match("[%[,]%s*News%s*,") ~= nil
  return { title = title, date = date, news = is_news }
end

function Pandoc(doc)
  local input = (quarto and quarto.doc and quarto.doc.input_file) or ""
  local here = input:match("([^/\\]+)[/\\]index%.qmd$")
  if not here then return doc end

  local dir = script_dir()
  local posts = {}
  for _, name in ipairs(pandoc.system.list_directory(dir)) do
    local h = read_header(dir .. name .. "/index.qmd")
    if h and h.news and h.date then
      h.folder = name
      table.insert(posts, h)
    end
  end
  table.sort(posts, function(a, b) return a.date > b.date end) -- newest first

  local i
  for k, p in ipairs(posts) do if p.folder == here then i = k end end
  if not i then return doc end

  local function link(p, label, cls)
    local inner = '<span class="news-nav-label">' .. label .. '</span><span class="news-nav-title">' .. (p.title or "") .. '</span>'
    return '<a class="' .. cls .. '" href="../' .. p.folder .. '/index.html">' .. inner .. '</a>'
  end
  local older = posts[i + 1]
  local newer = posts[i - 1]
  local html = '<nav class="news-nav">' ..
    (older and link(older, "← Previous news", "news-prev") or "<span></span>") ..
    (newer and link(newer, "Next news →", "news-next") or "<span></span>") ..
    '</nav>'
  table.insert(doc.blocks, pandoc.RawBlock("html", html))
  return doc
end
