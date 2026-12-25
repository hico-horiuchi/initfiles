PWD=$(shell pwd)

# https://gist.github.com/k16shikano/eb2929f13ed19c97188393d297be8432
COGNITIVE_RHYTHM_WRITING=k16shikano/eb2929f13ed19c97188393d297be8432
# https://gist.github.com/k16shikano/fd287c3133457c4fd8f5601d34aa817d
JAPANESE_TECH_WRITING=k16shikano/fd287c3133457c4fd8f5601d34aa817d

install:
	asdf plugin list | grep -q awscli || asdf plugin add awscli https://github.com/MetricMike/asdf-awscli.git
	asdf plugin list | grep -q gcloud || asdf plugin add gcloud https://github.com/jthegedus/asdf-gcloud.git
	asdf plugin list | grep -q golang || asdf plugin add golang https://github.com/asdf-community/asdf-golang.git
	asdf plugin list | grep -q nodejs || asdf plugin add nodejs https://github.com/asdf-vm/asdf-nodejs.git
	asdf plugin list | grep -q python || asdf plugin add python https://github.com/asdf-community/asdf-python.git
	asdf plugin list | grep -q ruby   || asdf plugin add ruby https://github.com/asdf-vm/asdf-ruby.git
	asdf plugin list | grep -q rust   || asdf plugin add rust https://github.com/asdf-community/asdf-rust.git

	ghq get github.com/b-ryan/powerline-shell
	cp $(PWD)/powerline-shell/k8s_namespace.py `ghq root`/github.com/b-ryan/powerline-shell/powerline_shell/segments/
	# patch `ghq root`/github.com/b-ryan/powerline-shell/powerline_shell/themes/default.py $(PWD)/powerline-shell/default_monterey.py.patch
	# patch `ghq root`/github.com/b-ryan/powerline-shell/powerline_shell/themes/default.py $(PWD)/powerline-shell/default_ventura.py.patch
	# cd `ghq root`/github.com/b-ryan/powerline-shell && ./setup.py build
	# cd `ghq root`/github.com/b-ryan/powerline-shell && ./setup.py install --user --prefix=

	ghq get github.com/hchbaw/auto-fu.zsh
	cd `ghq root`/github.com/hchbaw/auto-fu.zsh && git checkout pu

	ghq get github.com/justjanne/powerline-go
	# patch `ghq root`/github.com/justjanne/powerline-go/defaults.go $(PWD)/powerline-go/defaults_monterey.go.patch
	# patch `ghq root`/github.com/justjanne/powerline-go/defaults.go $(PWD)/powerline-go/defaults_ventura.go.patch
	grep -q "PS1=\$$'" `ghq root`/github.com/justjanne/powerline-go/defaults.go || \
		gsed -i -e "s|\`PS1=|\`PS1=$'\\\\n'|g" -e "s|\`PROMPT=|\`PROMPT=$'\\\\n'|g" `ghq root`/github.com/justjanne/powerline-go/defaults.go
	gsed -i 's|⎈ ||g' `ghq root`/github.com/justjanne/powerline-go/segment-kube.go
	# cd `ghq root`/github.com/justjanne/powerline-go && go build
	# mv `ghq root`/github.com/justjanne/powerline-go/powerline-go $(HOME)/.local/bin/

	ghq get github.com/skk-dev/dict
	mkdir -p $(HOME)/.local/share/yaskkserv2
	cd `ghq root`/github.com/skk-dev/dict && yaskkserv2_make_dictionary \
		--dictionary-filename=$(HOME)/.local/share/yaskkserv2/dictionary.yaskkserv2 \
		SKK-JISYO.L SKK-JISYO.jinmei SKK-JISYO.fullname SKK-JISYO.geo SKK-JISYO.propernoun SKK-JISYO.station
	cp skk/local.yaskkserv2.plist $(HOME)/Library/LaunchAgents/
	launchctl load -w $(HOME)/Library/LaunchAgents/local.yaskkserv2.plist || true

	ghq get github.com/cdalvaro/github-vscode-theme-iterm
	ghq get github.com/jimeh/tmux-themepack
	ghq get github.com/joshskidmore/zsh-fzf-history-search
	ghq get github.com/rupa/z
	ghq get github.com/scopatz/nanorc
	ghq get github.com/seebi/dircolors-solarized
	ghq get github.com/supercrabtree/k

	ghq get https://gist.github.com/$(COGNITIVE_RHYTHM_WRITING)
	ghq get https://gist.github.com/$(JAPANESE_TECH_WRITING)

	mkdir -p $(HOME)/.bundle
	mkdir -p $(HOME)/.claude/skills/cognitive-rhythm-writing
	mkdir -p $(HOME)/.claude/skills/herdr
	mkdir -p $(HOME)/.claude/skills/japanese-tech-writing
	mkdir -p $(HOME)/.config/gh
	mkdir -p $(HOME)/.config/gh-copilot
	mkdir -p $(HOME)/.config/herdr
	mkdir -p $(HOME)/.config/hunk
	mkdir -p $(HOME)/.config/pip
	mkdir -p $(HOME)/.config/powerline-shell
	mkdir -p $(HOME)/.config/sheprd
	mkdir -p $(HOME)/.config/uv
	mkdir -p $(HOME)/.copilot
	mkdir -p $(HOME)/.docker
	mkdir -p $(HOME)/.local/bin
	mkdir -p $(HOME)/Library/Application\ Support/Code/User/
	mkdir -p $(HOME)/Library/Application\ Support/lazygit
	mkdir -p $(HOME)/Library/Application\ Support/pypoetry
	mkdir -p $(HOME)/Library/Application\ Support/rtk

	ln -fns $(PWD)/asdf/asdfrc                       $(HOME)/.asdfrc
	ln -fns $(PWD)/asdf/default-cloud-sdk-components $(HOME)/.default-cloud-sdk-components
	ln -fns $(PWD)/asdf/default-gems                 $(HOME)/.default-gems
	ln -fns $(PWD)/asdf/default-npm-packages         $(HOME)/.default-npm-packages
	ln -fns $(PWD)/asdf/default-python-packages      $(HOME)/.default-python-packages
	ln -fns $(PWD)/bash/bashrc                       $(HOME)/.bashrc
	ln -fns $(PWD)/bash/inputrc                      $(HOME)/.inputrc
	ln -fns $(PWD)/bundler/config                    $(HOME)/.bundle/config
	ln -fns $(PWD)/claude/CLAUDE.md                  $(HOME)/.claude/CLAUDE.md
	ln -fns $(PWD)/claude/RTK.md                     $(HOME)/.claude/RTK.md
	ln -fns $(PWD)/claude/ponytail-active            $(HOME)/.claude/.ponytail-active
	ln -fns $(PWD)/claude/ponytail-band              $(HOME)/.claude/.ponytail-band
	ln -fns $(PWD)/claude/settings.json              $(HOME)/.claude/settings.json
	ln -fns $(PWD)/claude/statusline.sh              $(HOME)/.claude/statusline.sh
	ln -fns $(PWD)/docker/config.json                $(HOME)/.docker/config.json
	ln -fns $(PWD)/emacs/spacemacs                   $(HOME)/.spacemacs
	ln -fns $(PWD)/gem/gemrc                         $(HOME)/.gemrc
	ln -fns $(PWD)/git/gitconfig                     $(HOME)/.gitconfig
	ln -fns $(PWD)/git/gitignore                     $(HOME)/.gitignore
	ln -fns $(PWD)/git/templates                     $(HOME)/.git-templates
	ln -fns $(PWD)/github/gh_config.yml              $(HOME)/.config/gh/config.yml
	ln -fns $(PWD)/github/gh-copilot_config.yml      $(HOME)/.config/gh-copilot/config.yml
	ln -fns $(PWD)/github/copilot_config.json        $(HOME)/.copilot/config.json
	ln -fns $(PWD)/herdr/config.toml                 $(HOME)/.config/herdr/config.toml
	ln -fns $(PWD)/herdr/config-gpui.local.toml      $(HOME)/.config/sheprd/config-gpui.local.toml
	ln -fns $(PWD)/homebrew/Brewfile                 $(HOME)/.Brewfile
	ln -fns $(PWD)/hunk/config.toml                  $(HOME)/.config/hunk/config.toml
	ln -fns $(PWD)/lazygit/config.yml                $(HOME)/Library/Application\ Support/lazygit/config.yml
	ln -fns $(PWD)/nano/nanorc                       $(HOME)/.nanorc
	ln -fns $(PWD)/npm/npmrc                         $(HOME)/.npmrc
	ln -fns $(PWD)/pip/pip.conf                      $(HOME)/.config/pip/pip.conf
	ln -fns $(PWD)/poetry/config.toml                $(HOME)/Library/Application\ Support/pypoetry/config.toml
	ln -fns $(PWD)/powerline-shell/config.json       $(HOME)/.config/powerline-shell/config.json
	ln -fns $(PWD)/rtk/config.toml                   $(HOME)/Library/Application\ Support/rtk/config.toml
	ln -fns $(PWD)/skk/yaskkserv2.conf               $(HOME)/.local/share/yaskkserv2/yaskkserv2.conf
	ln -fns $(PWD)/tmux/tmux.conf                    $(HOME)/.tmux.conf
	ln -fns $(PWD)/uv/uv.toml                        $(HOME)/.config/uv/uv.toml
	ln -fns $(PWD)/visual-studio-code/settings.json  $(HOME)/Library/Application\ Support/Code/User/settings.json
	ln -fns $(PWD)/wakatime/wakatime.cfg             $(HOME)/.wakatime.cfg
	ln -fns $(PWD)/zsh/zshrc                         $(HOME)/.zshrc

	ln -fns `ghq root`/gist.github.com/$(COGNITIVE_RHYTHM_WRITING)/SKILL.md $(HOME)/.claude/skills/cognitive-rhythm-writing/SKILL.md
	ln -fns `ghq root`/gist.github.com/$(JAPANESE_TECH_WRITING)/SKILL.md    $(HOME)/.claude/skills/japanese-tech-writing/SKILL.md

	[ ! -e $(PWD)/zsh/zshrc.local.pre ]  || ln -fns $(PWD)/zsh/zshrc.local.pre  $(HOME)/.zshrc.local.pre
	[ ! -e $(PWD)/zsh/zshrc.local.post ] || ln -fns $(PWD)/zsh/zshrc.local.post $(HOME)/.zshrc.local.post

	# https://herdr.dev/ja/docs/agent-skill/
	herdr --skill > $(HOME)/.claude/skills/herdr/SKILL.md
	# https://herdr.dev/ja/docs/integrations/
	herdr integration install claude
	# https://github.com/jhochenbaum/herdr-hunk-diff
	herdr plugin install jhochenbaum/herdr-hunk-diff -y
	# https://github.com/kryptamine/herdr-auto-title
	herdr plugin install kryptamine/herdr-auto-title -y
	# https://github.com/plannotator/herdr-annotate
	herdr plugin install plannotator/herdr-annotate -y

	# https://gist.github.com/tombigel/d503800a282fcadbee14b537735d202c
	sudo cp macos/limit.max*.plist /Library/LaunchDaemons/
	sudo chown root:wheel /Library/LaunchDaemons/limit.max*.plist
	sudo chmod 644 /Library/LaunchDaemons/limit.max*.plist
	sudo launchctl load -w /Library/LaunchDaemons/limit.maxfiles.plist || true
	sudo launchctl load -w /Library/LaunchDaemons/limit.maxproc.plist || true
