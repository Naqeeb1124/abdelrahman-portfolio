---
layout: default
group: research
order: 5
kind: Work in progress
title: "Where Does a Group That Watches Itself Settle?"
summary: "Vehicles choose between two sites, and each wants to end up where most of the others are. When some of them cannot move, the group can settle at a different site from the one that mean-field theory's usual tie-breaker, the minimiser of the potential, picks out."
description: "A mean field game can have several equilibria. A common way to pick one is to minimise the game's potential. This project asks whether a finite group whose members watch each other and react settles on that same equilibrium."
context: "Independent research, work in progress"
period: "Summer 2026 to present"
status: "Work in progress: the numbers are computed, the proof is a draft."
categories: [Mean Field Games, Dynamic Games, Equilibrium Selection, Multi-Agent Systems, Python]
image: "fifty-vehicles.png"
image_alt: "Share of 50 vehicles at site 1 over time: the mean and six simulated runs rise from 0.56 to about 0.74, while the plan that minimises the potential falls to about 0.14"
image_caption: "Fifty vehicles, ten of them stuck at site 2, with 28 at site 1 at the start. The vehicles gather at site 1 (blue: exact mean, grey: six simulated runs). The plan that minimises the potential sends them to site 2 (dashed)."
---

## The question

Large groups are often planned with a mean field game, which replaces many vehicles by a continuous crowd. That game can have several equilibria, so a rule is needed to choose one. A common choice is the equilibrium that minimises the game's potential. For two sites and identical players, [Cecchin, Dai Pra, Fischer and Pelino](https://arxiv.org/abs/1810.05492) proved that the finite game leads to that choice when the horizon is long enough and the start is not evenly split.

Real groups are not identical. What happens when some vehicles are slow, or cannot move at all?

## The example

Fifty vehicles choose between two landing sites. Every vehicle sees where all the others are and can change its mind at any time, but moving costs effort. At the end, each one wants to be at the site that most of the others chose. Ten vehicles are stuck at site 2.

| At site 1 at the start | The 50 vehicles choose | The minimiser chooses |
|---|---|---|
| 24 | site 2 | site 2 |
| 26 | **site 1** | **site 2** |
| 28 | **site 1** | **site 2** |
| 29 | **site 1** | **site 2** |
| 31 | site 1 | site 1 |

The group follows the site that is ahead now. The minimiser also weighs how hard the vehicles are to move, so it prefers the site with the stuck ones. Between 26 and 29 the two disagree, and both outcomes are equilibria of the mean field game.

The vehicles' choices come from solving the exact 50-vehicle game for every starting count.

## Why it matters

Software that solves the mean field game returns one equilibrium, and it need not be the one the group would play. In this example, with default settings, the solvers in MFGLib and OpenSpiel that converged sent the movable vehicles to site 2 for every start tried, from 24 to 31 at site 1.

## Limitations

- The effect depends on a steep reward for being with the majority. With a more gradual reward the disagreement shrinks, and for 50 vehicles it can nearly vanish.
- It is sensitive to shared disturbances. A small random shock that hits the whole group at once removes most of it.
- The model has two sites and no vehicle dynamics. It has not been tested on hardware.

## Status

A draft proof covers groups of any size. It still has to be checked and has not been peer reviewed. The numbers above are computed.
