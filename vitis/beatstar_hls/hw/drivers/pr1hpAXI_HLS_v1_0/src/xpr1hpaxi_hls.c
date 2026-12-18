// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2023.1 (64-bit)
// Tool Version Limit: 2023.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xpr1hpaxi_hls.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XPr1hpaxi_hls_CfgInitialize(XPr1hpaxi_hls *InstancePtr, XPr1hpaxi_hls_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XPr1hpaxi_hls_Start(XPr1hpaxi_hls *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPr1hpaxi_hls_ReadReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_AP_CTRL) & 0x80;
    XPr1hpaxi_hls_WriteReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XPr1hpaxi_hls_IsDone(XPr1hpaxi_hls *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPr1hpaxi_hls_ReadReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XPr1hpaxi_hls_IsIdle(XPr1hpaxi_hls *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPr1hpaxi_hls_ReadReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XPr1hpaxi_hls_IsReady(XPr1hpaxi_hls *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPr1hpaxi_hls_ReadReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XPr1hpaxi_hls_EnableAutoRestart(XPr1hpaxi_hls *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPr1hpaxi_hls_WriteReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XPr1hpaxi_hls_DisableAutoRestart(XPr1hpaxi_hls *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPr1hpaxi_hls_WriteReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_AP_CTRL, 0);
}

void XPr1hpaxi_hls_Set_bin(XPr1hpaxi_hls *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPr1hpaxi_hls_WriteReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_BIN_DATA, Data);
}

u32 XPr1hpaxi_hls_Get_bin(XPr1hpaxi_hls *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPr1hpaxi_hls_ReadReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_BIN_DATA);
    return Data;
}

void XPr1hpaxi_hls_InterruptGlobalEnable(XPr1hpaxi_hls *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPr1hpaxi_hls_WriteReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_GIE, 1);
}

void XPr1hpaxi_hls_InterruptGlobalDisable(XPr1hpaxi_hls *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPr1hpaxi_hls_WriteReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_GIE, 0);
}

void XPr1hpaxi_hls_InterruptEnable(XPr1hpaxi_hls *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XPr1hpaxi_hls_ReadReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_IER);
    XPr1hpaxi_hls_WriteReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_IER, Register | Mask);
}

void XPr1hpaxi_hls_InterruptDisable(XPr1hpaxi_hls *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XPr1hpaxi_hls_ReadReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_IER);
    XPr1hpaxi_hls_WriteReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_IER, Register & (~Mask));
}

void XPr1hpaxi_hls_InterruptClear(XPr1hpaxi_hls *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPr1hpaxi_hls_WriteReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_ISR, Mask);
}

u32 XPr1hpaxi_hls_InterruptGetEnabled(XPr1hpaxi_hls *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XPr1hpaxi_hls_ReadReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_IER);
}

u32 XPr1hpaxi_hls_InterruptGetStatus(XPr1hpaxi_hls *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XPr1hpaxi_hls_ReadReg(InstancePtr->Control_BaseAddress, XPR1HPAXI_HLS_CONTROL_ADDR_ISR);
}

