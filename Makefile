# KennyDE Preferences: make install works on any distro (PREFIX, DESTDIR as usual)
PREFIX ?= /usr
BINDIR ?= $(PREFIX)/bin
DESTDIR ?=

all:

install:
	install -Dm755 kennyde-preferences $(DESTDIR)$(BINDIR)/kennyde-preferences
	ln -sf kennyde-preferences $(DESTDIR)$(BINDIR)/desktop-preferences
	install -Dm644 kennyde-preferences.desktop $(DESTDIR)$(PREFIX)/share/applications/kennyde-preferences.desktop
	install -Dm644 icons/kennyde-preferences.svg $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps/kennyde-preferences.svg
	install -Dm644 VERSION $(DESTDIR)$(PREFIX)/share/kennyde/versions/kennyde-preferences

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/kennyde-preferences $(DESTDIR)$(BINDIR)/desktop-preferences
	rm -f $(DESTDIR)$(PREFIX)/share/applications/kennyde-preferences.desktop
	rm -f $(DESTDIR)$(PREFIX)/share/icons/hicolor/scalable/apps/kennyde-preferences.svg
	rm -f $(DESTDIR)$(PREFIX)/share/kennyde/versions/kennyde-preferences

.PHONY: all install uninstall
