PREFIX ?= /usr
DESTDIR ?=
SCHEMADIR ?= $(PREFIX)/share/glib-2.0/schemas

SCHEMA = io.furios.device.gschema.xml

.PHONY: all install uninstall

all:
	@echo "Run 'make install' to install the schema."

install:
	install -d "$(DESTDIR)$(SCHEMADIR)/"
	install -m 644 "$(SCHEMA)" "$(DESTDIR)$(SCHEMADIR)/"
ifeq ($(DESTDIR),)
	glib-compile-schemas "$(SCHEMADIR)"
endif

uninstall:
	rm -f "$(DESTDIR)$(SCHEMADIR)/$(SCHEMA)"
ifeq ($(DESTDIR),)
	glib-compile-schemas "$(SCHEMADIR)"
endif
