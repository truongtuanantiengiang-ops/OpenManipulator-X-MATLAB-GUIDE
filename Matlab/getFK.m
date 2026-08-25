function [T4, roll, pitch, yaw] = getFK(Th_1, Th_2, Th_3, Th_4, a_p, a2, a3, a4, d1)
    A1 = getA_DH(Th_1, d1, 0, pi/2);
    A2 = getA_DH(Th_2+pi/2, 0, a2, 0);
    A_p = getA_DH(-pi/2, 0, a_p, 0);
    A3 = getA_DH(Th_3, 0, a3, 0);
    A4 = getA_DH(Th_4, 0, a4, 0);
    T4 = A1*A2*A_p*A3*A4;

    R = T4(1:3,1:3);
    pitch = atan2(-R(3,1), sqrt(R(3,2)^2 + R(3,3)^2));
    if pitch == pi/2
        yaw = 0;
        roll = atan2(R(1,2), R(2,2));
    elseif pitch == -pi/2
        yaw = 0;
        roll = -atan2(R(1,2), R(2,2));
    else
        roll = atan2(R(3,2), R(3,3));
        yaw  = atan2(R(2,1), R(1,1));
    end
end
