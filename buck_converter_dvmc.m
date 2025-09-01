clc; close all; clear;

%% Define parameters
Buck_Parameter;   
Vin=12;  Vref=1;  R=1/5;  

%% Modulator gain
V_m=10;     Fm=1/V_m;   tau_d=T/10; t_s=0.9*T; t_c=0*0.3*T;

%% PID Controller Design (analog)
wc = 2*pi*f_sw/10;  % Target Bandwidth
PM = 45;    % Targe Phase Margin
buck_ssm_vmc;

%% PID Controller Design (digital)
K_pd=K_p; K_id=K_i*T; K_dd=K_d/T;

%% Transient parameters and plots
t_sim=2e-3;   t_step=1e-3;
delta_Io=20;   delta_Vin=0;   delta_Vref=0;

%% Initial Condition
DCM_En=0;  
I_L_int=1;  V_c_int=1.1;
Vo_int=V_c_int;

sim('buck_controller_DVMC.slx'); clc;
t=ans.buck_result.time; t_scale=t*1e3;
x=ans.buck_result.data;

i_L=x(:,1); V_o=x(:,2); Vcon=x(:,3);

%Plot_buck_simulation;

figure(1)
plot(t_scale,i_L,'r','Linewidth', 2);  hold on;  grid on;
xlabel('Time (ms)','FontWeight','bold','FontSize',30,'FontName','Times New Roman');
ylabel('Inductor current (A)','FontWeight','bold','FontSize',30,'FontName','Times New Roman');

figure(2)
plot(t_scale,V_o,'b','Linewidth', 2);  hold on;  grid on;
%plot(t_scale,Vcon,'r','Linewidth', 2);  hold on;
xlabel('Time (ms)','FontWeight','bold','FontSize',30,'FontName','Times New Roman');
ylabel('Output voltage (V)','FontWeight','bold','FontSize',30,'FontName','Times New Roman');

