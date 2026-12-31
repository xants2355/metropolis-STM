specimen:
	@mkdir -p specimen/src/fonts
	rm -f specimen/src/fonts/*.woff2
	cp 'fonts/webfonts/MetropolisSTM[wght].woff2' 'specimen/src/fonts/MetropolisSTM[wght].woff2'
	cp 'fonts/webfonts/MetropolisSTM-Italic[wght].woff2' 'specimen/src/fonts/MetropolisSTM-Italic[wght].woff2'
	cd specimen && bun install --frozen-lockfile && bun run build
	@echo "built specimen/_site/index.html"
