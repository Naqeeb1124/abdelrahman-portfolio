---
layout: default
math: true
group: propulsion
order: 4
title: "Turbojet Cycle Design for a Four-Engine Transport"
summary: "Ideal-turbojet parametric cycle analysis sized to a transport mission: compressor pressure ratio 15 for minimum cruise TSFC, a 26.9 kg/s engine with a 0.51 m inlet, and a Breguet range of 8,343 km."
description: "Turbojet cycle design for a four-engine subsonic transport. Thrust requirements for takeoff, climb and cruise come from the aircraft's drag polar; a parametric sweep of the ideal cycle picks the compressor pressure ratio, and the engine is sized at cruise and checked against takeoff."
context: "SPC 491 Jet Propulsion, Zewail City"
period: "May 2026"
role: "Team of 2, with Omar Elmetwally"
categories: [Propulsion, Cycle Analysis, Gas Dynamics, MATLAB]
image: "tsfc-design-map.png"
image_alt: "Design map of thrust-specific fuel consumption against specific thrust for the ideal turbojet across compressor pressure ratios"
image_caption: "Ideal-turbojet design map: TSFC against specific thrust across compressor pressure ratios at the 1170 K turbine-inlet limit."
files:
  - name: "Project report"
    path: "turbojet-cycle-design-report.pdf"
  - name: "Cycle analysis script"
    path: "turbojet_cycle.m"
---

## Mission and requirements

The aircraft has four identical turbojets, a 141.7 t maximum mass, a 280 m² wing, the drag polar $$C_D = 0.01 + 0.065\,C_L^2$$, and a 1170 K turbine-inlet temperature limit. From the drag polar, the thrust required per engine is:

| Segment | Thrust per engine |
|---|---|
| Takeoff | 82.19 kN |
| Climb | 36.75 kN and 33.24 kN |
| Cruise | 16.53 kN |

## Cycle selection and sizing

A sweep of the ideal turbojet cycle gives specific thrust and TSFC against compressor pressure ratio. Range is maximized by minimum cruise TSFC, which selects a pressure ratio of 15 (TSFC about 22.3 mg/(N·s)).

At cruise the engine needs a specific thrust of 614.5 N/(kg/s), so an air mass flow of 26.9 kg/s, a capture area of 0.205 m² and an inlet diameter of 0.51 m. The Breguet range equation then gives a cruise range of 8,343 km.

## The trade-off

Takeoff needs 4.97 times the cruise thrust, so an engine sized for cruise cannot take off on its own. The report compares this cruise-optimized engine with a mission-optimized one sized for takeoff, which trades range for a larger flow capacity.
