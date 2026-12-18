// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2023.1 (64-bit)
// Tool Version Limit: 2023.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xpsx_control_axi.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XPsx_control_axi_CfgInitialize(XPsx_control_axi *InstancePtr, XPsx_control_axi_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XPsx_control_axi_Start(XPsx_control_axi *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPsx_control_axi_ReadReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_AP_CTRL) & 0x80;
    XPsx_control_axi_WriteReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XPsx_control_axi_IsDone(XPsx_control_axi *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPsx_control_axi_ReadReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XPsx_control_axi_IsIdle(XPsx_control_axi *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPsx_control_axi_ReadReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XPsx_control_axi_IsReady(XPsx_control_axi *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPsx_control_axi_ReadReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XPsx_control_axi_EnableAutoRestart(XPsx_control_axi *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPsx_control_axi_WriteReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XPsx_control_axi_DisableAutoRestart(XPsx_control_axi *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPsx_control_axi_WriteReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_AP_CTRL, 0);
}

u32 XPsx_control_axi_Get_psx_buttons(XPsx_control_axi *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPsx_control_axi_ReadReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_PSX_BUTTONS_DATA);
    return Data;
}

u32 XPsx_control_axi_Get_psx_buttons_vld(XPsx_control_axi *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPsx_control_axi_ReadReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_PSX_BUTTONS_CTRL);
    return Data & 0x1;
}

void XPsx_control_axi_InterruptGlobalEnable(XPsx_control_axi *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPsx_control_axi_WriteReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_GIE, 1);
}

void XPsx_control_axi_InterruptGlobalDisable(XPsx_control_axi *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPsx_control_axi_WriteReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_GIE, 0);
}

void XPsx_control_axi_InterruptEnable(XPsx_control_axi *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XPsx_control_axi_ReadReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_IER);
    XPsx_control_axi_WriteReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_IER, Register | Mask);
}

void XPsx_control_axi_InterruptDisable(XPsx_control_axi *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XPsx_control_axi_ReadReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_IER);
    XPsx_control_axi_WriteReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_IER, Register & (~Mask));
}

void XPsx_control_axi_InterruptClear(XPsx_control_axi *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPsx_control_axi_WriteReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_ISR, Mask);
}

u32 XPsx_control_axi_InterruptGetEnabled(XPsx_control_axi *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XPsx_control_axi_ReadReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_IER);
}

u32 XPsx_control_axi_InterruptGetStatus(XPsx_control_axi *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XPsx_control_axi_ReadReg(InstancePtr->Control_BaseAddress, XPSX_CONTROL_AXI_CONTROL_ADDR_ISR);
}

