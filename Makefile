CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3500-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3500 demo
grafico:
	./bin/ara3500 grafico assets/grafico.svg
serve:
	./bin/ara3500 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3500 demo
	./bin/ara3500 grafico /tmp/ara3500-grafico.svg
	diff assets/grafico.svg /tmp/ara3500-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3500-bin
clean:
	rm -f bin/ara3500-bin
