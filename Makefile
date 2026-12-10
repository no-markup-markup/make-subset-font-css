SHELL := bash
.ONESHELL:
.SHELLFLAGS := -eu -o pipefail -O globstar -c
.DELETE_ON_ERROR:
MAKEFLAGS += --warn-undefined-variables
MAKEFLAGS += --no-builtin-rules

.PHONY: clean test install

bin: src/make-subset-font-css.sh
	mkdir -p bin
	cp src/make-subset-font-css.sh bin/make-subset-font-css
	chmod +x bin/make-subset-font-css

test: tests
	cd tests
	make
	cd -

clean:
	git clean -fdX

README.md: src/make-subset-font-css.sh
	echo '# make-subset-font-css' > README.md
	echo '```' >> README.md
	bash src/make-subset-font-css.sh --help >> README.md
	echo '```' >> README.md

install: test
	mkdir -p ~/bin
	cp bin/make-subset-font-css ~/bin/

