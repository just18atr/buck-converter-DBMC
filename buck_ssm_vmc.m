%% Define parameters
D=Vref/Vin;  r_eq=r_L+r_1;
D_p=D/(1+(r_eq/R));
V_p=Vin*D_p;

%% Control-to-output TF Gvd
V_m=10;    Fm=1/V_m; 
D_contr = D+(D/400);

num_c =Vin;
den_c=[L*C (r_L*C + L/R) (1+r_L/R)];
Gvd=tf(num_c,den_c);
Gvc=Fm*Gvd;

%% PID Controller Tuning using pidTuner
opts = pidtuneOptions('PhaseMargin',PM)
Gc = pidtune(Gvc,'PID',wc,opts);

K_p=Gc.Kp; K_i=Gc.Ki; K_d=Gc.Kd; t_d=T;
num_con=[((K_p*t_d)+K_d) (K_p+(K_i*t_d)) K_i];
den_con=[t_d 1 0];
Gc=tf(num_con,den_con);
