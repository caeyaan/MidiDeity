module notes;
import std::math;

const int BASE_FREQ = 440;
int octave;

fn float getNoteFromBase(int index, int count)
{
    float ratio = math::pow(2, 1f / count); // nth roth of 2;
    return BASE_FREQ * math::pow(ratio, index + octave * 12);
}
