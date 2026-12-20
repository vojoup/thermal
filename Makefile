# thermal
FLAVOUR ?= smoky

.PHONY: build preview check install install-copy slack ghostty rex tmux chrome vscode claude wallpaper all

all: check build preview

build:   ## regenerate every derived file from lua/thermal/palette.lua
	nvim -l scripts/build.lua

preview: ## regenerate preview/*.svg from the palette
	nvim -l scripts/preview.lua

wallpaper: ## generate wallpaper/*.png (4K; not committed) from the palette
	nvim -l scripts/wallpaper.lua

check:   ## assert every flavour still clears WCAG AA
	nvim -l scripts/contrast.lua

install: ## symlink ghostty, claude code and vscode themes (and the claude status line) into place; import them into rex
	nvim -l scripts/install.lua

install-copy:
	nvim -l scripts/install.lua --copy

slack:   ## print a slack string:  make slack FLAVOUR=void | pbcopy
	@cat slack/thermal-$(FLAVOUR).txt

ghostty: ## print a ghostty theme: make ghostty FLAVOUR=ash
	@cat ghostty/thermal-$(FLAVOUR)

rex:     ## print a rex theme: make rex FLAVOUR=void
	@cat rex/thermal-$(FLAVOUR)

tmux:    ## print the generated tmux plugin
	@cat thermal.tmux

chrome:  ## print a chrome theme manifest: make chrome FLAVOUR=void
	@cat chrome/thermal-$(FLAVOUR)/manifest.json

vscode:  ## print a vscode colour theme: make vscode FLAVOUR=ash
	@cat vscode/themes/thermal-$(FLAVOUR)-color-theme.json

claude:  ## print a claude code theme: make claude FLAVOUR=void
	@cat claude-code/thermal-$(FLAVOUR).json
