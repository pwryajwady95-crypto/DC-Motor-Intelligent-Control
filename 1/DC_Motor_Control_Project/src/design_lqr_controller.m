% design_lqr_controller.m
% LQR state-feedback design for DC motor

clc; clear; close all;

[A,B,C,D] = dc_motor_model();

% Check controllability
Co = ctrb(A,B);
fprintf('Rank of controllability matrix: %d\n', rank(Co));

% LQR weighting matrices
Q = diag([100, 10, 1]);  % penalize position, speed, current
R = 0.1;                 % input weight

K = lqr(A,B,Q,R);

Acl = A - B*K;
sys_cl = ss(Acl,B,C,D);

figure;
step(sys_cl);
grid on;
title('Closed-loop Step Response with LQR Controller');
xlabel('Time (s)');
ylabel('Position (rad)');

eig_cl = eig(Acl);
disp('Closed-loop eigenvalues (LQR):');
disp(eig_cl);
