function varargout = Forward_Inverse(varargin)
% FORWARD_INVERSE MATLAB code for Forward_Inverse.fig
%      FORWARD_INVERSE, by itself, creates a new FORWARD_INVERSE or raises the existing
%      singleton*.
%
%      H = FORWARD_INVERSE returns the handle to a new FORWARD_INVERSE or the handle to
%      the existing singleton*.
%
%      FORWARD_INVERSE('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in FORWARD_INVERSE.M with the given input arguments.
%
%      FORWARD_INVERSE('Property','Value',...) creates a new FORWARD_INVERSE or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before Forward_Inverse_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to Forward_Inverse_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help Forward_Inverse

% Last Modified by GUIDE v2.5 26-Nov-2025 09:58:42

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @Forward_Inverse_OpeningFcn, ...
                   'gui_OutputFcn',  @Forward_Inverse_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before Forward_Inverse is made visible.
function Forward_Inverse_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to Forward_Inverse (see VARARGIN)

% Choose default command line output for Forward_Inverse
handles.output = hObject;
global old_Th_1 old_Th_2 old_Th_3 old_Th_4;
old_Th_1 = 0;
old_Th_2 = 0;
old_Th_3 = 0;
old_Th_4 = 0;
% Update handles structure
guidata(hObject, handles);

% UIWAIT makes Forward_Inverse wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = Forward_Inverse_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;



function Theta_2_Callback(hObject, eventdata, handles)
% hObject    handle to Theta_2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Theta_2 as text
%        str2double(get(hObject,'String')) returns contents of Theta_2 as a double


% --- Executes during object creation, after setting all properties.
function Theta_2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Theta_2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function Theta_3_Callback(hObject, eventdata, handles)
% hObject    handle to Theta_3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Theta_3 as text
%        str2double(get(hObject,'String')) returns contents of Theta_3 as a double


% --- Executes during object creation, after setting all properties.
function Theta_3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Theta_3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function Theta_4_Callback(hObject, eventdata, handles)
% hObject    handle to Theta_4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Theta_4 as text
%        str2double(get(hObject,'String')) returns contents of Theta_4 as a double


% --- Executes during object creation, after setting all properties.
function Theta_4_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Theta_4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function Theta_1_Callback(hObject, eventdata, handles)
% hObject    handle to Theta_1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Theta_1 as text
%        str2double(get(hObject,'String')) returns contents of Theta_1 as a double


% --- Executes during object creation, after setting all properties.
function Theta_1_CreateFcn(hObject, ~, handles)
% hObject    handle to Theta_1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in btn_Forward.
function btn_Forward_Callback(hObject, eventdata, handles)

global old_Th_1 old_Th_2 old_Th_3 old_Th_4;

% --- 1. Đọc giá trị góc ĐÍCH từ GUI và Hằng số
% Đọc giá trị góc ĐÍCH từ GUI
Th_1_new = str2double(handles.Theta_1.String) * pi/180;
Th_2_new = str2double(handles.Theta_2.String) * pi/180;
Th_3_new = str2double(handles.Theta_3.String) * pi/180;
Th_4_new = str2double(handles.Theta_4.String) * pi/180;

% Hằng số DH
a_p = 0.024; a2  = 0.128; a3  = 0.124; a4  = 0.126; d1  = 0.077;

% --- 2. Khởi tạo Animation
N = 30; % Tăng số bước (N=30) để chuyển động mượt hơn
set(handles.btn_Forward,'Enable','off','String','Running...');

% Lấy giá trị góc HIỆN TẠI (vị trí cũ) để nội suy.
% Dùng các biến tạm để đảm bảo các giá trị global cũ không bị thay đổi.
Th_1_old = old_Th_1;
Th_2_old = old_Th_2;
Th_3_old = old_Th_3;
Th_4_old = old_Th_4;

% --- 3. Vòng lặp Animation (chỉ chứa LỆNH VẼ)
for k = 1:N
    % Góc tại bước hiện tại (Nội suy tuyến tính)
    T1_ = Th_1_old + (Th_1_new - Th_1_old)*k/N;
    T2_ = Th_2_old + (Th_2_new - Th_2_old)*k/N;
    T3_ = Th_3_old + (Th_3_new - Th_3_old)*k/N;
    T4_ = Th_4_old + (Th_4_new - Th_4_old)*k/N;
    
    % --- Gọi hàm vẽ robot tại bước này
    draw_robot(handles.axes1, [T1_ T2_ T3_ T4_], a_p, a2, a3, a4, d1);
    
    % Yêu cầu GUI cập nhật ngay lập tức và tạo độ trễ nhỏ
    drawnow;
    pause(0.001); % Giữ mức trễ nhỏ để mắt có thể nhận biết chuyển động
end

% --- 4. Cập nhật góc CUỐI CÙNG (Sau khi animation kết thúc)
old_Th_1 = Th_1_new;
old_Th_2 = Th_2_new;
old_Th_3 = Th_3_new;
old_Th_4 = Th_4_new;

% --- 5. Hiển thị ra Gui (Chỉ thực hiện MỘT LẦN ở cuối hàm)
[T4, roll, pitch, yaw] = getFK(Th_1_new, Th_2_new, Th_3_new, Th_4_new, a_p, a2, a3, a4, d1);
handles.Pos_X.String = num2str(T4(1,4), '%.2f');
handles.Pos_Y.String = num2str(T4(2,4), '%.2f');
handles.Pos_Z.String = num2str(T4(3,4), '%.2f');
handles.Roll.String  = num2str(rad2deg(roll), '%.2f');
handles.Pitch.String = num2str(rad2deg(pitch), '%.2f');
handles.Yaw.String   = num2str(rad2deg(yaw), '%.2f');

% --- 6. Kết thúc và Khôi phục nút
set(handles.btn_Forward,'Enable','on','String','FK');

function Pos_Z_Callback(hObject, eventdata, handles)
% hObject    handle to Pos_Z (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Pos_Z as text
%        str2double(get(hObject,'String')) returns contents of Pos_Z as a double


% --- Executes during object creation, after setting all properties.
function Pos_Z_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Pos_Z (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end

function Pos_Y_Callback(hObject, eventdata, handles)
% hObject    handle to Pos_X (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Pos_X as text
%        str2double(get(hObject,'String')) returns contents of Pos_X as a double


% --- Executes during object creation, after setting all properties.
function Pos_Y_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Pos_X (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function Roll_Callback(hObject, eventdata, handles)
% hObject    handle to Roll (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Roll as text
%        str2double(get(hObject,'String')) returns contents of Roll as a double


% --- Executes during object creation, after setting all properties.
function Roll_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Roll (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


function Pos_X_Callback(hObject, eventdata, handles)
% hObject    handle to Pos_X (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Pos_X as text
%        str2double(get(hObject,'String')) returns contents of Pos_X as a double


% --- Executes during object creation, after setting all properties.
function Pos_X_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Pos_X (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function Pitch_Callback(hObject, eventdata, handles)
% hObject    handle to Pitch (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Pitch as text
%        str2double(get(hObject,'String')) returns contents of Pitch as a double


% --- Executes during object creation, after setting all properties.
function Pitch_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Pitch (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function Yaw_Callback(hObject, eventdata, handles)
% hObject    handle to Yaw (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Yaw as text
%        str2double(get(hObject,'String')) returns contents of Yaw as a double


% --- Executes during object creation, after setting all properties.
function Yaw_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Yaw (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in btn_Inverse.
function btn_Inverse_Callback(hObject, eventdata, handles)
% hObject    handle to btn_Inverse (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global old_Th_1 old_Th_2 old_Th_3 old_Th_4;

% --- 1. Lấy dữ liệu từ GUI và Thông số hình học
Px = str2double(get(handles.Pos_X, 'String'));
Py = str2double(get(handles.Pos_Y, 'String'));
Pz = str2double(get(handles.Pos_Z, 'String'));
% angle_pitch là góc của tay robot (θ2 + θ3 + θ4) so với trục X ngang
pitch_angle = deg2rad(str2double(get(handles.pitch_angle, 'String'))); % θ234
% Thông số hình học (m)
a_p = 0.024; a2  = 0.128; a3  = 0.124; a4  = 0.126; d1  = 0.077;

% ---  LOGIC KIỂM TRA WORKSPACE  ---
    
    % Tính khoảng cách ngang từ trục Z0
    R_xy = sqrt(Px^2 + Py^2);
    
    % Tầm với tối đa của các link (giới hạn trên)
    R_max_link = a2 + a3 + a4; % R_max = 0.382 m
    
    % Tầm với tối thiểu của các link (giới hạn dưới/vùng chết)
    R_min_link = abs(a2 - a3 - a4); % |0.128 - 0.124 - 0.126| = 0.122 m
    
    % Tính khoảng cách từ vai robot (0, 0, d1) đến điểm P
    L = sqrt(R_xy^2 + (Pz - d1)^2);
    
    % Giới hạn chiều cao an toàn (Z_min_safe)
    Z_min_safe = 0.0; 
    
    % Giới hạn chiều cao tối đa (Z_max)
    Z_max = d1 + R_max_link;
    
    % Thực hiện kiểm tra
    is_inside = true; % Giả định ban đầu là nằm trong
    
    if L > R_max_link || L < R_min_link
        % Nằm ngoài tầm với tối đa hoặc nằm trong vùng chết
        is_inside = false;
    elseif Pz < Z_min_safe || Pz > Z_max
        % Nằm ngoài giới hạn chiều cao
        is_inside = false;
    end
    
    if is_inside   
    else
        set(handles.Error, 'String', 'Vị trí EF nằm ngoài Workspace.');
        return; 
    end
%% --- Tính toán động học nghịch (IK) ---
% ... [Giữ nguyên phần tính toán IK từ bước 1) đến 5)] ...

% 1) Góc θ1
Th_1_new = atan2(Py, Px);
% 2) Tính A và B
B = Pz - d1 - a4*sin(pitch_angle);
if abs(cos(Th_1_new)) > 1e-6   % dùng Px nếu cosθ1 khác 0
    A = (Px / cos(Th_1_new)) - a4*cos(pitch_angle);
else                       
    A = (Py / sin(Th_1_new)) - a4*cos(pitch_angle);
end
% 3) Tính θ2 từ hệ phương trình (dạng P*t^2 + Q*t + R = 0)
a = -2*a_p*A - 2*a2*B;     
b =  2*a2*A - 2*a_p*B;     
c =  A^2 + B^2 + a_p^2 + a2^2 - a3^2;     
P = c - a; Q = 2*b; R = a + c;
t_sol = [];
if abs(P) < 1e-9 % Nếu P gần bằng 0 (pt bậc nhất)
    if a == c  
        t_sol = -a/b;
    end
else % Trường hợp pt bậc 2
    Delta_prime = b^2 + a^2 - c^2; 
    if Delta_prime >= 0
        sqrt_Delta_prime = sqrt(Delta_prime);
        t1 = (-b + sqrt_Delta_prime) / (c - a);
        t2 = (-b - sqrt_Delta_prime) / (c - a);
        t_sol = [t1, t2];
    end
end

if isempty(t_sol) || ~isreal(t_sol)
    set(handles.Error, 'String', 'Không tìm thấy nghiệm thực cho θ2.');
    % Khôi phục nút bấm ngay nếu lỗi
    set(handles.btn_Inverse,'Enable','on','String','IK');
    return;
end
t_sol = t_sol(isfinite(t_sol));
% **Chọn nghiệm Elbow-down** (chọn nghiệm đầu tiên)
t = t_sol(1); 
Th_2_new = atan2(2*t/(1+t^2), (1-t^2)/(1+t^2));
% 4) Sau khi có θ2 → tìm θ3
C = (A - a_p*cos(Th_2_new) + a2*sin(Th_2_new))/a3;
D = (B - a_p*sin(Th_2_new) - a2*cos(Th_2_new))/a3;
% Clamp C và D
if C > 1, C = 1; end; if C < -1, C = -1; end;
% Th_3 = atan2(sin(θ2+θ3), cos(θ2+θ3)) - θ2
Th_3_new = atan2(D, C) - Th_2_new;
%Kiem tra gioi han theta2 và theta3
if Th_2_new < -pi/2 || Th_2_new > pi/2
    set(handles.Error, 'String', 'Góc Theta 2 nằm ngoài phạm vi cho phép [-90°, 90°]');
    set(handles.btn_Inverse,'Enable','on','String','IK');
    return;
end

if Th_3_new < -pi/2 || Th_3_new > pi/2
    set(handles.Error, 'String', 'Góc Theta 3 nằm ngoài phạm vi cho phép [-90°, 90°]');
    set(handles.btn_Inverse,'Enable','on','String','IK');
    return;
end
% 5) Tính θ4 từ góc pitch_angle:
Th_4_new = pitch_angle - Th_2_new - Th_3_new;

% Quy hoạch quỹ đạo Trajectory Planning
V_MAX = deg2rad(50);   % Vận tốc tối đa giả định (ví dụ: 50 độ/s)
A_MAX = deg2rad(100);  % Gia tốc tối đa giả định (ví dụ: 100 độ/s^2)
DT = 0.01;             % Bước thời gian (10ms)
N_plot = 5;            % Chọn 5/N_plot điểm để vẽ lên Robot (1: vẽ tất cả)
set(handles.btn_Inverse,'Enable','off','String','Running Trajectory...');

% Lấy giá trị góc HIỆN TẠI (vị trí cũ)
Th_old = [old_Th_1, old_Th_2, old_Th_3, old_Th_4];
Th_new = [Th_1_new, Th_2_new, Th_3_new, Th_4_new];

P_trajs = cell(1, 4);
V_trajs = cell(1, 4);
A_trajs = cell(1, 4);
Max_Time = 0;

% Tính toán quỹ đạo cho từng khớp (Joint)
for i = 1:4
    [P_trajs{i}, V_trajs{i}, A_trajs{i}, Time_i] = Trajectory_Planning(...
        Th_old(i), Th_new(i), V_MAX, A_MAX, DT);
    Max_Time = max(Max_Time, Time_i(end));
end

% Điều chỉnh các quỹ đạo để có cùng thời gian (Thêm điểm dừng)
All_Time = 0:DT:Max_Time;
N_steps = length(All_Time);
P_robot = zeros(N_steps, 4);
V_robot = zeros(N_steps, 4);
A_robot = zeros(N_steps, 4);

for i = 1:4
    L = length(P_trajs{i});
    P_robot(1:L, i) = P_trajs{i}';
    P_robot(L+1:N_steps, i) = P_trajs{i}(end); % Giữ vị trí cuối
    
    V_robot(1:L, i) = V_trajs{i}';
    V_robot(L+1:N_steps, i) = 0;               % Giữ vận tốc 0
    
    A_robot(1:L, i) = A_trajs{i}';
    A_robot(L+1:N_steps, i) = 0;               % Giữ gia tốc 0
end


% --- KHỞI TẠO ĐỒ THỊ QUỸ ĐẠO LÊN CÁC TRỤC (Chuẩn bị cho cập nhật động) ---
Time_plot = All_Time;
Y_pos_max = max(rad2deg(P_robot(:)));
Y_pos_min = min(rad2deg(P_robot(:)));
Y_vel_max = max(rad2deg(V_robot(:))) + 1;
Y_vel_min = min(rad2deg(V_robot(:))) - 1;
Y_acc_max = max(rad2deg(A_robot(:))) + 1;
Y_acc_min = min(rad2deg(A_robot(:))) - 1;

% --- Vị trí (Position) ---
axes(handles.axes2);
% Khởi tạo 4 đường vẽ, đặt XData, YData ban đầu là rỗng
h_pos = plot(Time_plot, rad2deg(P_robot), 'LineWidth', 1.5); hold off;
legend('\theta_1', '\theta_2', '\theta_3', '\theta_4', 'Location', 'best');
xlabel('Time (s)'); ylabel('Position (deg)'); grid on;
axis([0 Max_Time Y_pos_min Y_pos_max]); % Cố định trục Y
for i = 1:4; set(h_pos(i), 'XData', [], 'YData', []); end

% --- Vận tốc (Velocity) ---
axes(handles.axes3);
h_vel = plot(Time_plot, rad2deg(V_robot), 'LineWidth', 1.5); hold off;
legend('$\dot{\theta}_1$', '$\dot{\theta}_2$', '$\dot{\theta}_3$', '$\dot{\theta}_4$', 'Location', 'best', 'Interpreter', 'latex');
xlabel('Time (s)'); ylabel('Velocity (deg/s)'); grid on;
axis([0 Max_Time Y_vel_min Y_vel_max]);
for i = 1:4; set(h_vel(i), 'XData', [], 'YData', []); end

% --- Gia tốc (Acceleration) ---
axes(handles.axes4);
h_acc = plot(Time_plot, rad2deg(A_robot), 'LineWidth', 1.5); hold off;
legend('$\ddot{\theta}_1$', '$\ddot{\theta}_2$', '$\ddot{\theta}_3$', '$\ddot{\theta}_4$', 'Location', 'best', 'Interpreter', 'latex');
xlabel('Time (s)'); ylabel('Acceleration (deg/s^2)'); grid on;
axis([0 Max_Time Y_acc_min Y_acc_max]);
for i = 1:4; set(h_acc(i), 'XData', [], 'YData', []); end

% --- VẼ ANIMATION ROBOT VÀ CẬP NHẬT ĐỒ THỊ ĐỒNG THỜI ---
% Hằng số DH
a_p = 0.024; a2  = 0.128; a3  = 0.124; a4  = 0.126; d1  = 0.077;
% Vòng lặp Animation ĐỒNG THỜI CẬP NHẬT ĐỒ THỊ
for k = 1:N_plot:N_steps
    
    % Tính chỉ mục cuối cùng (k) cho mảng dữ liệu
    Current_Index = k;
    
    % --- 1. Animation Robot ---
    T_current = P_robot(k, :);
    draw_robot(handles.axes1, T_current, a_p, a2, a3, a4, d1);
    
    % --- 2. Cập nhật Đồ thị Quỹ đạo ---
    
    % Lấy dữ liệu X (Thời gian) và Y (Góc, Vận tốc, Gia tốc) đến bước hiện tại
    Current_Time = All_Time(1:Current_Index);
    Current_Pos = rad2deg(P_robot(1:Current_Index, :));
    Current_Vel = rad2deg(V_robot(1:Current_Index, :));
    Current_Acc = rad2deg(A_robot(1:Current_Index, :));

    for i = 1:4 % Lặp qua 4 khớp (4 đường plot)
        % Cập nhật Vị trí
        set(h_pos(i), 'XData', Current_Time, 'YData', Current_Pos(:, i));
        
        % Cập nhật Vận tốc
        set(h_vel(i), 'XData', Current_Time, 'YData', Current_Vel(:, i));
        
        % Cập nhật Gia tốc
        set(h_acc(i), 'XData', Current_Time, 'YData', Current_Acc(:, i));
    end
    
    drawnow; 
    pause(DT * N_plot);
end

% --- Cập nhật góc CUỐI CÙNG và Lưu lại góc cũ 
old_Th_1 = Th_1_new;
old_Th_2 = Th_2_new;
old_Th_3 = Th_3_new;
old_Th_4 = Th_4_new;

% Cập nhật GUI hiển thị góc (Chỉ thực hiện MỘT LẦN ở cuối hàm)
set(handles.Theta_1, 'String', num2str(rad2deg(Th_1_new), '%.2f'));
set(handles.Theta_2, 'String', num2str(rad2deg(Th_2_new), '%.2f'));
set(handles.Theta_3, 'String', num2str(rad2deg(Th_3_new), '%.2f'));
set(handles.Theta_4, 'String', num2str(rad2deg(Th_4_new), '%.2f'));

% Kết thúc và Khôi phục nút
set(handles.btn_Inverse,'Enable','on','String','IK');


function pitch_angle_Callback(hObject, eventdata, handles)
% hObject    handle to pitch_angle (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of pitch_angle as text
%        str2double(get(hObject,'String')) returns contents of pitch_angle as a double


% --- Executes during object creation, after setting all properties.
function pitch_angle_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pitch_angle (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function Error_Callback(hObject, eventdata, handles)
% hObject    handle to Error (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of Error as text
%        str2double(get(hObject,'String')) returns contents of Error as a double


% --- Executes during object creation, after setting all properties.
function Error_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Error (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
