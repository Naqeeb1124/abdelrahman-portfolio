---
layout: default
group: space
order: 1
title: "Can Satellite Operators Learn to Trust a Coordinator?"
summary: "Game-theoretic study of collision-avoidance coordination between two satellite operators: private, randomized maneuver recommendations cut the coordinator's cost by 31% on paper, but only a targeted safety margin lets operators learn them, after about 13 past events."
description: "When two operators' satellites have a predicted close approach, a neutral coordinator can recommend who burns and how much, but it has no authority. This project asks what private, randomized recommendations (a correlated equilibrium) are worth when operators must learn the rule from past events and the coordinator does not know their costs exactly."
context: "Independent research"
period: "Nov 2026"
role: "Sole author: model, derivations, code and analysis"
categories: [Space Traffic Management, Game Theory, Correlated Equilibrium, Linear Programming, Collision Probability, Python, MATLAB]
image: "private_vs_public.png"
image_alt: "Realised coordinator cost against the number of past events for four recommendation rules, with bar charts comparing delta-v, collision probability and cost for public and private rules"
image_caption: "Realised coordinator cost when both operators have learned the rule from k past events (costs known). The textbook private rule (orange) never becomes learnable; with a targeted margin (blue) the private rule beats the public rule from 13 past events and approaches the known-rule limit."
link: https://github.com/Naqeeb1124/conjunction_ce
---

## The question

Two maneuverable satellites from different operators have a predicted close approach. Each operator would burn if the other did not, and would rather not if the other did. A neutral coordinator recommends who burns and how much; it has no authority, so a recommendation works only if following it is in each operator's own interest.

Game theory gives the coordinator a tool that beats any fixed rule on paper: private, randomized recommendations, a correlated equilibrium. The project asks what that tool is worth when two idealizations are dropped: operators do not know the rule and have to learn it from the past events they have seen, and the coordinator does not know the operators' costs exactly.

## Model

- **Collision probability** from a 2D short-encounter model with Gaussian position uncertainty.
- **Maneuvers** mapped to miss distance with linearized Clohessy–Wiltshire relative motion; the linearization is checked against two-body propagation in MATLAB (at most 19 mm of error).
- **Equilibria and rules.** Nash equilibria, obedience constraints and the coordinator's linear programs for public and private rules.
- **Learning.** Operators estimate the rule from past recommendations, both by simulation and by exact enumeration over every number of past events.
- **Cost uncertainty** handled with chance constraints and the scenario approach.

## Findings (baseline conjunction)

- **On paper**, with the rule and costs known, the best private rule costs 31% less than the best public rule. It spends more delta-v (1.63 against 1.00 cm/s) to buy a lower collision probability (1.07 × 10⁻⁵ against 2.91 × 10⁻⁵). Without a coordinator, nobody maneuvers in 4.9% of events.
- **The textbook rule cannot be learned.** It leaves an operator exactly indifferent, so any estimation error breaks it; its realised cost stays about 15 times the public rule's for every number of past events from 5 to 10,000.
- **Where the margin goes matters.** The same margin on every obedience constraint is capped near 1.9 × 10⁻⁴, because of one constraint that needs no protection. A margin targeted at the two constraints where an operator is unsure what the other was told can be five times larger.
- **How many past events.** With the targeted margin, the private rule beats the public rule from 13 past events (exact enumeration); with the same margin everywhere it takes 96. The gain grows to 19% at 100 events and 27% at 1,000, against the 31% limit.
- **Thin evidence decides the number.** If operators treat a never-seen recommendation as uninformative, the private rule wins at every count, so "how many events" measures how far operators trust thin evidence rather than a constant of the problem.

## Limitations

Costs and uncertainty sizes are synthetic. The collision model assumes straight-line relative motion and constant covariance, maneuvers are tangential and linearized, and the study covers two operators and one decision time, apart from a batch experiment with many conjunctions that treats them as independent. The repository's RESULTS.md lists every number with the run that produced it, and DERIVATIONS.md derives every formula.
