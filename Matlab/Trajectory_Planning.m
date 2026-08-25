
function [P_traj, V_traj, A_traj, Time] = Trajectory_Planning(q_start, q_end, v_max, a_max, dt)
% Tính toán quỹ đạo hình thang cho một trục
% q_start: vị trí bắt đầu (rad)
% q_end: vị trí kết thúc (rad)
% v_max: vận tốc tối đa (rad/s)
% a_max: gia tốc tối đa (rad/s^2)
% dt: bước thời gian (s)

    delta_q = q_end - q_start;
    s = sign(delta_q); % Xác định hướng chuyển động
    delta_q = abs(delta_q);

    % Tính toán thời gian
    t_a = v_max / a_max;       % Thời gian tăng/giảm tốc (t1)
    d_a = 0.5 * a_max * t_a^2; % Quãng đường tăng/giảm tốc (d1)
    
    if delta_q > 2 * d_a
        % Quỹ đạo hình thang
        t_v = (delta_q - 2 * d_a) / v_max; % Thời gian chuyển động đều (t2 - t1)
        t_total = 2 * t_a + t_v;
        t1 = t_a;
        t2 = t_a + t_v;
        t3 = t_total;
    else
        % Quỹ đạo tam giác (v_max không đạt được)
        t_total = sqrt(4 * delta_q / a_max) / 2;
        v_max = a_max * t_total;
        t_a = t_total;
        t_total = 2 * t_total;
        t_v = 0;
        t1 = t_a;
        t2 = t1;
        t3 = t_total;
    end

    Time = 0:dt:t_total;
    N = length(Time);
    P_traj = zeros(1, N);
    V_traj = zeros(1, N);
    A_traj = zeros(1, N);
    
    for i = 1:N
        t = Time(i);
        
        if t < t1 % Tăng tốc (0 <= t < t1)
            p = 0.5 * a_max * t^2;
            v = a_max * t;
            a = a_max;
        elseif t < t2 % Vận tốc đều (t1 <= t < t2)
            p = d_a + v_max * (t - t1);
            v = v_max;
            a = 0;
        elseif t < t3 % Giảm tốc (t2 <= t < t3)
            p = delta_q - 0.5 * a_max * (t3 - t)^2;
            v = a_max * (t3 - t);
            a = -a_max;
        else % Sau khi kết thúc (t >= t3)
            p = delta_q;
            v = 0;
            a = 0;
        end
        
        P_traj(i) = q_start + s * p;
        V_traj(i) = s * v;
        A_traj(i) = s * a;
    end
end