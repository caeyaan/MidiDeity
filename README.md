# MidiDeity

A small experimental midi keyboard written in C3.

### Scope

The project is inspired by [this](https://www.youtube.com/watch?v=rRnOtKlg4jA) Sebastian Lague video. I plan on using MidiDeity to make music for videogames and such in the future.
I'm also doing this mostly for learning managing libraries and coding in general.

## Keybinds

Currently I added these notes:
- `z x c v b n m`: notes from C to to B
- `s d g h j k`: notes from C# to Bb
- `<space>`: resets current note to C, octave 0.
- `<left> <right>`: decrement/increment octave (press a new note to update).

You can edit `./src/keyboard.c3` to add notes.
