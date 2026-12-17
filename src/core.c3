module core;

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
    int curFreq; // ignore this
    int freq; // you'll want to set this to your freq
    int index;
    double startTime;
    float volume;
}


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

    float pan    = 0.0;
    Sine sine    = {
        .curFreq = 440, .freq = notes::BASE_FREQ, .index = 0, .startTime = 0,
        .volume = 0.25f
    };
    float phaser = 1.0;

    rl::setAudioStreamPan(synth, pan);
    rl::playAudioStream(synth);

    // main loop
    while (!rl::windowShouldClose())
    {
        if (rl::isKeyPressed(rl::Key.KEY_F11)) rl::toggleFullscreen();
        sine.freq = keyboard::getKeyboarInput(sine.freq);

        // sound
        if (rl::isAudioStreamProcessed(synth))
        {
            for (int i = 0; i < BUFFER_SIZE; i++)
            {
                int wavelength = SAMPLE_RATE / sine.curFreq;

                float phase = 2 * PI * sine.index++ / (float)wavelength;
                buffer[i] = math::sin(phase * phaser) * sine.volume;
                //phaser *= 1.00001;

                if (sine.index >= wavelength)
                {
                    sine.curFreq = sine.freq;
                    sine.index = 0;
                    sine.startTime = rl::getTime();
                }
            }
            rl::updateAudioStream(synth, &buffer[0], BUFFER_SIZE);
        }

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
