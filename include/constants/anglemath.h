#ifndef GUARD_CONSTANTS_ANGLE_MATH_H
#define GUARD_CONSTANTS_ANGLE_MATH_H

/*
    Note: Angular directions are held in Binary Angular Measurement.
    A few different variations are listed here, to allow for better
    context/comprehension and for desired precision.

    A 'turn' and a 'direction' might have the same angle value, but
    a different contextual meaning.
*/

// Converts from degrees to Binary Angular Measurement
// Expects 2 decimal places of precision
#define DEG_TO_BAM(deg) ((uint16_t)(((deg) * 65536.0/360.0) +0.5))

#define DIRECTION_ANGLE_RIGHT 0X0000
#define DIRECTION_ANGLE_UP  0X4000
#define DIRECTION_ANGLE_LEFT 0X8000
#define DIRECTION_ANGLE_DOWN 0XC000

//Note: Binary Angular Measurement. Used for directions/turns.
//Starting with 0 (right, if directional), each 0x100 adds 1/256 of a full
//rotation, moving counterclockwise
//
//For reference:
// 0: Right | no turn,       32: UpRight   | 1/16th turn CCW,
// 64: Up    | 1/8 turn CCW, 96: UpLeft    | 3/16 turn CCW,
// 128: Left  | 1/2 turn,    160: Downleft  | 3/16 turn CW,
// 192: Down | 1/4 turn CW,  224: DownRight |1/16 turn CW
// 256: Right | full rotation
#define BAM_256THS(ticks) (ticks * 0x100)

//Note: Binary Angular Measurement. Used for directions/turns
//Starting with 0 (right, if directional), each 0x1000 adds 1/16 of a full
//rotation, moving counterclockwise
//
//For reference:
// 0: Right | no turn,      2: UpRight   | 1/16th turn CCW,
// 4: Up    | 1/8 turn CCW, 6: UpLeft    | 3/16 turn CCW,
// 8: Left  | 1/2 turn,    10: Downleft  | 3/16 turn CW,
// 12: Down | 1/4 turn CW, 14: DownRight |1/16 turn CW
#define BAM_16THS(ticks) (ticks * 0x1000)

// Aka: Up + Right
#define ANGLE_45 BAM_16THS(2)
#define ANGLE_90 BAM_16THS(4)
#define ANGLE_180 BAM_16THS(8)
#define ANGLE_360 BAM_16THS(16)

// Note: Best Aproximation; not exact. 119.998 degrees vs 120.
#define BAM_THIRD_TURN      0x5555

#define BAM_SIXTEENTH_TURN  BAM_16THS(1)
#define BAM_EIGHTH_TURN     BAM_16THS(2)
#define BAM_QUARTER_TURN    BAM_16THS(4)

#endif //GUARD_CONSTANTS_ANGLE_MATH_H