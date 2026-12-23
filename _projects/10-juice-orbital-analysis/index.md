---
layout: default
categories: [Aerospace, Orbital Mechanics, MATLAB, Math]
title: "Jupiter Icy Moons Explorer Investigation"
description: "Reconstruction of ESA JUICE's gravity-assist cruise to Jupiter (lunar-Earth, Venus and Earth flybys). Flyby epochs and states come from NAIF SPICE kernels; the trajectory is an MGA-1DSM model with a universal-variable Lambert solver and deep-space-maneuver timing optimized with fmincon (SQP), and flyby feasibility is checked through turning angles and periapsis altitudes. Inbound and outbound v∞ mismatches are 0.008 to 0.49 km/s at the flybys and 2.7 km/s at Jupiter arrival; a two-maneuver final leg is the planned fix."
image: "image.png"
link: https://github.com/Naqeeb1124/juice-trajectory
files:
  - name: "Mission Analysis Report"
    path: "202200281 mission analysis.pdf"
  - name: "Replication Report"
    path: "juice_replication_report.pdf"
  - name: "MATLAB Code - Phase A"
    path: "phaseA.m"
  - name: "MATLAB Code - Phase B"
    path: "phaseB.m"
group: "propulsion"
order: 1
context: "Self-directed project"
period: "Mar 2025, updated Jan 2026"
summary: "Reconstruction of ESA JUICE's gravity-assist cruise to Jupiter with SPICE truth data, a Lambert solver and deep-space-maneuver timing optimized by SQP."
---

## Approach

- **Truth data.** NAIF SPICE kernels give the flyby epochs and the planet and spacecraft states: the lunar-Earth, Venus and Earth gravity assists of the 2023 launch.
- **Trajectory model.** A multiple-gravity-assist model with one deep-space manoeuvre per leg (MGA-1DSM), with a universal-variable Lambert solver for both short- and long-way transfers.
- **Optimisation.** The deep-space-manoeuvre timing of each leg is optimised with fmincon (SQP) to minimise delta-v while matching the ESA reference trajectory.
- **Feasibility.** Each flyby is checked through its turning angle and periapsis altitude.

## Results

The inbound and outbound hyperbolic excess speeds match to 0.008–0.49 km/s at the flybys. The mismatch at Jupiter arrival is 2.7 km/s, which points to the final leg needing a second deep-space manoeuvre.
