---
layout: default
categories: [Celestial Mechanics, Dynamical Systems, Computer-Assisted Proof]
title: "Moeckel's Conjecture for Four Bodies"
description: "Preprint: Concave four-body relative equilibria are unstable, and Moeckel's conjecture holds for four bodies (A. Alnaqeeb, 2026). doi:10.5281/zenodo.24788414"
link: "https://github.com/Naqeeb1124/moeckel-four-body"
files:
  - name: "Paper (Zenodo, doi:10.5281/zenodo.24788414)"
    path: "https://doi.org/10.5281/zenodo.24788414"
  - name: "Code and certificate records (Zenodo, doi:10.5281/zenodo.24788481)"
    path: "https://doi.org/10.5281/zenodo.24788481"
---

## Abstract
A relative equilibrium of the Newtonian n-body problem is a configuration that rotates rigidly. Moeckel conjectured that if such a motion is linearly stable, its configuration is a nondegenerate minimum of the Newtonian potential on the shape sphere (Albouy, Cabral and Santos, Problem 16). A recent preprint gives a counterexample with nine bodies and the case of four bodies was open. We prove that no concave planar four-body central configuration, for any positive masses, generates a spectrally stable relative equilibrium. Together with Tomar's theorem that every convex four-body central configuration is a nondegenerate minimum, this proves Moeckel's conjecture for four bodies.

## Method
The proof is computer assisted. Hand-proved lemmas reduce the theorem to inequalities on boxes in seven compact charts, and the code verifies them in rigorous interval and Taylor-model arithmetic: Arb through python-flint on the CPU, and outward-rounded IEEE double intervals on an RTX 3090. About 1.03 million boxes are certified with none left unresolved. Lean 4 proofs cover the polynomial root facts behind the instability certificate.

## Citation
A. Alnaqeeb, *Concave four-body relative equilibria are unstable, and Moeckel's conjecture holds for four bodies*, preprint (2026), [doi:10.5281/zenodo.24788414](https://doi.org/10.5281/zenodo.24788414).
