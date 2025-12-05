% design_pid_controller.m
% Design a PID controller for DC motor position control

clc; clear; close all;

[A,B,C,D] = dc_motor_model();
sys = ss(A,B,C,D);

% Simplify to transfer function from u to theta
G = tf(sys);

disp('DC motor transfer function:');
Gtf = minreal(G);
disp(Gtf);

% PID gains (example tuned values)
Kp = 40;
Ki = 80;
Kd = 0.5;

Cpid = pid(Kp,Ki,Kd);

T_cl = feedback(Cpid*Gtf, 1);

figure;
step(T_cl);
grid on;
title('Closed-loop Step Response with PID Controller');
xlabel('Time (s)');
ylabel('Position (rad)');

info = stepinfo(T_cl);
disp('Step response info with PID:');
disp(info);
