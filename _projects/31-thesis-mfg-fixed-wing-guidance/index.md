---
layout: default
group: research
order: 1
math: true
kind: Research
title: "When Does Mean-Field Guidance Hold for a Real Fixed-Wing Fleet?"
summary: "A responder fleet guided by a mean-field-game planner must contain an adaptive swarm before it reaches a protected region. This research asks for which fleet sizes and flight-control limits the planner's density-level prediction stays valid for real fixed-wing aircraft, and which requirement fails first."
status: "The 2D planner is verified by grid refinement and the autopilot of the 6-DOF aircraft is designed; the fleet simulation comes next. A preprint on equilibrium selection in mean-field games is in preparation."
period: "2026 to present"
supervision: "Supervised by Dr. Ahmed Abdelsamea (applied mathematics)"
context: "Research in mean-field games, supervised by Dr. Ahmed Abdelsamea"
role: "Formulation, solvers, aircraft model and autopilot"
description: "Mean-field-game guidance of a fixed-wing responder fleet for swarm containment. Density-level planning scales to large fleets by treating vehicles as point masses with instant response and perfect information. This research asks where that idealization breaks for real fixed-wing aircraft, and predicts each boundary with classical control analysis."
categories: [Mean-Field Games, Guidance and Control, Fixed-Wing UAVs, PDE Numerics, Python / JAX, Lean 4]
image: "planner-solution-1d.png"
image_alt: "Three panels: optimal responder density over space and time, active evader density, and evader masses over time for the optimal plan and a zero-velocity plan"
video: "containment-demo.mp4"
video_poster: "video-poster.jpg"
video_alt: "Animation of 100 responder aircraft guarding a dome-shaped region on an island against 100 evaders, first with the mean-field planner, then with four methods side by side, ending with a chart of the average results"
video_caption: "A simulated demonstration, not a thesis result. 100 responders guard a region against 100 evaders that head for it and never react. Over 64 random runs, the average number of evaders that got in was 4.3 for the ring patrol (perimeter patrol in the film), 8.1 for the scripted swarm, 9.4 for the mean-field planner and 22.5 for Voronoi coverage. So the ring patrol leaks less than the planner. The planner has the lowest total cost, which also counts effort and crowding: 1.5, against 2.0 for the scripted swarm, 2.5 for the ring patrol and 2.7 for Voronoi coverage. The other three methods were tuned only to reduce leaks. Voronoi and scripted see the evaders live, while the planner does not."
---

## The question

Mean-field planning is attractive for large fleets because its cost does not grow with the number of vehicles: it plans for a density, not for each aircraft. It gets that scalability by idealizing the fleet as infinitely many point masses with instantaneous response, white noise and perfect information.

Real fixed-wing aircraft have none of these. They cannot hover, their turn rate is limited by bank angle, and they track commands through finite-bandwidth autopilot loops. They share information over delayed, range-limited datalinks, navigate with noisy estimates and fly through turbulence.

This research asks, in simulation and software-in-the-loop: **for a finite fleet guided by a mean-field-game planner against an adaptive swarm, where does the swarm-level prediction remain valid, and which flight-control requirement fails first?** The output is a validity envelope and requirement charts for autopilot bandwidth, datalink latency, navigation accuracy and turn-rate limit against fleet size.

The application is containment of an incoming swarm before it reaches a protected region. Capture is modelled only as proximity tagging, so the same results carry over to UAS traffic management, perimeter monitoring and search-and-rescue coverage.

## Research questions

1. **Equilibrium.** Can the team-versus-crowd mean-field game, with containment compartments, be computed with verified numerics, a measurable exploitability, and an honest account of non-uniqueness?
2. **Flight control.** Which autopilot and datalink quantities (course bandwidth, turn-rate limit, speed floor, gust response, delay) govern the gap between point-mass guidance and fixed-wing flight, and can classical analysis predict where that gap becomes unacceptable?
3. **Envelope.** Over fleet size, interaction radius and those quantities, where is the prediction valid, and what requirements does that impose on the fleet?

## Formulation

The domain is the dimensionless square $$\Omega = (-1,1)^2$$ with a protected disc $$D$$ of radius $$r_D = 0.2$$ (for scale: 2 km across, reference speed 25 m/s). Interactions use a range-limited Wendland kernel, which is positive definite, so every Gram matrix built from it is positive semidefinite.

**Evader crowd.** Each evader solves a Hamilton–Jacobi–Bellman equation with a killing term, where the tagging rate depends on the local responder density:

$$-\partial_t u^E - \nu_E \Delta u^E + \tfrac12 |\nabla u^E|^2 + k\,u^E = 0, \qquad k = \kappa\, K_c * m^P.$$

The evader density follows a Fokker–Planck equation split into active, contained and leaked compartments, and total mass is conserved.

**Responder planner.** The fleet is a cooperative planner that minimizes

$$J(\alpha;\beta) = \int_0^T\!\!\int_\Omega \Big(\tfrac12|\alpha|^2 + \tfrac{\gamma}{2} K_\rho * m^P\Big) m^P \,dx\,dt + \lambda_a \int_\Omega m^E(T)\,dx + \lambda_\ell\, \ell^E(T)$$

subject to the responder and evader Fokker–Planck equations. Its optimality system adds a penalty-to-go for the crowd and a responder HJB equation: five coupled PDEs and two ODEs in all.

**Equilibrium computation.** Damped fictitious play on the evader policy, with adjoint-gradient planner solves and Armijo backtracking. The coupling is not Lasry–Lions monotone, so uniqueness is not claimed: each iterate is certified by its exploitability and stationarity residual, and multiplicity is mapped by continuation. A convex mean-field-control problem is the verification benchmark, and a linear-quadratic problem with Riccati solutions is an exact reference.

## Fidelity ladder

| Level | Model |
|---|---|
| L0 | Point-mass density planner |
| L1 | Reduced course and airspeed model identified from L2, with turn-rate and speed limits |
| L2 | 6-DOF Aerosonde-class UAV (Beard and McLain parameters) with a successive-loop-closure autopilot: roll, course, pitch, altitude and airspeed loops |
| L3 | JSBSim / software-in-the-loop cross-check (expected, not core) |

## Classical control as the predictor

Each boundary of the validity envelope gets a prediction written down before any run:

- **course bandwidth** from the loop sensitivity;
- **gusts** from the Dryden spectrum passed through the error transfer function;
- **turn-rate saturation** from the describing function with a Nyquist test;
- **datalink delay** from the Nyquist delay margin of each Laplacian mode, $$d_{\max} = \min_k \mathrm{PM}_k / \omega_{c,k}$$.

A white-noise-limit lemma for Ornstein–Uhlenbeck gusts links gust correlation time to planner diffusion, $$W_2 \le \sigma_P \sqrt{\tau_c}\, e^{t/T_{\mathrm{mf}}} = O(\Pi_c^{1/2})$$ (proof sketch; full proof planned).

## Hypotheses and protocol

Three falsifiable hypotheses, with tolerances fixed before any run:

- **H1.** The local lower-quantile datalink degree governs fleet-size breakdown.
- **H2.** Classical frequency-domain analysis predicts the course-bandwidth, gust, turn-rate and delay boundaries.
- **H3.** Strategic evaders matter: the mean-field game beats a fixed-evader mean-field-control plan on leaked fraction.

The protocol uses 32 seeds per cell, bootstrap confidence intervals, Holm–Bonferroni correction, and a fractional-factorial screen followed by a 128-point Latin-hypercube envelope study.

**Assurance.** Discrete solver invariants (Laplacian positive semidefiniteness, mass conservation, compartment monotonicity) are being formalized in Lean 4 with Mathlib, each linked to a written specification and a unit test. The first, for weighted graph Laplacians, is proved.

## Progress so far

The planner solvers, the aircraft model and its autopilot are done. The equilibrium computation with adaptive evaders, a reduced aircraft model and the fleet simulation come next. A preprint on equilibrium selection in mean-field games is also in preparation.

<figure>
  <img src="{{ '/projects/31-thesis-mfg-fixed-wing-guidance/solver-convergence.png' | relative_url }}" alt="Log-log plots of solver error against grid spacing showing second-order convergence" loading="lazy">
  <figcaption>Solver verification: the error of the 1D Fokker–Planck solver against grid spacing on the heat equation and on an absorbing crowd mode. The observed order approaches the theoretical 2 (1.977, 1.994, 1.999 on 20 to 160 cells).</figcaption>
</figure>

- **Foundations:** continuous integration, Wendland kernels with quadrature and Gram-matrix tests, the 1D HJB and Fokker–Planck solvers with planner problems, the 6-DOF Aerosonde model trimmed for wings-level, climbing and turning flight (trim residual ≤ 10⁻⁸), and the first Lean lemma (weighted graph Laplacian) proved.
- **First planner result (1D, P1):** the adjoint-gradient solver converged in 107 iterations to a residual of 7.8 × 10⁻⁸ with mass-balance error below 10⁻¹⁴. The optimal plan cuts the cost from 3.36 to 1.32 and the leaked fraction from 24.9% to 5.2% compared with stationary responders (figure below).

<figure>
  <img src="{{ '/projects/31-thesis-mfg-fixed-wing-guidance/planner-solution-1d.png' | relative_url }}" alt="Three panels: optimal responder density over space and time, active evader density, and evader masses over time for the optimal plan and a zero-velocity plan" loading="lazy">
  <figcaption>First verified result (1D planner P1). (a) Optimal responder density m^P over space x and time t; dashed lines mark the protected region D = [-0.2, 0.2]. (b) Active evader density. (c) Evader masses: with the optimal plan 94.8% of the swarm is contained and 5.2% leaks into D, against 75.1% and 24.9% for responders that do not move (α = 0).</figcaption>
</figure>

- **2D solver:** implicit line splitting for the forward and adjoint equations, FFT kernel convolution, and the 2D planner problems, checked against the 1D solver and the linear-quadratic benchmark (2D optimum equals the sum of two 1D optima to 10⁻¹²).
- **Grid refinement (2D):** on grids from 32² to 256², every problem with an exact solution converges within 10% of its expected order. On the 256² grid of the disk benchmark, where the evaders fly straight at the region and do not adapt, the optimal plan contains 95.5% of the swarm and leaks 4.2%. With no responders, 92.9% leaks. The remaining grid error in the leaked fraction is about 0.005, a tenth of the tolerance that will define the validity envelope.
- **Aircraft:** linearization about trim checked against finite differences (Jacobian error below 6 × 10⁻⁹), with open-loop longitudinal and lateral modes. All 49 Aerosonde parameters checked against the printed Beard and McLain table.
- **Autopilot:** roll, course, pitch, altitude and airspeed loops with actuator lags. From 20 to 50 m/s, the smallest phase margin of any loop is 48° and the smallest gain margin is 11 dB, against targets of 45° and 6 dB. On the nonlinear 6-DOF model, a 90° course change at 25 m/s settles in 4.3 s with 1% overshoot. The smallest delay margin of the course loop is 0.28 s.

<figure>
  <img src="{{ '/projects/31-thesis-mfg-fixed-wing-guidance/planner-snapshots-2d.png' | relative_url }}" alt="Responder density and evader density at four times: responders spread along four approach directions and meet the evader groups before the protected disc" loading="lazy">
  <figcaption>2D planner on a coarse 40 × 40 grid: responder density (top) and active evader density (bottom) at four times. The dashed circle is the protected region. Four evader groups approach, and the optimal plan sends the responders out to meet them.</figcaption>
</figure>

<figure>
  <img src="{{ '/projects/31-thesis-mfg-fixed-wing-guidance/autopilot-margins.png' | relative_url }}" alt="Four panels: phase margin and gain margin of each autopilot loop against airspeed, and course and bank angle during a 90 degree course change" loading="lazy">
  <figcaption>Autopilot design: (a) phase and (b) gain margins of the five loops from 20 to 50 m/s; (c) course and (d) bank angle during a 90° course change on the nonlinear 6-DOF model, with the bank command limited to 45°.</figcaption>
</figure>

The code is available on request.
