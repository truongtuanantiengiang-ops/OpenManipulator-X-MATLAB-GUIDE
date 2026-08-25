clc; clear;
syms theta1 d2 d3 d1 real

% --- 1. Khai báo PI chuẩn toán học ---
pi_sym = sym('pi');

% --- 2. Tính toán các ma trận (Giữ nguyên hàm của bạn) ---
% Khâu 1: alpha = -90 độ
A1 = getA_DH(theta1, d1, 0, -pi_sym/2);

% Khâu 2: theta = -90 độ, alpha = 90 độ
A2 = getA_DH(-pi_sym/2, d2, 0, pi_sym/2);

% Khâu 3: tịnh tiến d3
A3 = getA_DH(0, d3, 0, 0);

% --- 3. Nhân ma trận ---
T_03 = A1 * A2 * A3;

% --- 4. BƯỚC QUAN TRỌNG: "DỌN DẸP" KẾT QUẢ ---
% Ép MATLAB thay thế cos(pi/2) = 0 và sin(pi/2) = 1
% Thay cả trường hợp âm (-pi/2)
clean_rule = {cos(pi_sym/2), sin(pi_sym/2), cos(-pi_sym/2), sin(-pi_sym/2)};
value_rule = {0,             1,             0,              -1};

% Áp dụng quy tắc thay thế vào T_03
T_03_Clean = subs(T_03, clean_rule, value_rule);
T_03_Clean = simplify(T_03_Clean); % Rút gọn lần cuối

% --- 5. Hiển thị kết quả ---
disp('--- Ma trận T_03 cuối cùng (Đã rút gọn) ---');
pretty(T_03_Clean);

% Trích xuất tọa độ để bạn dễ nhìn
Px = T_03_Clean(1,4);
Py = T_03_Clean(2,4);
Pz = T_03_Clean(3,4);

disp('--- Tọa độ đầu cuối (Px, Py, Pz) ---');
fprintf('Px = %s\n', char(Px));
fprintf('Py = %s\n', char(Py));
fprintf('Pz = %s\n', char(Pz));