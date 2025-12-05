# DC Motor Position Control – Advanced Control Engineering Project

This project demonstrates advanced control design for a DC motor position control system using classical and modern control methods (PID and LQR).

## Features

- Continuous-time state-space model of a DC motor
- Open-loop response analysis (step response, poles, zeros)
- PID controller design (Ziegler–Nichols inspired tuning)
- LQR controller design for state-feedback control
- Disturbance rejection and reference tracking simulations
- Well-structured MATLAB scripts, ready to run and extend

## File Structure

- `src/dc_motor_model.m` – defines the DC motor parameters and state-space model
- `src/analyze_open_loop.m` – analyzes open-loop behavior (step, poles, zeros)
- `src/design_pid_controller.m` – designs and tests a PID controller
- `src/design_lqr_controller.m` – designs and tests an LQR state-feedback controller
- `src/simulate_closed_loop.m` – runs closed-loop simulations with different controllers
- `reports/control_design_report.md` – explanation of modeling and control design

## How to Run

1. Open MATLAB.
2. Add the `src` folder to your MATLAB path:
   ```matlab
   addpath('src');
   ```
3. To analyze the open-loop system:
   ```matlab
   analyze_open_loop;
   ```
4. To design and simulate a PID controller:
   ```matlab
   design_pid_controller;
   ```
5. To design and simulate an LQR controller:
   ```matlab
   design_lqr_controller;
   ```

You can use this repository as a portfolio project for control engineering (DC motor control, state-space modeling, PID, LQR).
