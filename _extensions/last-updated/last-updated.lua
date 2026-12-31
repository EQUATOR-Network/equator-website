return {
  ["last-updated"] = function()
    local date = pandoc.pipe("git",
      {"log", "-1", "--date=format:%d %B %Y", "--format=%cd", "--", quarto.doc.input_file}, "")
    date = date:gsub("%s+$", "")
    return pandoc.Str(date)
  end
}
