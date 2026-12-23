---
layout: default
group: research
order: 4
kind: Graduation project
title: "Topology-Optimized Regenerative Cooling Jacket for a 1 kN Rocket Chamber"
summary: "A regenerative cooling jacket for a 1 kN LOX/RP-1 thrust chamber, with cooling channels laid out by density-based topology optimization and checked in 3D conjugate heat transfer. It is a team project; I run the optimization and simulation."
status: "In progress."
period: "2026 to 2027"
context: "B.Sc. graduation project, Aerospace Engineering, Zewail City (in progress)"
role: "Team project; I run the optimization and simulation"
description: "In a regeneratively cooled engine, the propellant flows through channels in the chamber wall before it burns, and carries away the heat that would otherwise melt the wall. This project designs those channels for a 1 kN LOX/RP-1 thrust chamber with topology optimization instead of a fixed channel pattern. The project is in progress."
categories: [Topology Optimization, Conjugate Heat Transfer, Rocket Propulsion, Regenerative Cooling, Additive Manufacturing]
---

## The problem

The jacket has to keep the hot-gas side of the wall cool enough to survive, without using up more pressure than the feed system can supply. Finer channels cool better and cost more pressure, so the layout is a trade-off between wall temperature and pressure drop.

## Approach

1. **Thermal loads.** A 1D model sets the engine contour, estimates the gas-side heat flux with the Bartz correlation, and marches the coolant along the jacket. It also sizes a straight-channel baseline to compare against.
2. **Topology optimization.** A density-based optimization on a 2.5D model of the jacket minimizes the hot-wall temperature under a pressure-drop limit.
3. **3D checks.** The optimized layouts are converted to solid geometry and simulated in 3D conjugate heat transfer.
4. **Manufacturing.** The geometry is prepared for laser powder bed fusion (LPBF), so the channels have to be printable.

## My part

I run the optimization and the simulation.
