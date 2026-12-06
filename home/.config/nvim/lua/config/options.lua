local opt = vim.opt

opt.foldenable = false
opt.foldmethod = "manual"
opt.foldlevelstart = 99

opt.scrolloff = 2
opt.wrap = false
opt.signcolumn = "yes"
opt.number = true
opt.relativenumber = true
opt.colorcolumn = "80"

opt.splitright = true
opt.splitbelow = true

opt.ignorecase = true
opt.smartcase = true

opt.shiftwidth = 2
opt.softtabstop = 2
opt.tabstop = 2
opt.expandtab = false

opt.wildmode = "list:longest"
opt.wildignore = ".hg,.svn,*~,*.png,*.jpg,*.gif,*.min.js,*.swp,*.o,vendor,dist,_site"

opt.undofile = true
opt.vb = true
opt.listchars = "tab:^ ,nbsp:¬,extends:»,precedes:«,trail:•"

opt.diffopt:append({ "iwhite", "algorithm:histogram", "indent-heuristic" })
