// Incorporación de archivos de cabecera .h 
#include "xparameters.h"
#include "xiomodule.h"
#include "xpsx_control_axi.h"
#include "xil_printf.h"


// Declaración de variables globales
XIOModule iomodule;
XPsx_control_axi psx_control_axi;


int main()
{
	// Declaración de variables locales
	u32 psx_buttons = 0;

    // Inicialización de la instancia iomodule
	
	   // -- Add C code 

		XIOModule_Initialize(&iomodule, XPAR_IOMODULE_0_DEVICE_ID);
	    XIOModule_Start(&iomodule);

	// Inicialización de la instancia psx_control_axi 

	   // -- Add C code 

	    XPsx_control_axi_Initialize(&psx_control_axi, XPAR_PSX_CONTROL_AXI_0_DEVICE_ID);
	    XPsx_control_axi_EnableAutoRestart(&psx_control_axi);
	    XPsx_control_axi_Start(&psx_control_axi);


    // Bucle infinito
    while (1)
    {
	   // Actualización de la variable asociada al estado del registro 
	   // psx_buttons en la interfaz AXI4-Lite Slave del IP HLS
	   // pr7hpAXI_control 
	      
		  // -- Add C code 

    	psx_buttons = XPsx_control_axi_Get_psx_buttons(&psx_control_axi);

       // Actualización de las señales en el puerto GPO1 de la instancia
       // iomodule 

		  // -- Add C code 

    	XIOModule_DiscreteWrite(&iomodule, 1, psx_buttons);

    }

    return 0;
}

