---
layout: default
categories: [Mechanical Design, Fluid Dynamics, Topology Optimization]
title: "Cold Plate Design with Topology-Optimized Channels"
image: "image.png"
description: "Heat Transfer course project built on the ASME K-16 / IEEE EPS Cold Plate Design Competition brief: an additively manufactured copper cold plate that must dissipate 350 W. Ten fin concepts were screened with a thermal-resistance and pressure-drop model and ranked by a weighted figure of merit (thermal 40%, hydraulic 30%, mass 30%); a hybrid pin-fin design ranked first (FOM 0.53). Its COMSOL temperature profile was compared with a 1D analytic fin model, and I derived the adjoint (KKT) conditions for density-based fluid–thermal topology optimization and used it to generate channel layouts for two inlet/outlet configurations. Team of 3; I did all the technical work."
files:
  - name: "Cold Plate Report"
    path: "cold_plate.pdf"
group: "optimization"
order: 2
context: "Heat Transfer course project, Zewail City, on the ASME K-16 / IEEE EPS cold-plate brief"
period: "Spring 2025"
summary: "A 350 W additively manufactured copper cold plate: ten fin concepts ranked by a figure of merit, a COMSOL conjugate-heat-transfer check, and adjoint-based topology optimization of the cooling channels."
---

## Requirements

The brief, from the ASME K-16 / IEEE EPS Cold Plate Design Competition, is an additively manufactured copper cold plate that removes 350 W, with low thermal resistance, low pressure drop and low mass.

## Fin concepts

Ten fin geometries were compared with a thermal-resistance network and a Darcy–Weisbach pressure-drop model, and ranked by a weighted figure of merit: thermal 40%, hydraulic 30%, mass 30%. A hybrid pin-fin design ranked first (figure of merit 0.53, thermal resistance 0.0214 K/W, pressure drop 3.5 kPa). Its COMSOL conjugate-heat-transfer temperature profile was compared with a 1D analytic fin model.

## Topology-optimised channels

I derived the adjoint (KKT) conditions for density-based topology optimisation of the coupled Brinkman flow and energy equations, and used COMSOL's topology optimisation to generate cooling-channel layouts for two inlet and outlet configurations.

Supervisors: Dr. Ahmed Elatyar and Eng. Tarek Shaker.
