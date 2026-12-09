PREFIX ?= $(HOME)/.local
BINDIR ?= $(PREFIX)/bin
TARGET := sbsh

.PHONY: all build install install-config uninstall clean

all: $(TARGET)

$(TARGET): Build.sh edit.c main.c sh.h eval.c exec.c expr.c funcs.c histrap.c jobs.c lalloc.c lex.c misc.c shf.c syn.c tree.c ulimit.c var.c
	TARGET_OS="$${TARGET_OS:-$$(uname -s)}" sh Build.sh -r
	mv -f mksh $(TARGET)

build: $(TARGET)

install: $(TARGET)
	install -d "$(DESTDIR)$(BINDIR)"
	install -m 755 $(TARGET) "$(DESTDIR)$(BINDIR)/$(TARGET)"
	@if [ -z "$(DESTDIR)" ] && [ ! -f "$(HOME)/.sbshrc" ]; then \
		install -m 644 dot.sbshrc "$(HOME)/.sbshrc"; \
		echo "Installed default config to $(HOME)/.sbshrc"; \
	fi

install-config:
	install -m 644 dot.sbshrc "$(HOME)/.sbshrc"

uninstall:
	rm -f "$(DESTDIR)$(BINDIR)/$(TARGET)"

clean:
	rm -f $(TARGET) mksh *.o Rebuild.sh test.sh
