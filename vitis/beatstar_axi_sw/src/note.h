#ifndef __NOTE_H_
#define __NOTE_H_

#include "xil_types.h"
#include "stdlib.h" 

extern const int HD;
extern const int VD;
extern const int NOTE_WIDTH;
extern const int NOTE_HEIGHT;
extern const int BPM;
extern const int N_NOTES;

typedef struct{
	u8  note_enable;
	u8  note_track;
    u16 note_y;
	u8  note_hit;
} note_t;

typedef struct{
	u8  player_track;
	u8  track_hit;
} track_t;


void generate_note ( u8 game_enable, note_t *note );
u8 update_note_pos ( u8 game_enable, u8 game_over, note_t *note, track_t *track );

#endif
