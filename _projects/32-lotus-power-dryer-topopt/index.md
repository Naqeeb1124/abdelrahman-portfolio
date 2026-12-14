---
layout: default
group: research
order: 2
math: true
kind: Industry internship
title: "Flow Splits That Hold at Every Fan Speed"
summary: "A dryer's shelves must get the same airflow whether the fans run slow or fast. I proved when a flow split is independent of the operating point, derived certified bounds on how far it drifts, and tested multi-point topology optimisation; on the 20-shelf dryer, plates calibrated with RANS hold every shelf within 2.5% from 0.5 to 5 m/s."
status: "Two manuscripts in preparation: my sole-author flow-split theory paper, being revised after three internal reviews, and a team paper on the 20-tray dryer design, of which I am first author."
period: "Jun 2026 to present"
supervision: "CFD and machine learning researcher at Lotus Power, supervised by Dr. Basem Badr"
context: "Industry internship, Lotus Power"
role: "Sole author of the flow-split theory paper; first author of the team dryer design paper"
description: "In a fan-driven distributor the fan curve sets the operating point, and the operating point moves the flow split. This work characterises splits that do not move, bounds the drift of those that do, and applies both to the internal airflow of a 20-shelf industrial food dryer."
categories: [Flow Distribution, Topology Optimization, Network Theory, Navier–Stokes / Brinkman, RANS CFD, Ansys Fluent, OpenFOAM, Lean 4, Python]
image: "multipoint-to-results.png"
image_alt: "Top: five optimised two-dimensional distributor layouts. Bottom: maldistribution against Reynolds number for each design, and outlet flows at Re 1 and 100"
image_caption: "Multi-point topology optimisation of a two-dimensional laminar distributor with eight outlets. Designs optimised at one Reynolds number drift away from it; the two-point design (Re 1 and 100) stays within about 3% from Re 1 to 100, while the open plenum degrades from under 1% to over 20%. Stars are independent icoFoam checks."
---

## The problem

Lotus Power's batch dryer holds 20 shelves of product, and every shelf must see the same air speed: about 2 to 3 m/s in normal running and up to 5 m/s at full fan output, with every shelf within ±10%. Internal plates and headers can even out the flow at one fan speed. The question that drove this work is whether a design can stay even at *every* fan speed.

## Why the fan curve matters

A fan drives a total flow $$Q$$ that solves $$F(Q) = P(Q)$$, where $$F$$ is the fan curve and $$P$$ the network's pressure drop. If every passage loses pressure with the same power of the flow, $$p_e(q) = c_e\,q\,|q|^{n-1}$$, the fan only scales the flow: the split $$s = q/Q$$ is fixed and the fan enters only through one scalar equation. Real passages mix a viscous and an inertial term,

$$p_e(q) = a_e\,q + b_e\,q\,|q|,$$

and then the split moves with the operating point. The fan curve stops being a detail exactly here.

## Theory

For networks with two-term losses:

- **Invariance.** The split is the same at every operating point if and only if the viscous and the inertial pressure balances both hold. **Two operating points decide** whether a network is invariant; losses with $$r$$ exponents need $$r$$ points.
- **Ladders.** Closed-form invariant ladder manifolds. One geometric knob per channel is not enough for U-ladders with three or more channels or Z-ladders with five or more, under the stated conditions; two independent knobs per channel always suffice.
- **Real friction.** With real friction laws the conditions become friction and junction balances on every cycle; for Colebrook–White pipes of equal roughness they hold per Reynolds-number stratum.
- **Certified drift bounds.** When the balances fail, the drift of the split is bounded by the balance defects, at each operating point and uniformly in it. In the tests the bound is 1.05 to 6.69 times the true drift.
- **Formal checks.** The two-point rigidity theorem and the secant-constant theorem, including its sharpness, are machine-checked in Lean 4 with Mathlib.

## Multi-point topology optimisation

A two-dimensional laminar distributor (Navier–Stokes–Brinkman, eight outlets) is optimised for a uniform split at one, two or three Reynolds numbers: 27 runs in all, seven sets of design points with three starting designs each, plus six runs with a max-like objective. Each design is then checked as built, with no-slip walls, from Re 1 to 200 and cross-checked with icoFoam (figure above).

- Designs whose design points include both Re 1 and Re 100 keep the worst outlet within 2.5 to 7.0% of uniform over Re 1 to 100; designs optimised at one point or at interior points range from 4.1 to 32.8%.
- No design holds at Re 200.
- The as-built split depends on small solid posts a few cells across: removing pieces under 20 cells takes one design at Re 100 from 3.3% to 18.2%.
- Differences between individual design-point sets are not statistically resolved, and the paper says so.

## The 20-shelf dryer

<figure>
  <img src="{{ '/projects/32-lotus-power-dryer-topopt/dryer-rans-check.png' | relative_url }}" alt="Left: shelf flow along 20 shelves for the empty cabinet and four plate designs at 3.5 m/s. Right: worst shelf deviation against mean shelf velocity from 0.5 to 5 m/s" loading="lazy">
  <figcaption>Two-dimensional steady RANS (Fluent, k-ω SST) of the 20-shelf dryer. (a) The empty cabinet starves the far shelves; plates sized from the network model with assumed loss coefficients do little better, while plates recalibrated against CFD give a flat profile. (b) Worst shelf deviation over the fan range: one coefficient per plate (blue) stays within 2.52%, and two coefficients per plate (green) within 1.47%.</figcaption>
</figure>

The network theory sizes one throttling plate per shelf. Two-dimensional steady RANS then checks the design across the fan range on a 5 mm mesh and a wall-resolved mesh:

| Plate calibration | Worst shelf deviation, 0.5–5 m/s |
|---|---|
| One coefficient per plate, calibrated at 3.5 m/s | ≤ 2.52% (5 mm mesh), ≤ 2.95% (wall-resolved) |
| Two coefficients per plate, fitted at 0.5 and 5 m/s | ≤ 1.47% (5 mm mesh), ≤ 1.60% (wall-resolved) |

The two-coefficient plates cost at most 2% more pressure drop. Neither reaches exact invariance, consistent with the theory: one knob per shelf generally cannot satisfy both balances.

## Team paper: designing the dryer

A second paper, with the team's CFD engineers, designs the full 20-shelf, two-pass dryer with a reduced-order model, parametric CAD and 3D CFD. In 3D CFD the selected layout was first badly non-uniform (0.56 to 4.83 m/s across trays), because the blower jets dominate the small plate and heater losses. CFD-in-the-loop optimisation of the trim plates brought it to a 2.65 m/s mean gap speed with a coefficient of variation of 0.011 and a worst tray within 2.0% (3.7% on a second mesh), with 593 to 601 m³/h of blower flow. A frozen-flow water-vapour model then gives the outlet humidity of each pass, and batch schedules are computed for bee pollen, apple, red pepper and basil.

## How it started

The first phase (June to September 2026) was a 2D reduced model of the cabinet with a damped-Newton Navier–Stokes/Brinkman solver, a discrete adjoint checked against finite differences, and an optimality-criteria update. It cut the tray-speed coefficient of variation from 0.50 to 0.09 at one operating point. A design review then showed the model's limits (single-row speed sampling, coarse shelf gaps, an idealised fan bank), and the question of what happens away from that one operating point led to the work above.
