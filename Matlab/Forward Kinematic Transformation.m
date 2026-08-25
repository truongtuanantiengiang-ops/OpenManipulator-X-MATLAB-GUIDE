clear; clc;
syms theta1 theta2 theta3 theta4 ...
     a2 a3 a4 d1  ap real

% ===== A0_1 =====
A01 = [ cos(theta1)   0   sin(theta1)    0;
        sin(theta1)   0  -cos(theta1)    0;
              0       1        0        d1;
              0       0        0         1];

% ===== A1_2 =====  (θ2 + 90°)
A12 = [ cos(theta2+pi/2)   -sin(theta2+pi/2)    0     a2*cos(theta2+pi/2);
        sin(theta2+pi/2)    cos(theta2+pi/2)   0     a2*sin(theta2+pi/2);
              0                   0             1             0;
              0                   0             0             1];

% Simplify A12 to match the matrix in image
A12 = simplify(A12);

% ===== A2_3 =====  (there is a -a' and di in image)
A23 = [ 0   1   0    0;
       -1   0   0   -ap;
        0   0   1    0;
        0   0   0    1];

% ===== A3_4 =====
A34 = [ cos(theta3)   -sin(theta3)    0    a3*cos(theta3);
        sin(theta3)    cos(theta3)    0    a3*sin(theta3);
            0               0         1            0;
            0               0         0            1];

% ===== A4_5 =====
A45 = [ cos(theta4)   -sin(theta4)    0    a4*cos(theta4);
        sin(theta4)    cos(theta4)    0    a4*sin(theta4);
            0               0         1            0;
            0               0         0            1];

% ===== Compute total T =====
T = simplify(A01 * A12 * A23 * A34 * A45)
