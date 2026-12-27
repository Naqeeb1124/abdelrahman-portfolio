---
layout: default
group: research
order: 3
kind: Preprint
title: "Concave Four-Body Relative Equilibria Are Unstable, and Moeckel's Conjecture Holds for Four Bodies"
summary: "Proves the four-body case of Moeckel's conjecture, a problem in celestial mechanics that was open until December 2026: no concave four-body central configuration, for any positive masses, gives a spectrally stable relative equilibrium. The proof is computer assisted, with every inequality verified in rigorous interval and Taylor-model arithmetic."
description: "A relative equilibrium of the Newtonian n-body problem is a configuration that rotates rigidly. Moeckel conjectured that if such a motion is linearly stable, its configuration is a nondegenerate minimum of the Newtonian potential. A nine-body counterexample is known. This paper proves the four-body case."
context: "Sole-author preprint, archived on Zenodo"
period: "2026"
role: "Sole author: mathematics, proofs, verification code and Lean 4 formalization"
categories: [Celestial Mechanics, N-Body Problem, Computer-Assisted Proof, Interval Arithmetic, Lean 4, Python]
link: https://github.com/Naqeeb1124/moeckel-four-body
files:
  - name: "Paper (Zenodo, doi:10.5281/zenodo.24788414)"
    path: "https://doi.org/10.5281/zenodo.24788414"
  - name: "Code and certificate records (Zenodo, doi:10.5281/zenodo.24788481)"
    path: "https://doi.org/10.5281/zenodo.24788481"
---

## Citation

A. Alnaqeeb, *Concave four-body relative equilibria are unstable, and Moeckel's conjecture holds for four bodies*, preprint (2026), [doi:10.5281/zenodo.24788414](https://doi.org/10.5281/zenodo.24788414). Code: *moeckel-four-body* v1.0 (2026), [doi:10.5281/zenodo.24788481](https://doi.org/10.5281/zenodo.24788481).

## The problem

A relative equilibrium is a solution of the Newtonian n-body problem in which the bodies rotate rigidly, like a frozen constellation turning about its centre of mass. Its shape is a central configuration. Moeckel conjectured that whenever such a motion is linearly stable, its configuration is a nondegenerate minimum of the Newtonian potential on the shape sphere; the question appears as Problem 16 in the list of Albouy, Cabral and Santos. A recent preprint gives a counterexample with nine bodies. The case of four bodies was open until December 2026.

## The result

No concave planar four-body central configuration, for any positive masses, generates a spectrally stable relative equilibrium. Together with Tomar's theorem that every convex four-body central configuration is a nondegenerate minimum, this proves Moeckel's conjecture for four bodies.

Hu and Wu independently proved the same result by a different method ([arXiv:2612.05960](https://arxiv.org/abs/2612.05960)). Their preprint and the first version of this paper appeared on the same day, 3 December 2026.

## How the proof works

The proof is computer assisted. Hand-proved lemmas reduce the theorem to a finite list of inequalities on boxes in compact parameter spaces, and a program verifies each inequality in rigorous arithmetic: Arb ball arithmetic through python-flint on the CPU, and outward-rounded IEEE double intervals on the GPU.

- **Seven charts** cover the parameter space of concave configurations.
- **Degeneracies divided out exactly.** Where the equations degenerate (collisions, a dominant interior mass, and the symmetric (1 + 3)-gon), structural lemmas proved by hand remove the degeneracy before any box is tested.
- **Exact linearization.** The paper gives exact formulas for the linearization of every noncollinear four-body central configuration.
- **Proofs without subdivision** in three limits: the (1 + 3)-gons, vanishing interior mass, and dominant interior mass, with one bound for all ratios of the outer masses.
- **Formal proofs.** The polynomial root facts behind the instability certificate are proved in Lean 4 with Mathlib.

## The computation

Every chart ends with zero unresolved boxes.

| Chart | Boxes | Time |
|---|---|---|
| GPU bulk | 453,688 | 52 s |
| CPU bulk | 174,996 | 86 min |
| Collision A | 14,004 | 25 min |
| Collision C | 1,116 | 1 min |
| Collision D | 2,306 | 2 min |
| Dominant interior mass | 60,353 | 11 min |
| (1 + 3)-gon, chart t | 174,649 | 24 min |
| (1 + 3)-gon, chart s | 146,275 | 17 min |

That is 1,027,387 certified boxes in total, on an 8-core CPU and an RTX 3090. The repository reproduces every record, and Appendix A of the paper maps each lemma to the code that checks it.
