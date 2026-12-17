module synthesizer;

import rl;
import std::math;
import notes;
import keyboard;

const int BUFFER_SIZE = 4096;
const int SAMPLE_RATE = 44100;
const int SAMPLE_SIZE = 32;
const float PI        = 3.141592653589793;

struct Sine
{
    //int curFreq; // ignore this
    //int index; // ignore this
    //double startTime; // ignore this

    float phase;
    int freq;
    float volume;
    float phaser;
}


fn void updateSine(
    AudioStream synth,
    Sine* sine,
    float[BUFFER_SIZE] buffer,
)
{
    if (rl::isAudioStreamProcessed(synth))
    {
        float phaseDelta = 2 * PI * sine.freq / SAMPLE_RATE;

        for (int i = 0; i < BUFFER_SIZE; i++)
        {
            sine.phase += phaseDelta;
            if (sine.phase >= 2 * PI) sine.phase -= 2.0f * PI;
            buffer[i] = math::sin(sine.phase + sine.phaser) * sine.volume;
        }
        rl::updateAudioStream(synth, &buffer[0], BUFFER_SIZE);
    }
}
