L=0.5e-6;          % output inductance
C=200e-6;        % output capacitance
T=1e-6;            % switching time period
f_sw=1/T;
r_L=5e-3;      % inductor DCR 
r_1=0*5e-3;       % High-side MOSFET on resistance
r_d1=0*5e-3;
v_d1=0*0.55;
r_2=r_1;         % Low-side MOSFET on resistance
r_C=0*2e-3;        % capacitor ESR
Vin=12;           % input voltage
Vref=1;            % reference output voltage

N_samples = 50;
I_L_int=0*10;       % Initial inductor current
V_c_int=0*0.8;      % Initial capacitor voltage
T_up = T/N_samples ;
R=1/5;               % Load resistance before load transient

%k_p = 9.6132;        %PID controller constants
%k_i = 4.6289e+05;
%k_d = 4.9911e-05;