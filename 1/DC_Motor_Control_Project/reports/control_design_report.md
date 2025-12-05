# DC Motor Position Control – Control Design Report

## 1. System Modeling

We consider a standard armature-controlled DC motor with rotor inertia J, viscous friction b, torque constant K, armature resistance R and inductance L. The state variables are:

- θ(t): angular position [rad]
- ω(t): angular velocity [rad/s]
- i(t): armature current [A]

The continuous-time state-space model is:

x = [θ; ω; i]

ẋ = A x + B u  
y = C x

with A, B, C defined in `dc_motor_model.m`.

## 2. Open-loop Analysis

We analyze the open-loop poles, zeros and step response using `analyze_open_loop.m`. The motor is stable but very slow in open-loop, with poor position tracking performance.

## 3. PID Controller Design

A PID controller is designed for position tracking:

C(s) = Kp + Ki/s + Kd s

The initial gains are tuned by hand (and can be refined):

- Kp = 40  
- Ki = 80  
- Kd = 0.5  

The script `design_pid_controller.m` shows the resulting closed-loop step response and time-domain performance (rise time, settling time, overshoot).

## 4. LQR State-feedback Design

To exploit the state-space model, we design an LQR controller:

u = -K x

with quadratic cost:

J = ∫ (xᵀ Q x + uᵀ R u) dt

Using:

Q = diag(100, 10, 1)  
R = 0.1  

The script `design_lqr_controller.m` computes K and analyzes the closed-loop eigenvalues and step response. The LQR controller gives a faster and well-damped response.

## 5. Comparison

The script `simulate_closed_loop.m` compares:

- Open-loop response  
- PID-controlled response  
- LQR-controlled response  

The results show that both PID and LQR significantly improve performance, with LQR offering a good trade-off between speed and control effort.

This project demonstrates strong skills in:

- Dynamic modeling  
- State-space control  
- PID and LQR design  
- MATLAB-based analysis and simulation
