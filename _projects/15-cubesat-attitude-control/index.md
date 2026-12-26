---
layout: default
math: true
categories: [Aerospace, Control Systems, Simulation, Math]
title: "CubeSat Attitude Control and Magnetic Detumbling"
image: "image.jpg"
image_alt: "Rendered cutaway of a 1U CubeSat above Earth, showing reaction wheels, magnetorquers and circuit boards"
image_caption: "Rendered cutaway of the 1U CubeSat. Earth textures: NASA and Solar System Scope (CC BY 4.0), lighting and color changed."
video: "cubesat-demo.mp4"
video_poster: "video-poster.jpg"
video_alt: "Animation of the 1U CubeSat detumbling, pointing at Earth and passing through eclipse"
video_caption: "Animation of the simulated mission: deployment, detumbling, nadir pointing and eclipse. Earth textures: NASA and Solar System Scope (CC BY 4.0), lighting and color changed."
description: "Attitude determination and control for a 1U CubeSat in MATLAB and Simulink, with a realistic orbit, magnetic field, disturbances, sensors, actuators and a Kalman filter. The project also asks how fast magnetic torque can stop a tumbling satellite."
link: https://github.com/Naqeeb1124/cubesat-adcs
files:
  - name: "Technical Report"
    path: "CubeSat_ADCS_Report.pdf"
group: "gnc"
order: 2
context: "Self-directed project"
period: "Started Feb 2026"
summary: "Attitude determination and control for a 1U CubeSat: magnetic detumbling, Kalman filtering and nadir pointing, tested in 200 random runs, with a bound on how fast magnetic detumbling can be."
---

## What went wrong first

The first version claimed to stop the tumble in 90 minutes. It did not, for two reasons:

- **Fixed field.** Magnetic torque is perpendicular to the field, so a constant field can never remove the spin along it. The rate stayed at 23 deg/s.
- **Gain too high.** With a turning field, the gain of 4 × 10⁵ removed the spin across the field at once and left the rest locked to the field.

With a turning field and a gain set from theory, the satellite slows below 1 deg/s in 49 minutes in the nominal case.

## Realistic model

- **Environment.** 500 km orbit with Earth's oblateness, the IGRF-13 magnetic field, eclipse, drag, solar pressure, gravity gradient and residual dipole.
- **Hardware.** Magnetorquers, reaction wheels, magnetometer, gyroscope and Sun sensors with datasheet limits and noise.
- **Software.** A six-state multiplicative Kalman filter and a Stateflow mode manager.

In 200 random runs, every run detumbled and reached nadir pointing. The median detumbling time is 55 minutes. The mean true pointing error of a run has a median of 0.60 deg. It is larger in eclipse, where there is no Sun reference.

## How fast can magnetic detumbling be?

With a momentum-scaled control law and no torque limit, the angular momentum obeys

$$\dot{x} = -\kappa\,(I - b\,b^T)\,x, \qquad \|\dot{b}\| \le W$$

where $$b$$ is the field direction, $$W$$ is the fastest it can turn and $$\kappa$$ is the gain. Below $$\kappa = 2W$$ the best possible decay rate is $$\tfrac{2}{3}\kappa$$. From $$2W$$ upwards it drops to $$\tfrac{\kappa}{2} - \sqrt{\tfrac{\kappa^2}{4} - W^2}$$. So no constant gain can beat $$\tfrac{4}{3}W$$, and too much gain slows the satellite's recovery.

The report summarises the argument. The full proofs are in a manuscript in preparation and have not been peer reviewed.
