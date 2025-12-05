% dc_motor_model.m
% Defines DC motor parameters and state-space model
% States: x = [theta; omega] (position [rad], speed [rad/s])
% Input:  u = armature voltage [V]
% Output: y = theta [rad]

function [A,B,C,D] = dc_motor_model()

    % Motor parameters (example values)
    J = 0.01;      % rotor inertia (kg.m^2)
    b = 0.1;       % viscous friction coefficient (N.m.s)
    K = 0.01;      % motor torque constant (N.m/A) and back EMF constant (V.s/rad)
    R = 1.0;       % armature resistance (Ohm)
    L = 0.5;       % armature inductance (H)

    % State-space model:
    % x1 = theta, x2 = omega, x3 = i (current)
    % x1_dot = x2
    % x2_dot = -(b/J)*x2 + (K/J)*x3
    % x3_dot = -(K/L)*x2 - (R/L)*x3 + (1/L)*u

    A = [ 0      1        0;
          0   -b/J     K/J;
          0   -K/L   -R/L ];

    B = [ 0;
          0;
          1/L ];

    C = [1 0 0];   % output is position theta
    D = 0;

end
