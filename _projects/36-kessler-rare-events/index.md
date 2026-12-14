---
layout: default
group: space
order: 2
math: true
title: "Noise-Induced Kessler Runaway as a Rare Event"
summary: "Stochastic model of orbital debris growth: the probability of a runaway collision cascade below the deterministic Kessler threshold, estimated with WKB instantons and importance sampling down to probabilities of 10⁻²⁷."
description: "A stochastic model of the low-Earth-orbit debris environment as a reaction network. Even below the deterministic Kessler threshold, random fluctuations can push the population over the barrier into runaway; this work computes how likely that is over a finite horizon."
context: "Independent research"
period: "Nov 2026"
role: "Sole author"
categories: [Orbital Debris, Stochastic Processes, Large Deviations, Importance Sampling, Optimal Control, Python]
image: "fig3_is_efficiency.png"
image_alt: "Left: runaway probability against system size from the exact master equation and three estimators. Right: relative error against system size for crude Monte Carlo and importance sampling"
image_caption: "Left: the importance-sampling estimators agree with the exact chemical master equation where it can be solved. Right: crude Monte Carlo's relative error grows to 10¹³ by system size 200, while instanton importance sampling stays near 1 for probabilities down to 10⁻²⁷."
---

## Model

Intact satellites $$S$$ and fragments $$F$$ evolve as a reaction network with six channels: launches, deorbiting of satellites, a background source of fragments, satellite–fragment collisions, drag decay of fragments and fragment–fragment collisions. With system size $$\Omega$$ and densities $$z = X/\Omega$$, the deterministic limit has a stable state and a saddle; runaway is escape over that saddle.

The study is about the estimation methods: the rates are representative values rather than a fit to the current debris catalogue, so the probabilities below describe the model, not a forecast.

## Methods

- **WKB jump instantons.** A large-deviation (WKB) ansatz on the chemical master equation gives a Hamiltonian; shooting for the instanton gives the barrier $$\Delta S$$. The diffusion approximation overestimates it by 8.5% when each collision makes 5 fragments, and by 15% at 50 fragments per collision.
- **Exact validation.** A sparse solver for the chemical master equation gives exact runaway probabilities for small systems.
- **Importance sampling.** State-feedback instanton tilts for exact stochastic simulation and Poisson tau-leaping, and an exact discrete HJB optimal-control sampler.
- **Extensions.** Random fragment counts through their moment-generating function, a comparison of open-loop and feedback sampling, and a two-shell, four-dimensional coupled model solved as an eight-dimensional Hamiltonian boundary-value problem.

## Results

- At system size 200, importance sampling estimates a runaway probability of 9.9 × 10⁻²⁸ with a per-sample relative error of 3.6, against 3 × 10¹³ for crude Monte Carlo.
- Making the fragment count per collision random (geometric, same mean of 5) lowers the barrier from 0.30 to 0.14 and raises the runaway probability 440,000-fold at system size 80.
- Open-loop importance sampling fails as the system grows: at system size 60 it underestimates the probability by more than 12 standard errors, while the state-feedback version stays unbiased.
- Envelope-theorem sensitivities of the barrier to launch rate and satellite lifetime match finite differences to three digits. Importance sampling also gives the largest launch rate that keeps the runaway probability below 10⁻⁴: 0.90 to 1.31 in model units, depending on system size.
