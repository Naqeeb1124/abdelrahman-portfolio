---
layout: default
categories: [Communication Theory, Signal Processing, MATLAB, Simulink]
title: "Matched Filter Design"
description: "Matched-filter receiver for M-ary pulse amplitude modulation. I derived the matched filter and the maximum-likelihood detector, then estimated symbol error rate against Eb/N0 for M = 2 to 16 by Monte Carlo simulation with root-raised-cosine pulses. The same experiment runs in Simulink (233 s) and in vectorized MATLAB (3.4 s)."
image: "simu-prob.png"
files:
  - name: "Project Report"
    path: "probability_project (5).pdf"
  - name: "MATLAB Code"
    path: "SER_PAM_code.m"
  - name: "Simulink Model"
    path: "pam_ser_v9_fixed.slx"
group: "software"
order: 1
context: "CIE 327, Zewail City"
period: "Dec 2025"
summary: "Matched-filter receiver for M-ary PAM: derivation, Monte Carlo symbol error rate for M = 2 to 16, and a vectorized simulation about 70 times faster than Simulink."
---

## What the project covers

- **Derivation.** The matched filter that maximizes output SNR in additive white Gaussian noise, and the maximum-likelihood detector for M-ary PAM.
- **Simulation.** Monte Carlo symbol error rate against Eb/N0 for M = 2, 4, 8 and 16, with root-raised-cosine pulses, compared with the theoretical expressions.
- **Two implementations.** The same experiment as a Simulink model and as vectorized MATLAB; the vectorized version ran in 3.4 s against 233 s for Simulink.
