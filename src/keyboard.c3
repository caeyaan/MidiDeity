import notes;
import rl;


fn int getKeyboarInput(int original)
{
    int freq;
    switch (rl::getCharPressed())
    {
        case 'z':
            freq = (int)notes::getNoteFromBase(0, 12);
        case 'x':
            freq = (int)notes::getNoteFromBase(2, 12);
        case 'c':
            freq = (int)notes::getNoteFromBase(4, 12);
        case 'v':
            freq = (int)notes::getNoteFromBase(5, 12);
        case 'b':
            freq = (int)notes::getNoteFromBase(7, 12);
        case 'n':
            freq = (int)notes::getNoteFromBase(9, 12);
        case 'm':
            freq = (int)notes::getNoteFromBase(11, 12);

        case 's':
            freq = (int)notes::getNoteFromBase(1, 12);
        case 'd':
            freq = (int)notes::getNoteFromBase(3, 12);
        case 'g':
            freq = (int)notes::getNoteFromBase(6, 12);
        case 'h':
            freq = (int)notes::getNoteFromBase(8, 12);
        case 'j':
            freq = (int)notes::getNoteFromBase(10, 12);
        case 'k':
            freq = (int)notes::getNoteFromBase(12, 12);

        case '1':
            freq = (int)notes::getNoteFromBase(1, 1);
        case '2':
            freq = (int)notes::getNoteFromBase(-1, 1);
        case '0':
            freq = (int)notes::getNoteFromBase(0, 1);

        case ' ':
            freq = (int)notes::getNoteFromBase(45, 12);

        default:
            return original;
    }
    return freq;
}
