module BarrelCalc(
    input [0:9] X,
    input [0:9] Y
);
reg [95999:0] points [0:3];

//New X and Y after figuring out what the value needs to be at all of the points.
reg [95999:0] pointsNX [0:3];
reg [95999:0] pointsNY [0:3];


