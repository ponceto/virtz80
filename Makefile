#
# Makefile - Copyright (c) 2001-2027 - Olivier Poncet
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 2 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <http://www.gnu.org/licenses/>.
#

# ----------------------------------------------------------------------------
# global environment
# ----------------------------------------------------------------------------

TOPDIR   = $(CURDIR)
OPTLEVEL = -O2 -g
WARNINGS = -Wall
EXTRAS   = -pthread -fstack-protector-strong
CC       = gcc
CFLAGS   = -std=c99 $(OPTLEVEL) $(WARNINGS) $(EXTRAS)
CXX      = g++
CXXFLAGS = -std=c++14 $(OPTLEVEL) $(WARNINGS) $(EXTRAS)
CPP      = cpp
CPPFLAGS = -I. -I$(TOPDIR)/lib -I$(TOPDIR)/src -D_DEFAULT_SOURCE -D_FORTIFY_SOURCE=2 -DLSB_FIRST
LD       = g++
LDFLAGS  = -O2 -L. -L$(TOPDIR)/lib
AR       = ar
ARFLAGS  = cr
RANLIB   = ranlib
CP       = cp
CPFLAGS  = -f
RM       = rm
RMFLAGS  = -f

# ----------------------------------------------------------------------------
# default rules
# ----------------------------------------------------------------------------

.c.o:
	$(CC) -c $(CFLAGS) $(CPPFLAGS) -o $@ $<

.cc.o:
	$(CXX) -c $(CXXFLAGS) $(CPPFLAGS) -o $@ $<

# ----------------------------------------------------------------------------
# global targets
# ----------------------------------------------------------------------------

all: build

build: build_libvirtz80 build_virtz80
	@echo "=== $@ ok ==="

clean: clean_libvirtz80 clean_virtz80
	@echo "=== $@ ok ==="

# ----------------------------------------------------------------------------
# libvirtz80 files
# ----------------------------------------------------------------------------

libvirtz80_LIBRARY = lib/libvirtz80.a

libvirtz80_SOURCES = \
	lib/virtz80/cpu/cpu-core.cc \
	lib/virtz80/mmu/mmu-core.cc \
	lib/virtz80/vdu/vdu-core.cc \
	lib/virtz80/sio/sio-core.cc \
	lib/virtz80/emu/virtual-machine.cc \
	$(NULL)

libvirtz80_HEADERS = \
	lib/virtz80/cpu/cpu-core.h \
	lib/virtz80/mmu/mmu-core.h \
	lib/virtz80/vdu/vdu-core.h \
	lib/virtz80/sio/sio-core.h \
	lib/virtz80/emu/virtual-machine.h \
	$(NULL)

libvirtz80_OBJECTS = \
	lib/virtz80/cpu/cpu-core.o \
	lib/virtz80/mmu/mmu-core.o \
	lib/virtz80/vdu/vdu-core.o \
	lib/virtz80/sio/sio-core.o \
	lib/virtz80/emu/virtual-machine.o \
	$(NULL)

# ----------------------------------------------------------------------------
# virtz80 files
# ----------------------------------------------------------------------------

virtz80_PROGRAM = bin/virtz80.bin

virtz80_SOURCES = \
	src/main.cc \
	src/app/application.cc \
	src/app/console.cc \
	src/app/globals.cc \
	src/app/program.cc \
	src/app/terminal.cc \
	src/app/emulator.cc \
	$(NULL)

virtz80_HEADERS = \
	src/main.h \
	src/app/application.h \
	src/app/console.h \
	src/app/globals.h \
	src/app/program.h \
	src/app/terminal.h \
	src/app/emulator.h \
	$(NULL)

virtz80_OBJECTS = \
	src/main.o \
	src/app/application.o \
	src/app/console.o \
	src/app/globals.o \
	src/app/program.o \
	src/app/terminal.o \
	src/app/emulator.o \
	$(NULL)

virtz80_LDFLAGS = \
	$(NULL)

virtz80_LDADD = \
	-lvirtz80 \
	-lpthread \
	-lm \
	$(NULL)

virtz80_CLEANFILES = \
	bin/virtz80.bin \
	bin/virtz80.data \
	bin/virtz80.html \
	bin/virtz80.wasm \
	bin/virtz80.js \
	$(NULL)

# ----------------------------------------------------------------------------
# build libvirtz80
# ----------------------------------------------------------------------------

build_libvirtz80: $(libvirtz80_LIBRARY)

$(libvirtz80_LIBRARY): $(libvirtz80_OBJECTS)
	$(RM) $(RMFLAGS) $(libvirtz80_LIBRARY)
	$(AR) $(ARFLAGS) $(libvirtz80_LIBRARY) $(libvirtz80_OBJECTS)
	$(RANLIB) $(libvirtz80_LIBRARY)

# ----------------------------------------------------------------------------
# clean libvirtz80
# ----------------------------------------------------------------------------

clean_libvirtz80:
	$(RM) $(RMFLAGS) $(libvirtz80_LIBRARY) $(libvirtz80_OBJECTS)

# ----------------------------------------------------------------------------
# build virtz80
# ----------------------------------------------------------------------------

build_virtz80: $(virtz80_PROGRAM)

$(virtz80_PROGRAM): $(libvirtz80_LIBRARY) $(virtz80_OBJECTS)
	$(LD) $(LDFLAGS) $(virtz80_LDFLAGS) -o $(virtz80_PROGRAM) $(virtz80_OBJECTS) $(virtz80_LDADD)

# ----------------------------------------------------------------------------
# clean virtz80
# ----------------------------------------------------------------------------

clean_virtz80:
	$(RM) $(RMFLAGS) $(virtz80_OBJECTS) $(virtz80_PROGRAM) $(virtz80_CLEANFILES)

# ----------------------------------------------------------------------------
# End-Of-File
# ----------------------------------------------------------------------------
