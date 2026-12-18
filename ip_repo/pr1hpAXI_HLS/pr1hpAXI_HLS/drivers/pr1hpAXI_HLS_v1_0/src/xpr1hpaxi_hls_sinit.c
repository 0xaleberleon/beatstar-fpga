// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2023.1 (64-bit)
// Tool Version Limit: 2023.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#include "xparameters.h"
#include "xpr1hpaxi_hls.h"

extern XPr1hpaxi_hls_Config XPr1hpaxi_hls_ConfigTable[];

XPr1hpaxi_hls_Config *XPr1hpaxi_hls_LookupConfig(u16 DeviceId) {
	XPr1hpaxi_hls_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XPR1HPAXI_HLS_NUM_INSTANCES; Index++) {
		if (XPr1hpaxi_hls_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XPr1hpaxi_hls_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XPr1hpaxi_hls_Initialize(XPr1hpaxi_hls *InstancePtr, u16 DeviceId) {
	XPr1hpaxi_hls_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XPr1hpaxi_hls_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XPr1hpaxi_hls_CfgInitialize(InstancePtr, ConfigPtr);
}

#endif

