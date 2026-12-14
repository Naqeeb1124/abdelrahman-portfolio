---
layout: default
group: research
order: 1
math: true
kind: Graduation thesis
title: "When Does Mean-Field Guidance Hold for a Real Fixed-Wing Fleet?"
summary: "A responder fleet guided by a mean-field-game planner must contain an adaptive swarm before it reaches a protected region. The thesis asks for which fleet sizes and flight-control limits the planner's density-level prediction stays valid for real fixed-wing aircraft, and which requirement fails first."
status: "Gate G0 passed on 17 Nov 2026. The 1D and 2D planner solvers are verified, and the 6-DOF aircraft model is trimmed and linearized. Autopilot loop design is in progress; the defense is planned for June 2027."
period: "Sep 2026 to Jun 2027"
supervision: "Advisor Dr. Ahmed Abdelsamea (applied mathematics); major coordinator Dr. Ahmed Eltaweel (aerospace)"
context: "B.Sc. graduation thesis, Aerospace Engineering, Zewail City"
role: "Sole author"
description: "Mean-field-game guidance of a fixed-wing responder fleet for swarm containment. Density-level planning scales to large fleets by treating vehicles as point masses with instant response and perfect information. This thesis measures where that idealization breaks for real fixed-wing aircraft, and predicts each boundary with classical control analysis."
categories: [Mean-Field Games, Guidance and Control, Fixed-Wing UAVs, PDE Numerics, Python / JAX, Lean 4]
image: "ch4_p1_solution.png"
image_alt: "Three panels: optimal responder density over space and time, active evader density, and evader masses over time for the optimal plan and a zero-velocity plan"
image_caption: "First verified result (1D planner P1). (a) Optimal responder density m^P over space x and time t; dashed lines mark the protected region D = [-0.2, 0.2]. (b) Active evader density. (c) Evader masses: with the optimal plan 94.8% of the swarm is contained and 5.2% leaks into D, against 75.1% and 24.9% for responders that do not move (α = 0)."
---

## The question

Mean-field planning is attractive for large fleets because its cost does not grow with the number of vehicles: it plans for a density, not for each aircraft. It gets that scalability by idealizing the fleet as infinitely many point masses with instantaneous response, white noise and perfect information.

Real fixed-wing aircraft have none of these. They cannot hover, their turn rate is limited by bank angle, and they track commands through finite-bandwidth autopilot loops. They share information over delayed, range-limited datalinks, navigate with noisy estimates and fly through turbulence.

The thesis asks, in simulation and software-in-the-loop: **for a finite fleet guided by a mean-field-game planner against an adaptive swarm, where does the swarm-level prediction remain valid, and which flight-control requirement fails first?** The output is a validity envelope and requirement charts for autopilot bandwidth, datalink latency, navigation accuracy and turn-rate limit against fleet size.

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

**Assurance.** Discrete solver invariants (Laplacian positive semidefiniteness, mass conservation, compartment monotonicity) are proved in Lean 4 with Mathlib, each linked to a written specification and a unit test.

## Progress so far

<figure>
  <img src="{{ '/projects/31-thesis-mfg-fixed-wing-guidance/ch4_convergence.png' | relative_url }}" alt="Log-log plots of solver error against grid spacing showing second-order convergence" loading="lazy">
  <figcaption>Solver verification: the error of the 1D Fokker–Planck solver against grid spacing on the heat equation and on an absorbing crowd mode. The observed order approaches the theoretical 2 (1.977, 1.994, 1.999 on 20 to 160 cells).</figcaption>
</figure>

- **Gate G0 passed (17 Nov 2026):** continuous integration, Wendland kernels with quadrature and Gram-matrix tests, the 1D HJB and Fokker–Planck solvers with planner problems, the 6-DOF Aerosonde model trimmed for wings-level, climbing and turning flight (trim residual ≤ 10⁻⁸), and the first Lean lemma (weighted graph Laplacian) proved.
- **First planner result (1D, P1):** the adjoint-gradient solver converged in 107 iterations to a residual of 7.8 × 10⁻⁸ with mass-balance error below 10⁻¹⁴. The optimal plan cuts the cost from 3.36 to 1.32 and the leaked fraction from 24.9% to 5.2% compared with stationary responders (figure at the top).
- **2D solver:** implicit line splitting for the forward and adjoint equations, FFT kernel convolution, and the 2D planner problems, checked against the 1D solver and the linear-quadratic benchmark (2D optimum equals the sum of two 1D optima to 10⁻¹²).
- **Aircraft:** linearization about trim checked against finite differences (Jacobian error below 6 × 10⁻⁹), with open-loop longitudinal and lateral modes. All 49 Aerosonde parameters checked against the printed Beard and McLain table.

## Timeline

| Gate | Date | Content |
|---|---|---|
| G0 | Nov 2026 (passed) | Kernels, 1D solver, 6-DOF trim, first Lean lemma |
| G1 | Dec 2026 | 2D planner verified; autopilot loops designed with gain, phase and delay margins |
| G2 | Jan 2027 | Fictitious play with exploitability; reduced aircraft model identified |
| G3 | Feb 2027 | 6-DOF fleet with datalink graphs; mass conservation and monotonicity proved |
| G4 | Mar 2027 | Hypothesis experiments H1 to H3 |
| G5 | Apr 2027 | Validity envelope and requirement charts; results freeze |
| G6 | May 2027 | Full draft; defense in June 2027 |

Fallbacks are fixed in advance: the mean-field-control core if fictitious play stalls, and the reduced aircraft model for sweeps if 6-DOF simulation is too slow.

The thesis code and manuscript are available on request.
