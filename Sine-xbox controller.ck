Hid xbox;
HidMsg msg;

// xbox remote
0 => int device;
if( me.args() ) me.arg(0) => Std.atoi => device;

if( !xbox.openJoystick( device ) ) me.exit();

<<< "joystick '" + xbox.name() + "' ready", "" >>>;




// patch


Phasor n =>BiQuad f => Envelope e => Pan2 p => dac;

//biquad allows pitches to change
// set biquad pole radius
.87 => f.prad;
// set biquad gain
.05 => f.gain;
// set equal zeros
1 => f.eqzs;

0.0 => float t;

// set gain
3 => n.gain;
// attack
20::ms => e.duration;

// variables
0 => float value;
1 => float factor;
0 => float q;
0 => int count;

// initialize
set( value, factor, q );

// infinite time loop
while( true )
{
    // wait on event
    xbox => now;
    // recv message
    while( xbox.recv( msg ) )
    {
        // L stick: map to pan
        if( msg.isAxisMotion() && msg.which == 0 )msg.axisPosition => value;
            else if( msg.which == 1 ) msg.axisPosition => factor;
            else if( msg.which == 2 ) msg.axisPosition => q;
        { msg.axisPosition => p.pan; }
        
        // R sitck: map to pfreq
        if( msg.isAxisMotion() && msg.which == 1 )msg.axisPosition => value;
            else if( msg.which == 1 ) msg.axisPosition => factor;
            else if( msg.which == 2 ) msg.axisPosition => q;

        { -msg.axisPosition => value; set( value, factor, q ); } 
                
        // axis 2: map to Q
        if( msg.isAxisMotion() && msg.which == 2 )
        { msg.axisPosition => q; set( value, factor, q ); }
        
        // button down (any)
        if( msg.isButtonDown()  )
        { count++; if( count ) e.keyOn(); msg.which + 1 => factor; set( value, factor, q ); }
        
        // button up (any)
        if( msg.isButtonUp() )
        { count--; if( !count ) e.keyOff(); }
    }
}

fun void set( float value, float factor, float q )
{
    
(value * 300 + 480) * factor => f.pfreq; 
    
    // buttons change pitch
    if( q >= 0 )
    { .99+.009*(Math.pow(2,q)-1) => f.prad; .25+.5*(1-q) => e.gain; }
    else
    { .99-.09*(Math.pow(2,-q)-1) => f.prad; 1 => e.gain; }
    

    
    if( count )
        <<< "pan:", p.pan(), "modulator:", n.freq() >>>;
}

