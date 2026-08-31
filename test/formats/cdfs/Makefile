LIBRETRO_COMMON := $(abspath $(dir $(lastword $(MAKEFILE_LIST)))../../..)

FILES = \
	$(LIBRETRO_COMMON)/formats/cdfs/cdfs.c \
	$(LIBRETRO_COMMON)/streams/file_stream.c \
	$(LIBRETRO_COMMON)/streams/file_stream_transforms.c \
	$(LIBRETRO_COMMON)/streams/interface_stream.c \
	$(LIBRETRO_COMMON)/streams/memory_stream.c \
	$(LIBRETRO_COMMON)/vfs/vfs_implementation.c \
	$(LIBRETRO_COMMON)/compat/compat_strl.c \
	$(LIBRETRO_COMMON)/file/file_path.c \
	$(LIBRETRO_COMMON)/file/file_path_io.c \
	$(LIBRETRO_COMMON)/string/stdstring.c \
	$(LIBRETRO_COMMON)/string/rstrtod.c \
	$(LIBRETRO_COMMON)/time/rtime.c \
	$(LIBRETRO_COMMON)/encodings/encoding_utf.c \
	$(LIBRETRO_COMMON)/encodings/encoding_crc32.c \
	$(LIBRETRO_COMMON)/features/features_cpu.c

CFLAGS = -I $(LIBRETRO_COMMON)/include -D_GNU_SOURCE -g -O0 -fsanitize=address

test_cdfs: test_cdfs.c $(FILES)

clean:
	rm -f test_cdfs

.PHONY: clean
