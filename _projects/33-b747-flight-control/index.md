---
layout: default
group: gnc
order: 1
math: true
title: "Boeing 747 Stability Derivatives and Attitude Autopilots"
summary: "Non-dimensional stability derivatives for the Boeing 747 at Mach 0.5 and 20,000 ft, then pitch- and roll-attitude-hold autopilots designed on the linear longitudinal and lateral models."
description: "Linear flight-dynamics model of the Boeing 747 at flight condition 5 (Mach 0.5, 20,000 ft) from the NASA CR-2144 data set, with a PID pitch-attitude hold that damps the phugoid and a PI roll-attitude hold aimed at the slow spiral mode."
context: "SPC 332 Flight Dynamics and Control, Zewail City"
period: "Spring 2026"
role: "Team of 5; I did the technical work (derivations, models and controller design)."
categories: [Flight Dynamics, Control Systems, Autopilot Design, MATLAB]
image: "pitch-hold-response.png"
image_alt: "Two plots: open-loop pitch angle drifting without bound over 200 s, and closed-loop pitch angle settling to the 1 rad command in about 35 s"
image_caption: "Pitch response to a unit command. Top: open loop, the elevator-to-pitch transfer function has a free integrator and the attitude drifts. Bottom: with the PID pitch-attitude hold, the response settles on the command within about 35 s."
files:
  - name: "Task 1 report: aircraft data and stability derivatives"
    path: "b747-task1-stability-derivatives.pdf"
  - name: "Task 3 report: longitudinal and lateral autopilots"
    path: "b747-task3-autopilot-design.pdf"
  - name: "Autopilot design script"
    path: "autopilot_design.m"
---

## Model

The aircraft is the Boeing 747 at flight condition 5 of the NASA CR-2144 handling-qualities data set: Mach 0.5 at 20,000 ft, 518 ft/s, weight 636,636 lbf. I converted the dimensional derivatives to non-dimensional coefficient form using the aircraft mass (19,786 slug), the dynamic pressure at altitude (170 lbf/ft²) and the reference geometry, and grouped them into longitudinal and lateral-directional sets.

## Pitch-attitude hold

The longitudinal model has state $$x = [u, w, q, \theta]^\top$$ and elevator input $$\delta_e$$. The elevator-to-pitch transfer function is

$$G_\theta(s) = \frac{\theta(s)}{\delta_e(s)} = \frac{-1.037 s - 0.4085}{s^3 + 0.8397 s^2 + 0.9947 s}.$$

A PID controller tuned for reference tracking, with $$K_p = -0.650$$, $$K_i = -0.0871$$ and $$K_d = -0.385$$, damps the long-period phugoid response. The gains are negative because a positive elevator deflection gives a nose-down moment in the adopted convention.

## Roll-attitude hold

The lateral-directional model has state $$x = [v, p, r, \phi]^\top$$ and aileron input $$\delta_a$$. The aileron-to-roll transfer function is

$$G_\phi(s) = \frac{1.08 s^2 + 0.2832 s + 2.347}{s^4 + 1.42 s^3 + 2.675 s^2 + 3.472 s + 0.0309}.$$

The near-zero pole is the slow spiral mode. A PI controller ($$K_p = 0.0191$$, $$K_i = 3.04 \times 10^{-4}$$) is enough to remove the slow spiral settling. The open- and closed-loop comparison in the report is qualitative.
