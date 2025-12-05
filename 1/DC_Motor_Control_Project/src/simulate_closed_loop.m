% simulate_closed_loop.m
% Compare open-loop, PID control, and LQR control responses

clc; clear; close all;

[A,B,C,D] = dc_motor_model();
sys = ss(A,B,C,D);
G = tf(sys);
Gtf = minreal(G);

% PID controller
Kp = 40; Ki = 80; Kd = 0.5;
Cpid = pid(Kp,Ki,Kd);
T_pid = feedback(Cpid*Gtf, 1);

% LQR controller
Q = diag([100, 10, 1]);
R = 0.1;
K = lqr(A,B,Q,R);
Acl = A - B*K;
sys_lqr = ss(Acl,B,C,D);
T_lqr = sys_lqr;

t = 0:0.01:5;
[y_ol, t_ol] = step(sys, t);
[y_pid, t_pid] = step(T_pid, t);
[y_lqr, t_lqr] = step(T_lqr, t);

figure;
plot(t_ol, y_ol, 'r--', 'LineWidth', 1.2); hold on;
plot(t_pid, y_pid, 'b-', 'LineWidth', 1.5);
plot(t_lqr, y_lqr, 'g-', 'LineWidth', 1.5);
grid on;
legend('Open-loop','PID','LQR','Location','Best');
title('Comparison of Open-loop, PID, and LQR Control');
xlabel('Time (s)');
ylabel('Position (rad)');
