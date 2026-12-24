WANGC  ?= wangc
PREFIX ?= $(HOME)/.local/bin

.PHONY: all build install clean

all: build

build:
	$(WANGC) build --strip src/wlog.wg -o wlog

install: build
	mkdir -p $(PREFIX)
	cp wlog $(PREFIX)/wlog

clean:
	rm -f wlog
