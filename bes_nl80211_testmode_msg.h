/*
 * Mac80211 driver for BES2600 device
 *
 * Copyright (c) 2010, Bestechnic
 * Author:
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 2 as
 * published by the Free Software Foundation.
 */

#ifndef BES_NL80211_TESTMODE_MSG_H
#define BES_NL80211_TESTMODE_MSG_H

/* example command structure for test purposes */
struct bes_msg_test_t {
	int dummy;
};

/* example reply structure for test purposes */
struct bes_reply_test_t {
	int dummy;
};

/* example event structure for test purposes */
struct bes_event_test_t {
	int dummy;
};

/* vendor to mcu cmd msg reply structure */
struct vendor_rf_cmd_msg_reply {
	u32 id;
	u32 msg_len;
	char ret_msg[1028];
};

/* rf cmd msg reply assembly */
void bes2600_rf_cmd_msg_assembly(u32 cmd_type, void *data, u32 msg_len);
/* do rf cmd msg */
int bes2600_vendor_rf_cmd(struct ieee80211_hw *hw, struct ieee80211_vif *vif, u8 *data, int len);

enum bes_msg_id {
	BES_MSG_TEST = 0,	/* for test purposes */
	BES_MSG_EVENT_TEST,	/* for test purposes */
	BES_MSG_SET_SNAP_FRAME,
	BES_MSG_EVENT_FRAME_DATA,
	BES_MSG_SET_POWER_SAVE,
	BES_MSG_ADD_IP_OFFLOAD,
	BES_MSG_DEL_IP_OFFLOAD,
	BES_MSG_SET_IP_OFFLOAD_PERIOD,
	BES_MSG_VENDOR_RF_CMD,
	BES_MSG_SAVE_CALI_TXT_TO_FLASH,
	BES_MSG_EPTA_PARM_CONFIG,
	BES_MSG_GET_KEEP_ALIVE_STREAM,
	BES_MSG_MCU_CPUUSAGE,
	/* Add new IDs here */

	BES_MSG_ID_MAX,
};

enum vendor_rf_cmd_type {
	VENDOR_RF_SIGNALING_CMD = 0,
	VENDOR_RF_NOSIGNALING_CMD,
	VENDOR_RF_GET_SAVE_FREQOFFSET_CMD,
	VENDOR_RF_GET_SAVE_POWERLEVEL_CMD,
	VENDOR_RF_SAVE_FREQOFFSET_CMD,
	VENDOR_RF_SAVE_POWERLEVEL_CMD,
	VENDOR_RF_POWER_CALIB_FINISH,
	/* add new here */

	VENDOR_RF_CMD_MAX,

	VENDOR_RF_SIG_NOSIG_MIX = 0xFFFFFFFF,
};

enum bes_nl80211_testmode_data_attributes {
	BES_TM_MSG_ID = 0x0001,	/* u32 type containing the BES message ID */
	BES_TM_MSG_DATA,	/* message payload */

	/* Max indicator so module test may add its own attributes */
	BES_TM_MSG_ATTR_MAX,
};

/**
 * bes_msg_set_snap_frame - set SNAP frame format
 * @len: length of SNAP frame, if 0 SNAP frame disabled
 * @frame: SNAP frame format
 *
 * In this structure is difference between user space because
 * format and length have to be hidden
 *
 */
struct bes_msg_set_snap_frame {
	u8 len;
	u8 frame[0];
};

struct vendor_epta_parm {
	int wlan_duration;
	int bt_duration;
	int hw_epta_enable;
};

#define BES_TM_MAX_ATTRIB_SIZE 1024

#endif /* BES_NL80211_TESTMODE_MSG_H*/
