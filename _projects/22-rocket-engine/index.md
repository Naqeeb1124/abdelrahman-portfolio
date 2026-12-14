---
layout: default
categories: [Gas Dynamics, Propulsion, MATLAB]
title: "Rocket Engine Design"
description: "Gas-dynamic design of a rocket nozzle at 100 bar chamber pressure and 2200 K: isentropic relations give an exit Mach number of 3.68, an area ratio of 8.05 and a design thrust of 4.87 kN. The nozzle is coupled to an adiabatic tank-blowdown model marched in time, with a Rayleigh-duct extension solved by fixed-point iteration."
image: "rocket.png"
files:
  - name: "Project Report"
    path: "gasdynamics_rocketproject (2).pdf"
  - name: "Analysis Code"
    path: "RocketProject.m"
group: "propulsion"
order: 3
context: "SPC 337 Gas Dynamics, Zewail City"
period: "Jan 2026"
summary: "Converging-diverging nozzle at 100 bar and 2200 K (exit Mach 3.68, 4.87 kN), coupled with an adiabatic tank-blowdown model."
---

## Nozzle design

With a 100 bar, 2200 K chamber, isentropic relations size a converging-diverging nozzle for full expansion:

| Result | Value |
|---|---|
| Exit Mach number | 3.68 |
| Area ratio Ae/At | 8.05 |
| Design thrust | 4,865 N |

## Blowdown

The nozzle is fed from a tank that empties adiabatically. A time-marching model couples the tank state with the choked mass flow through the throat, so chamber pressure and thrust fall as the tank drains. A bonus section adds a Rayleigh-flow duct, solved by fixed-point iteration.
