specimen:
	@mkdir -p specimen/src/fonts
	cp 'fonts/webfonts/MetropolisSTM[wght].woff2' 'specimen/src/fonts/Metropolis[wght].woff2'
	cp 'fonts/webfonts/MetropolisSTM-Italic[wght].woff2' 'specimen/src/fonts/Metropolis-Italic[wght].woff2'
	cd specimen && bun install --frozen-lockfile && bun run build
	@echo "built specimen/_site/index.html"
