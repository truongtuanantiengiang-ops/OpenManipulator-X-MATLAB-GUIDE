function draw_robot(ax, theta, a_p, a2, a3, a4, d1)
  
    axes(ax);
    cla(ax);

    % --- Tính ma trận biến đổi ---
    Th_1 = theta(1); Th_2 = theta(2); Th_3 = theta(3); Th_4 = theta(4);
    A1 = getA_DH(Th_1, d1, 0, pi/2);
    A2 = getA_DH(Th_2+pi/2, 0, a2, 0);
    A_p = getA_DH(-pi/2, 0, a_p, 0);
    A3 = getA_DH(Th_3, 0, a3, 0);
    A4 = getA_DH(Th_4, 0, a4, 0);

    % --- Ma trận tại từng khớp ---
    T{1} = A1;
    T{2} = A1*A2;
    T{3} = A1*A2*A_p;
    T{4} = A1*A2*A_p*A3;
    T{5} = A1*A2*A_p*A3*A4;

    % --- Tính vị trí ---
    for i = 1:length(T)
    X(i+1) = T{i}(1,4);
    Y(i+1) = T{i}(2,4);
    Z(i+1) = T{i}(3,4);
    end
    X(1) = 0; Y(1) = 0; Z(1) = 0;

    % --- Vẽ robot ---
    hold(ax, 'on');
    % --- GỌI HÀM VẼ WORKSPACE ---
    Draw_Workspace(ax);
    plot3(ax, X, Y, Z, 'k-', 'LineWidth', 4);
    scatter3(ax, X(1:end), Y(1:end), Z(1:end), 60, 'filled', 'c');

    % --- Vẽ đế  ---
    r_base = 0.04; % Bán kính đế 
    h_base = 0.03; % Chiều cao đế 
    draw_cylinder(ax, [0, 0, h_base/2], r_base, h_base, 'FaceColor', [0.7 0.7 0.7], 'FaceAlpha', 0.8, 'EdgeColor', 'k');

    % --- Vẽ trục tọa độ tại mỗi khớp ---
    scale = 0.05; % độ dài trục
    for i = 1:length(T)
        origin = T{i}(1:3,4);
        R = T{i}(1:3,1:3);
        quiver3(ax, origin(1), origin(2), origin(3), R(1,1)*scale, R(2,1)*scale, R(3,1)*scale, 'r', 'LineWidth', 1.5); % X
        quiver3(ax, origin(1), origin(2), origin(3), R(1,2)*scale, R(2,2)*scale, R(3,2)*scale, 'g', 'LineWidth', 1.5); % Y
        quiver3(ax, origin(1), origin(2), origin(3), R(1,3)*scale, R(2,3)*scale, R(3,3)*scale, 'b', 'LineWidth', 1.5); % Z
    end

    % --- Trục tổng thể ---
    xlabel(ax,'X (m)'); ylabel(ax,'Y (m)'); zlabel(ax,'Z (m)');
    grid(ax,'on'); view(ax,[45 30]);
    title(ax,'Manipulator-X');
    axis(ax, [-0.5 0.5 -0.5 0.5 -0.2 0.5]); % cố định hệ trục

    % --- Hàm phụ: Vẽ hình trụ (Cylinder) ---
function draw_cylinder(ax, center, radius, height, varargin)
    % center: [x, y, z] tâm của hình trụ
    % radius: bán kính
    % height: chiều cao
    % varargin: các thuộc tính bổ sung (FaceColor, EdgeColor, ...)

    % Số điểm quanh chu vi
    num_points = 50;
    [X, Y, Z] = cylinder(radius, num_points);
    Z = Z * height;

    % Dịch chuyển và xoay (đảm bảo trục trụ dọc theo trục Z)
    X = X + center(1);
    Y = Y + center(2);
    Z = Z + center(3) - height/2; % Điều chỉnh để tâm ở center(3)

    % Vẽ mặt bên
    surf(ax, X, Y, Z, 'Parent', ax, 'FaceLighting', 'phong', varargin{:});

    % Vẽ mặt đáy (Top Cap)
    patch(ax, X(2,:), Y(2,:), Z(2,:), ones(1, num_points+1), varargin{:});

    % Vẽ mặt trên (Bottom Cap)
    patch(ax, X(1,:), Y(1,:), Z(1,:), ones(1, num_points+1), varargin{:});
end
end
