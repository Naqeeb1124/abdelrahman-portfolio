---
layout: default
categories: [Gas Dynamics, Propulsion, MATLAB]
title: "Ramjet Engine Design"
description: "Design of a Mach 2.75 ramjet in a 25 × 25 cm section: two oblique shocks and a normal shock in the intake (θ-β-M weak root solved numerically), a Rayleigh-flow combustor limited to 2200 K, and a converging-diverging nozzle. An exhaustive search over ramp angles under attached-shock, temperature and area constraints gives ramps of 14.5° and 17.5°, intake pressure recovery 0.81, net thrust 6.26 kN and specific thrust 633 N·s/kg. Off-design runs show unstart at Mach 2.0 and 13.7 kN at Mach 4."
image: "ramjet.png"
files:
  - name: "Project Report"
    path: "gasdynamics_scramjetProject (1).pdf"
  - name: "Main Analysis Code"
    path: "RamjetProject.m"
  - name: "Bonus Analysis Code"
    path: "ramjet_bonus_analysis.m"
  - name: "T-S Diagram Code"
    path: "tsdiagramRamjet.m"
group: "propulsion"
order: 2
context: "SPC 337 Gas Dynamics, Zewail City"
period: "Jan 2026"
summary: "Mach 2.75 ramjet with a two-ramp intake: an exhaustive search over ramp angles gives 6.26 kN net thrust, with off-design unstart and high-Mach checks."
---

## Design point

The engine flies at Mach 2.75 with a 25 × 25 cm cross-section. Air is compressed by two oblique shocks and a terminal normal shock, heated in a constant-area combustor modelled with Rayleigh flow (stagnation temperature capped at 2200 K), and expanded through a converging-diverging nozzle.

## Intake optimization

The two ramp angles are chosen by exhaustive search. For each pair, the weak-shock root of the θ-β-M relation is solved numerically, and the design is rejected if a shock detaches, the combustor exceeds its temperature limit or the area constraints fail.

| Result | Value |
|---|---|
| Ramp angles | 14.5° and 17.5° |
| Intake stagnation-pressure recovery | 0.809 |
| Net thrust | 6,257 N |
| Specific thrust | 633 N·s/kg |

## Off-design behaviour

At Mach 2.0 the second ramp exceeds the maximum deflection angle (11.2°), the shock detaches and the intake unstarts. At Mach 4 the engine reaches 13.7 kN at the 2200 K limit. T-s diagrams trace the cycle at each condition.
