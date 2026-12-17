module main;

import rl;
import synthesizer;
import notes;
import keyboard;


fn int main(String[] args)
{
    // init rl
    rl::initWindow(800, 450, "bob");
    rl::initAudioDevice();

    // config
    rl::setTargetFPS(120);
    rl::setExitKey(rl::Key.KEY_ESCAPE);
    //rl::toggleFullscreen();

    defer // close rl
    {
        rl::closeAudioDevice();
        rl::closeWindow();
    }

    float[synthesizer::BUFFER_SIZE] buffer = {};
    rl::setAudioStreamBufferSizeDefault(synthesizer::BUFFER_SIZE);

    AudioStream synth = rl::loadAudioStream(
        synthesizer::SAMPLE_RATE,
        synthesizer::SAMPLE_SIZE,
        1
    );
    defer rl::unloadAudioStream(synth);

    float pan = 0.0;
    Sine sine = {
        .freq = notes::BASE_FREQ,
        .volume = 1.00f,
        .phaser = 0,
    };

    rl::setAudioStreamPan(synth, pan);
    rl::playAudioStream(synth);

    // main loop
    while (!rl::windowShouldClose())
    {
        // input
        if (rl::isKeyPressed(rl::Key.KEY_F11)) rl::toggleFullscreen();
        sine.freq = keyboard::getKeyboarInput(sine.freq);

        // synth
        synthesizer::updateSine(synth, &sine, buffer, rl::getTime());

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
