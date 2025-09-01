clc;

%% System parameters
Buck_Parameter;
V_source=12;    D=Vref/(Vin);  
V_m=10;    Vcon=D*V_m;

DCM_En=0;   % DCM enbale logic
T_up = T/N_samples;

%% Transient parameters
N_cycle=150; t_sim=N_cycle*T;   t_step=30*T;
delta_D=0;  delta_Vcon=delta_D*V_m; 
delta_Io=0;  delta_Vin=0;


sim('Buck_discrete_model.slx');  

t = ans.Buck_result1.time;    % Extract time
x = ans.Buck_result1.data;    % Extract data
t_scale=t*1e3;
i_L=x(:,1); V_cap=x(:,2);  V_o=x(:,4); I_in=x(:,3);

figure(1)
hold on;
plot(t_scale,V_o,'b',LineWidth=2);  hold on;  grid on;
xlabel('Time (ms)', 'FontSize', 15);
ylabel('Output voltage (V)', 'FontSize', 15);

figure(2)
plot(t_scale,i_L,'r','Linewidth', 2);  hold on;  grid on;
xlabel('Time (ms)','FontWeight','bold','FontSize',30,'FontName','Times New Roman');
ylabel('Inductor current (A)','FontWeight','bold','FontSize',30,'FontName','Times New Roman');
