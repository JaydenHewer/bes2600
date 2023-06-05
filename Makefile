# SPDX-License-Identifier: GPL-2.0

VERSION := bes2600_0.3.10_2022.1125
TARGET  ?= $(shell uname -r)

ifneq ("$(wildcard /usr/src/linux-headers-$(TARGET))", "")
	# Debian
	KERNEL ?= /usr/src/linux-headers-$(TARGET)
else ifneq ("$(wildcard /usr/src/kernels/$(TARGET))", "")
	# Fedora
	KERNEL ?= /usr/src/kernels/$(TARGET)
endif

obj-m := bes2600.o

bes2600-objs := ap.o \
		bes2600_cfgvendor.o \
		bes2600_factory.o \
		bes2600_log.o \
		bes2600_sdio.o \
		bes_chardev.o \
		bes_fw.o \
		bes_fw_common.o \
		bh.o \
		debug.o \
		epta_coex.o \
		epta_request.o \
		fwio.o \
		hwio.o \
		main.o \
		pm.o \
		queue.o \
		scan.o \
		sta.o \
		tx_loop.o \
		txrx.o \
		txrx_opt.o \
		wsm.o

ccflags-y += -DALI_CONFG=0
ccflags-y += -DAP_AGGREGATE_FW_FIX
ccflags-y += -DAP_HT_CAP_UPDATE
ccflags-y += -DBES2600_DRV_VERSION=$(VERSION)
ccflags-y += -DBES2600_FASTPS_IDLE_TIME=0
ccflags-y += -DBES2600_GPIO_WAKEUP_AP
ccflags-y += -DBES2600_HOST_TIMESTAMP_DEBUG
ccflags-y += -DBES2600_RX_IN_BH
ccflags-y += -DBES_SDIO_OPTIMIZED_LEN
ccflags-y += -DBES_SDIO_RXTX_TOGGLE
ccflags-y += -DBES_SDIO_RX_MULTIPLE_ENABLE
ccflags-y += -DBES_SDIO_TX_MULTIPLE_ENABLE
ccflags-y += -DBES_UNIFIED_PM
ccflags-y += -DBSS_LOSS_CHECK
ccflags-y += -DCHIP_WIFI_ROM_VER=1
ccflags-y += -DCONFIG_BES2600_5GHZ_SUPPORT
ccflags-y += -DCONFIG_BES2600_CALIB_FROM_LINUX
ccflags-y += -DCONFIG_BES2600_DEBUGFS
ccflags-y += -DCONFIG_BES2600_LISTEN_INTERVAL=3
ccflags-y += -DCONFIG_BES2600_STATIC_SDD
ccflags-y += -DCONFIG_BES2600_STA_DEBUG
ccflags-y += -DCONFIG_BES2600_VENDOR_CMD
ccflags-y += -DCONFIG_BES2600_WAPI_SUPPORT
ccflags-y += -DCONFIG_BES2600_WLAN_BES
ccflags-y += -DCONFIG_BES2600_WLAN_SDIO
ccflags-y += -DDCW1260_DETECTION_LOGIC
ccflags-y += -DDPD_CALI=0
ccflags-y += -DFACTORY_PATH=/vendor/lib/firmware/bes2600_factory.txt
ccflags-y += -DFW_DOWNLOAD_BY_SDIO
ccflags-y += -DGET_MAC_ADDR_METHOD=4
ccflags-y += -DP2P_MULTIVIF
ccflags-y += -DPLAT_ROCKCHIP
ccflags-y += -DRF_TX_CONTROL_IO=16
ccflags-y += -DSDIO_HOST_ADMA_SUPPORT
ccflags-y += -DTEST_11B=0
ccflags-y += -DWIFI_BT_COEXIST_EPTA_ENABLE
ccflags-y += -DWIFI_OUT_FEM=0

.PHONY: modules clean

modules:
	@$(MAKE) -C $(KERNEL) M=$(CURDIR) modules

clean:
	@$(MAKE) -C $(KERNEL) M=$(CURDIR) clean
