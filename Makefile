suites = toolchain rust python cmake autotools golang fortran ruby perl nodejs runtime ada tools makepkg libtool gettext keyring

.PHONY: all test $(suites) clean

all: test
	$(MAKE) clean

test: $(suites)

suite_log = @trap 'echo "::endgroup::"' EXIT; echo "::group::test: $@";

$(suites):
	$(suite_log) cd $@ && ./test.sh

clean:
	$(MAKE) -C autotools clean
