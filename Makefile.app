# Cross-compiles for the ARM target by default.
# For the host: make -f Makefile.app CROSS_COMPILE=
CROSS_COMPILE ?= arm-none-linux-gnueabihf-
CC = $(CROSS_COMPILE)gcc
CFLAGS = -Wall -g

all: monitor_app

monitor_app: monitor_app.c
	$(CC) $(CFLAGS) -o monitor_app monitor_app.c

clean:
	rm -f monitor_app
