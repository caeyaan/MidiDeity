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
    double time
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


/*
fn int main(String[] args)
{
    // init rl
    rl::initWindow(800, 450, "bob");
    rl::initAudioDevice();

    // config
    rl::setTargetFPS(120);
    rl::setExitKey(rl::Key.KEY_ESCAPE);
    rl::toggleFullscreen();

    defer // close rl
    {
        rl::closeAudioDevice();
        rl::closeWindow();
    }

    float[BUFFER_SIZE] buffer = {};
    rl::setAudioStreamBufferSizeDefault(BUFFER_SIZE);

    AudioStream synth = rl::loadAudioStream(SAMPLE_RATE, SAMPLE_SIZE, 1);
    defer rl::unloadAudioStream(synth);

    float pan  = 0.0;
    Sine sine  = {
        .curFreq = 440, .freq = notes::BASE_FREQ, .index = 0, .startTime = 0,
        .volume = 1.25f
    };
    int phaser = 110000000;

    rl::setAudioStreamPan(synth, pan);
    rl::playAudioStream(synth);

    // main loop
    while (!rl::windowShouldClose())
    {
        if (rl::isKeyPressed(rl::Key.KEY_F11)) rl::toggleFullscreen();
        sine.freq = keyboard::getKeyboarInput(sine.freq);


        // draw
        rl::beginDrawing();
        {
            rl::clearBackground(rl::Hue.BLACK);
            rl::drawText("Hello", 40, 36, 800, rl::getColor(0xFFFFFFFF));
        }
        rl::endDrawing();
    }
    return 0;
}
*/
