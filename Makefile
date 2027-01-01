CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6141
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6141 demo
grafico:
	./bin/ara6141 grafico assets/grafico.svg
serve:
	./bin/ara6141 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6141 demo
	./bin/ara6141 grafico /tmp/ara6141-grafico.svg
	diff assets/grafico.svg /tmp/ara6141-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6141-bin
clean:
	rm -f bin/ara6141
