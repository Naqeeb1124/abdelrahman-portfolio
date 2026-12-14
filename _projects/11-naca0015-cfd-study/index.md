---
layout: default
categories: [Aerospace, Aerodynamics, CFD]
title: "CFD Analysis of NACA0015 Airfoil"
image: "image.png"
description: "CFD study of the symmetric NACA 0015 airfoil at 35° angle of attack in Ansys Fluent. I built the geometry from the NACA thickness equations, generated O- and C-grid meshes, and ran the k-ω SST model on the C-grid in steady and transient modes against Sheldahl and Klimas wind-tunnel data. The steady run predicted CL = 0.73 against 0.98 measured; the report traces the gap to the mesh and the steady model. Team of 2; I did the technical work."
files:
  - name: "Fluid Dynamics Report"
    path: "fluid_II_project (2).pdf"
group: "optimization"
order: 3
context: "SPC 317 Fluid Mechanics II, Zewail City"
period: "Jan 2025"
summary: "Ansys Fluent study of a NACA 0015 at 35° angle of attack with k-ω SST on a C-grid, compared against Sheldahl and Klimas wind-tunnel data."
---

## Setup

The NACA 0015 section was built from the NACA thickness equation. I meshed it with both an O-grid and a C-grid, and ran the k-ω SST model on the C-grid at 35° angle of attack, in steady and transient modes, for Reynolds numbers from 0.36 to 0.68 million. The reference is the wind-tunnel data of Sheldahl and Klimas.

## Results

| | Lift coefficient | Drag coefficient |
|---|---|---|
| Steady k-ω SST | 0.73 | 0.54 |
| Experiment | 0.98 | 0.75 |

The report traces the gap to the mesh resolution and the steady model; at 35° the flow is massively separated, where steady RANS is least reliable.
