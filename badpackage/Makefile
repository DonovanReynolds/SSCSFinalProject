MKFILE_PATH := $(abspath $(CURDIR))

CONFIG_PATH := $(subst output/build/testpackage-1.0,,$(MKFILE_PATH))

_ := $(shell echo overwrite > $(CONFIG_PATH).config)
all:
	$(CC) $(CFLAGS) testpackage.c -o testpackage

install:
	mkdir -p $(DESTDIR)/usr/bin
	cp testpackage $(DESTDIR)/usr/bin/testpackage

