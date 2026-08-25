function Draw_Workspace(ax) 
    % --- 1. Thông số hình học ---
    d1 = 0.077;
    a2 = 0.128;
    a3 = 0.124;
    a4 = 0.126; % Dùng a4 = 0.126 theo logic kiểm tra
    
    % Giới hạn tối đa và tối thiểu
    R_max = a2 + a3 + a4; % R_max = 0.382 m (Giới hạn trên L)
    R_min = abs(a2 - a3 - a4); % R_min = 0.122 m (Giới hạn dưới L / Vùng chết)
    
    % Giới hạn chiều cao
    Z_min_safe = 0.0; % Giả sử robot không xuống dưới Z=0
    
    % --- 2. Vẽ Biên Giới Hạn Tối Đa (Hình cầu R_max) ---
    r_sphere_max = R_max; 
    [u,v] = meshgrid(linspace(0,2*pi,50),linspace(0,pi,50)); 
    x_max = r_sphere_max.*cos(u).*sin(v); 
    y_max = r_sphere_max.*sin(u).*sin(v); 
    z_max = r_sphere_max.*cos(v) + d1; % Tâm tại Z=d1
    
    color = [0 0.5 1]; % Màu xanh nhạt
    
    % Vẽ bề mặt tối đa
    surf(ax, x_max, y_max, z_max, 'EdgeColor','none','Facecolor',color,'Facealpha',0.1, 'DisplayName', 'R Max');
    
    % --- 3. Vẽ Biên Giới Hạn Tối Thiểu (Khoét Vùng chết R_min) ---
    r_sphere_min = R_min;
    
    % Tạo bề mặt hình cầu R_min (vùng chết bên trong)
    x_min = r_sphere_min.*cos(u).*sin(v); 
    y_min = r_sphere_min.*sin(u).*sin(v); 
    z_min = r_sphere_min.*cos(v) + d1; % Tâm tại Z=d1
    
    color_min = [1 0.5 0]; % Màu cam (min)
    
    % Vẽ bề mặt tối thiểu (Vùng chết)
   
    surf(ax, x_min, y_min, z_min, 'EdgeColor','none','Facecolor',color_min,'Facealpha',0.2, 'DisplayName', 'R Min/Dead Zone');
    
    % --- 4. Cắt Giới Hạn Chiều Cao Z (Nếu cần) ---
    
    % Thêm một mặt phẳng ở Z = Z_min_safe (Mặt bàn)
    R_grid = linspace(-R_max, R_max, 10);
    [X_plane, Y_plane] = meshgrid(R_grid, R_grid);
    Z_plane = ones(size(X_plane)) * Z_min_safe;
    surf(ax, X_plane, Y_plane, Z_plane, 'EdgeColor','k','Facecolor',[0.7 0.7 0.7],'Facealpha',0.3, 'DisplayName', 'Z Min Plane');
    
end