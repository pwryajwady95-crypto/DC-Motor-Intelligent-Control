% analyze_open_loop.m
% Analyze open-loop DC motor model: step response, poles, zeros

clc; clear; close all;

[A,B,C,D] = dc_motor_model();

sys = ss(A,B,C,D);

disp('Open-loop poles:');
disp(pole(sys));

disp('Open-loop zeros:');
disp(tzero(sys));

figure;
step(sys);
grid on;
title('Open-loop Step Response of DC Motor');
xlabel('Time (s)');
ylabel('Position (rad)');
