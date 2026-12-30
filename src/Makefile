CC ?= gcc
PKG_CONFIG ?= pkg-config
WAYLAND_SCANNER ?= wayland-scanner
CFLAGS ?= -O2 -Wall -Wextra -Werror=implicit-function-declaration

BUILD_DIR := build
PROTOCOL_DIR := ../protocols
WAYLAND_PROTOCOLS_DIR ?= /usr/share/wayland-protocols
XDG_SHELL_XML := $(WAYLAND_PROTOCOLS_DIR)/stable/xdg-shell/xdg-shell.xml

GTK_CFLAGS := $(shell $(PKG_CONFIG) --cflags gtk+-3.0)
GTK_LIBS := $(shell $(PKG_CONFIG) --libs gtk+-3.0)
GIO_CFLAGS := $(shell $(PKG_CONFIG) --cflags gio-2.0)
GIO_LIBS := $(shell $(PKG_CONFIG) --libs gio-2.0)
GTK_WAYLAND_CFLAGS := $(shell $(PKG_CONFIG) --cflags gtk+-3.0 wayland-client)
GTK_WAYLAND_LIBS := $(shell $(PKG_CONFIG) --libs gtk+-3.0 wayland-client)
WALLPAPER_CFLAGS := $(shell $(PKG_CONFIG) --cflags wayland-client wayland-egl egl glesv2 mpv)
WALLPAPER_LIBS := $(shell $(PKG_CONFIG) --libs wayland-client wayland-egl egl glesv2 mpv)

BINARIES := \
	gleamd \
	cf-spotlight-ui \
	gleam-wallpaper-daemon \
	gleam-wallpaper-ui \
	gleam-glass-ui \
	gleam-store-ui \
	gleam-update-ui \
	gleam-webapps-ui \
	gleam-boot-ui \
	gleam-bench-ui \
	gleam-welcome-ui

PROTOCOLS := \
	$(BUILD_DIR)/cutefish-shell-v1-client-protocol.c \
	$(BUILD_DIR)/cutefish-surface-blur-v1-client-protocol.c \
	$(BUILD_DIR)/cutefish-window-hints-v1-client-protocol.c

.PHONY: all clean check
all: $(BINARIES)

$(BUILD_DIR):
	mkdir -p $@

$(BUILD_DIR)/%-client-protocol.h: $(PROTOCOL_DIR)/%.xml | $(BUILD_DIR)
	$(WAYLAND_SCANNER) client-header $< $@

$(BUILD_DIR)/%-client-protocol.c: $(PROTOCOL_DIR)/%.xml | $(BUILD_DIR)
	$(WAYLAND_SCANNER) private-code $< $@

$(BUILD_DIR)/xdg-shell-client-protocol.h: $(XDG_SHELL_XML) | $(BUILD_DIR)
	$(WAYLAND_SCANNER) client-header $< $@

$(BUILD_DIR)/xdg-shell-client-protocol.c: $(XDG_SHELL_XML) | $(BUILD_DIR)
	$(WAYLAND_SCANNER) private-code $< $@

gleamd: gleamd.c
	$(CC) $(CFLAGS) -o $@ $< $(GIO_CFLAGS) $(GIO_LIBS)

cf-spotlight-ui: cf-spotlight-ui.c $(BUILD_DIR)/cutefish-surface-blur-v1-client-protocol.c $(BUILD_DIR)/cutefish-window-hints-v1-client-protocol.c $(BUILD_DIR)/cutefish-surface-blur-v1-client-protocol.h $(BUILD_DIR)/cutefish-window-hints-v1-client-protocol.h
	$(CC) $(CFLAGS) -I$(BUILD_DIR) -o $@ $(filter %.c,$^) $(GTK_WAYLAND_CFLAGS) $(GTK_WAYLAND_LIBS) -lm

gleam-wallpaper-daemon: gleam-wallpaper-daemon.c $(BUILD_DIR)/xdg-shell-client-protocol.c $(BUILD_DIR)/cutefish-shell-v1-client-protocol.c $(BUILD_DIR)/xdg-shell-client-protocol.h $(BUILD_DIR)/cutefish-shell-v1-client-protocol.h
	$(CC) $(CFLAGS) -I$(BUILD_DIR) -o $@ $(filter %.c,$^) $(WALLPAPER_CFLAGS) $(WALLPAPER_LIBS)

gleam-wallpaper-ui: gleam-wallpaper-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS) -lm

gleam-glass-ui: gleam-glass-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS) -lm

gleam-store-ui: gleam-store-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS)

gleam-update-ui: gleam-update-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS)

gleam-webapps-ui: gleam-webapps-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS)

gleam-boot-ui: gleam-boot-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS)

gleam-bench-ui: gleam-bench-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS) -lm

gleam-welcome-ui: gleam-welcome-ui.c
	$(CC) $(CFLAGS) -o $@ $< $(GTK_CFLAGS) $(GTK_LIBS)

check: all
	@set -eu; for binary in $(BINARIES); do \
		test -x "$$binary"; \
		if ldd "$$binary" 2>&1 | grep -q "not found"; then \
			echo "Unresolved shared library in $$binary" >&2; \
			ldd "$$binary"; exit 1; \
		fi; \
	done
	@echo "All 11 native utilities compiled and linked successfully."

clean:
	rm -f $(BINARIES)
	rm -rf $(BUILD_DIR)
