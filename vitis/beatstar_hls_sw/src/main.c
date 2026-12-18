// Incorporación de archivos de cabecera .h
#include "xparameters.h"
#include "xiomodule.h"
#include "pr3hpAXI.h"
#include "xil_printf.h"

#include "xpr1hpaxi_hls.h"
#include "xpsx_control_axi.h"

#include "note.h"

// Definición de constantes globales
const int HD = 1024;
const int VD = 576;
const int NOTE_WIDTH = 128; 
const int NOTE_HEIGHT = 64; 
const int BPM = 150;
const int N_NOTES = 32; 


// Definición de variables globales
note_t note[4] =
    {
       [0] = { .note_enable = 0, .note_track = 0, .note_y = 0, .note_hit = 0},
       [1] = { .note_enable = 0, .note_track = 0, .note_y = 0, .note_hit = 0},
       [2] = { .note_enable = 0, .note_track = 0, .note_y = 0, .note_hit = 0},
       [3] = { .note_enable = 0, .note_track = 0, .note_y = 0, .note_hit = 0}
   };
track_t track[3] =
    {
       [0] = { .player_track = 0, .track_hit = 0 },
       [1] = { .player_track = 0, .track_hit = 0 },
       [2] = { .player_track = 0, .track_hit = 0 }
   };


XIOModule iomodule;
XPr1hpaxi_hls XPr1hp_axi;
XPsx_control_axi psx_control_axi;




// Función ISR_beatstar()
static void ISR_beatstar( void )
{
	// Definición de variables locales
	u8 start = 0;
    u8 sel = 0;
	u8 note_end[4] = {0, 0, 0, 0};


    typedef enum {
        starting_state,
        playing_state,
        gameover_state
    } game_states;
	static game_states  state = starting_state;

	static u8 game_enable = 0;
	static u8 game_over = 0;
	static u16 led = 0;
	static u8 rgb_led = 0;
    static u8 score = 0;
	static u16 note_hit_counter = 0;
	

    // Actualización del valor de las variables asociadas a las señales
    // establecidas en el puerto GPI1 de la instancia iomodule
    // start, sel, track[0].player_track, track[1].player_track,
    // track[2].player_track
    
	   // -- Add C code
	u32 psx_buttons = XPsx_control_axi_Get_psx_buttons(&psx_control_axi);

	start = (psx_buttons >>3) & 0x00000001;
	sel = (psx_buttons & 0x00000001);
	track[0].player_track = (psx_buttons >> 7) & 0x00000001;
	track[1].player_track = (psx_buttons >> 4) & 0x00000001;
	track[2].player_track = (psx_buttons >> 5) & 0x00000001;


	// Actualización de las funciones de control de los objetos note
	generate_note( game_enable, note );
	for (u8 i = 0; i < 4; i++) {
	   note_end[i] = update_note_pos( game_enable, game_over, &note[i], track ); 
    }

		
    // Actualización del estado de la partida
    // state, game_enable, game_over, led, rgb_led, score, note_hit_counter
    switch (state) {
      case starting_state:
	    // -- Add C code
    	  game_enable = 0;
    	  game_over = 0;
    	  led = 0x0000;
    	  rgb_led = 0x06 ;
    	  score = 0;
    	  note_hit_counter = 0;

    	  if(start == 1){

    		  state = playing_state;

    	  }
        break;

      case playing_state:
	    // -- Add C code
		
    	  game_enable = 1;
    	  game_over = 0;
    	  rgb_led =  0x02;
    	  if (((note[0].note_hit == 1) || (note[1].note_hit == 1) ||
    			(note[2].note_hit == 1) || (note[3].note_hit == 1))){
    		  	 note_hit_counter++;
			   if (((track[0].track_hit == 1) || (track[1].track_hit == 1) ||
					   (track[2].track_hit == 1)) ){
					   score++;
					   led = 0xFFFF;
			   }

			   else {led = 0x0000;}
    	  }
			if (((note_end[0] == 1) || (note_end[1] == 1) ||
				(note_end[2] == 1) || (note_end[3] == 1)	||
				note_hit_counter == N_NOTES)){

				state = gameover_state;

			}
		break;
      case gameover_state:
	    // -- Add C code
		
    	  game_enable = 0;
    	  game_over = 1;
    	  rgb_led = 0x04;

    	  if(sel == 1){
    		  state = starting_state;
    	  }

		break;
    }


	// Actualización de los registros de la interfaz GPO1 de la
	// instancia iomodule 
    // score[7:0], rgb_led[2:0],

	   // -- Add C code

    	XIOModule_DiscreteWrite(&iomodule, 1, ((led << 3) | (rgb_led)));


	// Actualización de los registros integrados en la interfaz
	// AXI4-Lite Slave del IP pr3hp_axi
	//   note0_track       => slv_reg0(1 downto 0),
    //   note1_track       => slv_reg0(14 downto 13),
    //   note2_track       => slv_reg1(1 downto 0),
    //   note3_track       => slv_reg1(14 downto 13),
    //   note0_y           => slv_reg0(12 downto 2),
    //   note1_y           => slv_reg0(25 downto 15),
    //   note2_y           => slv_reg1(12 downto 2),
    //   note3_y           => slv_reg1(25 downto 15),

	   // -- Add C code

    	PR3HPAXI_mWriteReg(XPAR_PR3HPAXI_0_S00_AXI_BASEADDR, PR3HPAXI_S00_AXI_SLV_REG0_OFFSET, note[1].note_y << 15|note[1].note_track << 13|note[0].note_y << 2|note[0].note_track);
    	PR3HPAXI_mWriteReg(XPAR_PR3HPAXI_0_S00_AXI_BASEADDR, PR3HPAXI_S00_AXI_SLV_REG1_OFFSET, note[3].note_y << 15|note[3].note_track << 13|note[2].note_y << 2|note[2].note_track);

    	XPr1hpaxi_hls_Set_bin(&XPr1hp_axi, score);
}



// Función principal main()
int main()
{
    // Inicialización de la instancia iomodule
    XIOModule_Initialize(&iomodule, XPAR_IOMODULE_0_DEVICE_ID);
    XIOModule_SetOptions(&iomodule, XIN_SVC_ALL_ISRS_OPTION);
    XIOModule_Start(&iomodule);

    // Configuración del controlador de interrupciones
    microblaze_register_handler(XIOModule_DeviceInterruptHandler, XPAR_IOMODULE_0_DEVICE_ID);
    XIOModule_Connect(&iomodule, XIN_IOMODULE_PIT_1_INTERRUPT_INTR, (XInterruptHandler) ISR_beatstar, NULL);
    XIOModule_Enable(&iomodule, XIN_IOMODULE_PIT_1_INTERRUPT_INTR);
    microblaze_enable_interrupts();

    // Inicialización del temporizador programable
    XIOModule_SetResetValue(&iomodule, 0, 500000);
    XIOModule_Timer_SetOptions(&iomodule, 0, XTC_AUTO_RELOAD_OPTION);
    XIOModule_Timer_Start(&iomodule, 0);

    //PR7HPaxi_CONTROL
    XPsx_control_axi_Initialize(&psx_control_axi, XPAR_PSX_CONTROL_AXI_0_DEVICE_ID);
    XPsx_control_axi_EnableAutoRestart(&psx_control_axi);
    XPsx_control_axi_Start(&psx_control_axi);

    //pr1hpAXI_control
    XPr1hpaxi_hls_Initialize(&XPr1hp_axi, XPAR_PR1HPAXI_HLS_0_DEVICE_ID);
    XPr1hpaxi_hls_EnableAutoRestart(&XPr1hp_axi);
    XPr1hpaxi_hls_Start(&XPr1hp_axi);


    // Bucle infinito
    while (1)
    {

    }

    return 0;
}

