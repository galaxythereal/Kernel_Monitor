ifneq ($(KERNELRELEASE),)
obj-m := kernel_monitor.o
else
# The kernel to build against: the running kernel's headers by default.
# For the ARM target, point it at your kernel tree:
#   make KDIR=/path/to/linux ARCH=arm CROSS_COMPILE=arm-none-linux-gnueabihf-
KDIR ?= /lib/modules/$(shell uname -r)/build
PWD := $(shell pwd)
all:
	$(MAKE) -C $(KDIR) M=$(PWD) modules
clean:
	$(MAKE) -C $(KDIR) M=$(PWD) clean
endif
