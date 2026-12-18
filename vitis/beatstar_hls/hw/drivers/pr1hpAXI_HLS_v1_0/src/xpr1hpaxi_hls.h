// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2023.1 (64-bit)
// Tool Version Limit: 2023.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XPR1HPAXI_HLS_H
#define XPR1HPAXI_HLS_H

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
#include "xpr1hpaxi_hls_hw.h"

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
} XPr1hpaxi_hls_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XPr1hpaxi_hls;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XPr1hpaxi_hls_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XPr1hpaxi_hls_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XPr1hpaxi_hls_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XPr1hpaxi_hls_ReadReg(BaseAddress, RegOffset) \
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
int XPr1hpaxi_hls_Initialize(XPr1hpaxi_hls *InstancePtr, u16 DeviceId);
XPr1hpaxi_hls_Config* XPr1hpaxi_hls_LookupConfig(u16 DeviceId);
int XPr1hpaxi_hls_CfgInitialize(XPr1hpaxi_hls *InstancePtr, XPr1hpaxi_hls_Config *ConfigPtr);
#else
int XPr1hpaxi_hls_Initialize(XPr1hpaxi_hls *InstancePtr, const char* InstanceName);
int XPr1hpaxi_hls_Release(XPr1hpaxi_hls *InstancePtr);
#endif

void XPr1hpaxi_hls_Start(XPr1hpaxi_hls *InstancePtr);
u32 XPr1hpaxi_hls_IsDone(XPr1hpaxi_hls *InstancePtr);
u32 XPr1hpaxi_hls_IsIdle(XPr1hpaxi_hls *InstancePtr);
u32 XPr1hpaxi_hls_IsReady(XPr1hpaxi_hls *InstancePtr);
void XPr1hpaxi_hls_EnableAutoRestart(XPr1hpaxi_hls *InstancePtr);
void XPr1hpaxi_hls_DisableAutoRestart(XPr1hpaxi_hls *InstancePtr);

void XPr1hpaxi_hls_Set_bin(XPr1hpaxi_hls *InstancePtr, u32 Data);
u32 XPr1hpaxi_hls_Get_bin(XPr1hpaxi_hls *InstancePtr);

void XPr1hpaxi_hls_InterruptGlobalEnable(XPr1hpaxi_hls *InstancePtr);
void XPr1hpaxi_hls_InterruptGlobalDisable(XPr1hpaxi_hls *InstancePtr);
void XPr1hpaxi_hls_InterruptEnable(XPr1hpaxi_hls *InstancePtr, u32 Mask);
void XPr1hpaxi_hls_InterruptDisable(XPr1hpaxi_hls *InstancePtr, u32 Mask);
void XPr1hpaxi_hls_InterruptClear(XPr1hpaxi_hls *InstancePtr, u32 Mask);
u32 XPr1hpaxi_hls_InterruptGetEnabled(XPr1hpaxi_hls *InstancePtr);
u32 XPr1hpaxi_hls_InterruptGetStatus(XPr1hpaxi_hls *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
