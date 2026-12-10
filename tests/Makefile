SHELL := bash
.ONESHELL:
.SHELLFLAGS := -eu -o pipefail -O globstar -c
.DELETE_ON_ERROR:
MAKEFLAGS += --warn-undefined-variables
MAKEFLAGS += --no-builtin-rules

.PHONY: clean default dryrun juliamono iosevka none


default: dryrun juliamono iosevka none

none: output/none.html expected_output/none.html
	diff expected_output/none.html expected_output/none.html

dryrun: output/dryrun.html expected_output/dryrun.html
	diff expected_output/dryrun.html output/dryrun.html

juliamono: output/juliamono.html expected_output/juliamono.html
	diff expected_output/juliamono.html output/juliamono.html

iosevka: output/iosevka.html expected_output/iosevka.html
	diff expected_output/iosevka.html output/iosevka.html

output/none.html: ../src input/none.html
	mkdir -p output
	cd input
	bash ../../src/make-subset-font-css.sh none.html none.html > ../output/none.html
	cd -

output/dryrun.html: ../src input/juliamono.html
	mkdir -p output
	cd input
	bash ../../src/make-subset-font-css.sh juliamono.html juliamono.html --dry-run > ../output/dryrun.html
	cd -

output/juliamono.html: ../src input/juliamono.html input/JuliaMono
	mkdir -p output
	cd input
	bash ../../src/make-subset-font-css.sh juliamono.html juliamono.html > ../output/juliamono.html
	cd -

output/iosevka.html: ../src input/iosevka.html input/Iosevka
	mkdir -p output
	cd input
	bash ../../src/make-subset-font-css.sh iosevka.html iosevka.html > ../output/iosevka.html
	cd -


clean:
	git clean -fdX


