// sound files (replace with your own .aif or .wav)
"/Users/kalmoyet/Desktop/Klork Final/SNARE1.wav" => string filename1;
"/Users/kalmoyet/Desktop/Klork Final/inferno_kick.wav" => string filename2;
"/Users/kalmoyet/Desktop/Klork Final/SNARE3.wav" => string filename3;
"/Users/kalmoyet/Desktop/Klork Final/Metal tom 3.wav" => string filename4;
"/Users/kalmoyet/Desktop/Klork Final/black-metal-crash.wav" => string filename5;
"/Users/kalmoyet/Desktop/Klork Final/Fate_kick.wav" => string filename6;

// the patch 
SndBuf buf1 => dac;
SndBuf buf2 => dac;
SndBuf buf3 => dac;
SndBuf buf4 => dac;
SndBuf buf5 => dac;
SndBuf buf6 => dac;

// load the file
filename1 => buf1.read;
filename2 => buf2.read;
filename3 => buf3.read;
filename4 => buf4.read;
filename5 => buf5.read;
filename6 => buf6.read;

TriOsc s => dac; 
[48, 48, 48, 84, 84, 87, 87, 89, 89, 90,90, 89, 89, 87,87, 84,84, 84, 0, 82, 86, 84, 84, 0,0,0,0,43,43,48,48,48,48,84,84,87,87,89,89,90,90,89,89,87,87,90,90,0,0,90,89,87,90,89,87,0] @=> int notes[]; 
for (0 => int i; i < notes.cap(); 1 +=> i) { // basic for loop
    Std.mtof(notes[i]) => s.freq; // set freq by midi notes
    155::ms => now;
} // end while(true)




// time loop
// 05.ck : time, now, duration

// time + duration
now + 1::second => time later;

// time loop
while( now < later )
{
    // print out the time
    <<<now>>>;
    // advance time
    1::second => now;
}

<<<"weeeeee!">>>;



while( true ) {
    Math.random2(0,2) => int chance;
    if (chance) {
        0 => buf1.pos;
        Math.random2f(.2,.5) => buf1.gain;
        Math.random2f(7,1.5) => buf1.rate;
    }
    else {
        0 => buf2.pos;
        Math.random2f(.2,.5) => buf2.gain;
        Math.random2f(7,3) => buf2.rate;
    }
  
      0 => buf3.pos;
        Math.random2f(.2,.5) => buf3.gain;
        Math.random2f(10,1.5) => buf3.rate;
    
    // 0 => buf4.pos;
        Math.random2f(.2,.5) => buf4.gain;
        Math.random2f(5,1.5) => buf4.rate;
    
     0 => buf5.pos;
        Math.random2f(2,.8) => buf5.gain;
        Math.random2f(9,7) => buf5.rate;
    
     0 => buf6.pos;
        Math.random2f(.02,.5) => buf6.gain;
        Math.random2f(.5,1.5) => buf6.rate;
        
    150::ms => now;
} // end while(true)



// demo0.ck
// basic demo showing time and duration

5::second + now => time laters;

while( now < laters )
{
    <<<now>>>;
    1::second => now;
}

<<<now>>>;
Step g =>dac; float x; while(samp =>now) {((x*2 +(now/200::ms) $int % 64) % 9000 =>x)/ 15000 - 1 =>g.next;
}


