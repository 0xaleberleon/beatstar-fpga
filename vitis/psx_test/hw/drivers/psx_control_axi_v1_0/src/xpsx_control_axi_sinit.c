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
#include "xpsx_control_axi.h"

extern XPsx_control_axi_Config XPsx_control_axi_ConfigTable[];

XPsx_control_axi_Config *XPsx_control_axi_LookupConfig(u16 DeviceId) {
	XPsx_control_axi_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XPSX_CONTROL_AXI_NUM_INSTANCES; Index++) {
		if (XPsx_control_axi_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XPsx_control_axi_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XPsx_control_axi_Initialize(XPsx_control_axi *InstancePtr, u16 DeviceId) {
	XPsx_control_axi_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XPsx_control_axi_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XPsx_control_axi_CfgInitialize(InstancePtr, ConfigPtr);
}

#endif

