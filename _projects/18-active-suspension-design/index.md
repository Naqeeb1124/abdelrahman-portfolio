---
layout: default
title: "Active Suspension Design"
image: "image.png"
description: "LQR active suspension for a quarter-car model, with state-space modeling and tuning of the Q and R weights. It is verified in Simulink against a 0.1 m step bump and ISO 8608 random road profiles, with the goal of keeping suspension deflection within ±0.1 m and oscillations dying out within 5 s. Includes a MATLAB/Python animation. Team of 4; I did most of the work."
categories: [Control Systems, MATLAB, Python]
files:
  - name: "Project Report"
    path: "Control_course_project.pdf"
  - name: "Source Code (ZIP)"
    path: "github-controlproj-main.zip"
  - name: "Video Animation"
    path: "Video-animation - Made with Clipchamp.mp4"
group: "gnc"
order: 3
context: "SPC 302 Advanced Control, Zewail City"
period: "Fall 2025"
summary: "Quarter-car active suspension with pole placement and LQR, tested on step, bump and ISO 8608 road profiles, with a MATLAB animation GUI and a Python port."
---

## Model

A 2-degree-of-freedom quarter car (sprung and unsprung mass) gives a 4-state state-space model, cross-checked against the transfer-function form. It is controllable and observable, with open-loop poles at −8.72 ± 58.03j and −1.48 ± 7.03j.

## Control

- **Pole placement** with feedforward keeps suspension deflection to 0.096 m on a 0.1 m road step (specification ±0.1 m) and settles in 0.53 s, with actuator forces between −3.9 and +5.5 kN.
- **LQR** with output weighting, tuned through the Q and R weights.

## Road inputs and tools

The controllers are tested on a step, a ramp-and-bump profile, mixed terrain, and ISO 8608 random roads. My part included the discrete-time LQR Simulink model, an interactive MATLAB animation with switchable terrain, and a Python version that compares passive and active ride comfort with a rolling-RMS comfort metric.
