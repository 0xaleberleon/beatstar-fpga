// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2023.1 (64-bit)
// Tool Version Limit: 2023.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XPSX_CONTROL_AXI_H
#define XPSX_CONTROL_AXI_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xpsx_control_axi_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
    u16 DeviceId;
    u64 Control_BaseAddress;
} XPsx_control_axi_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XPsx_control_axi;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XPsx_control_axi_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XPsx_control_axi_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XPsx_control_axi_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XPsx_control_axi_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
int XPsx_control_axi_Initialize(XPsx_control_axi *InstancePtr, u16 DeviceId);
XPsx_control_axi_Config* XPsx_control_axi_LookupConfig(u16 DeviceId);
int XPsx_control_axi_CfgInitialize(XPsx_control_axi *InstancePtr, XPsx_control_axi_Config *ConfigPtr);
#else
int XPsx_control_axi_Initialize(XPsx_control_axi *InstancePtr, const char* InstanceName);
int XPsx_control_axi_Release(XPsx_control_axi *InstancePtr);
#endif

void XPsx_control_axi_Start(XPsx_control_axi *InstancePtr);
u32 XPsx_control_axi_IsDone(XPsx_control_axi *InstancePtr);
u32 XPsx_control_axi_IsIdle(XPsx_control_axi *InstancePtr);
u32 XPsx_control_axi_IsReady(XPsx_control_axi *InstancePtr);
void XPsx_control_axi_EnableAutoRestart(XPsx_control_axi *InstancePtr);
void XPsx_control_axi_DisableAutoRestart(XPsx_control_axi *InstancePtr);

u32 XPsx_control_axi_Get_psx_buttons(XPsx_control_axi *InstancePtr);
u32 XPsx_control_axi_Get_psx_buttons_vld(XPsx_control_axi *InstancePtr);

void XPsx_control_axi_InterruptGlobalEnable(XPsx_control_axi *InstancePtr);
void XPsx_control_axi_InterruptGlobalDisable(XPsx_control_axi *InstancePtr);
void XPsx_control_axi_InterruptEnable(XPsx_control_axi *InstancePtr, u32 Mask);
void XPsx_control_axi_InterruptDisable(XPsx_control_axi *InstancePtr, u32 Mask);
void XPsx_control_axi_InterruptClear(XPsx_control_axi *InstancePtr, u32 Mask);
u32 XPsx_control_axi_InterruptGetEnabled(XPsx_control_axi *InstancePtr);
u32 XPsx_control_axi_InterruptGetStatus(XPsx_control_axi *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
