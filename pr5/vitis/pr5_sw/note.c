#include "note.h"

void generate_note ( u8 game_enable, note_t *note )
{
   static u16 note_generated_counter = 0;
   static u16 note_bpm = 0;

   if (game_enable == 1) {
     if (note_generated_counter < N_NOTES) {
       if (note_bpm == (BPM - 1)) {
          for (u8 i = 0; i < 4; i++) {
            if (note[i].note_enable == 0) {
               note[i].note_enable = 1;
               note[i].note_track = rand() % (3);
               note[i].note_y = 0;
               note_generated_counter++;
             break;
            }
          }
          note_bpm = 0;
       } else {
          note_bpm++;
       }
     }
   } else {
      note_generated_counter = 0;
      note_bpm = 0;
   }
}


u8 update_note_pos ( u8 game_enable, u8 game_over, note_t *note, track_t *track )
{
   // Control de las acciones asociadas a un objeto note
   u8 note_end = 0;
   u8 note_track = note->note_track;
   
   // -- Add C code
   
   return note_end;
}
