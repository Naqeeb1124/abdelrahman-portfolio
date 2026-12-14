---
layout: default
categories: [Topology Optimization, Structural Analysis, SolidWorks Simulation, CAD]
title: "Topology Optimization of a Satellite Bracket"
image: "image.png"
description: "Topology optimization of a satellite mounting bracket in SolidWorks Simulation. A linear-static baseline (82,770 degrees of freedom; 10.5 MPa peak von Mises stress) was followed by compliance minimization with the mass limited to 45% of the original and a 36.8 MPa stress constraint. The study converged in 37 iterations to a truss-like layout with two large openings along the load paths."
files:
  - name: "Bracket CAD file"
    path: "bracket.SLDPRT"
group: "optimization"
order: 1
context: "Self-directed project"
period: "Sep 2025"
summary: "Compliance minimization of a satellite mounting bracket in SolidWorks Simulation under a 45% mass limit and a stress constraint, converging in 37 iterations."
---

## Setup

The bracket is fixed along its back face and loaded along its top flange, plus a point load (arrows in the figure above). Frozen regions keep the mounting and load faces in the design.

## Static baseline

A linear-static study of the solid bracket in SolidWorks Simulation gives the reference for the optimization:

| Quantity | Value |
|---|---|
| Degrees of freedom | 82,770 |
| Mass | 2.097 kg |
| Peak von Mises stress | 10.5 MPa |
| Peak displacement | 5.98 µm |

## Topology study

The topology study minimizes compliance with the mass limited to 45% of the original and the stress limited to 36.8 MPa, on a mesh of 70,966 elements. It converged in 37 iterations, with the compliance measure falling from 1.57 × 10⁻² to 4.22 × 10⁻³ over the run. The result, shown above, keeps a stiff outer frame and a diagonal strut with two large openings, so material sits along the direct load paths.

## Theory

Alongside the SolidWorks study I worked through the theory behind density-based methods: SIMP interpolation, adjoint sensitivities of compliance and aggregated stress, density filtering and projection, and the method of moving asymptotes. The same machinery, written by hand, drives my [dryer airflow optimization]({{ '/projects/32-lotus-power-dryer-topopt/' | relative_url }}).
