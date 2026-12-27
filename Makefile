CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4843-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4843 demo
grafico:
	./bin/ara4843 grafico assets/grafico.svg
serve:
	./bin/ara4843 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4843 demo
	./bin/ara4843 grafico /tmp/ara4843-grafico.svg
	diff assets/grafico.svg /tmp/ara4843-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4843-bin
clean:
	rm -f bin/ara4843-bin
