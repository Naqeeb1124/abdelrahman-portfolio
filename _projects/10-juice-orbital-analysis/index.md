---
layout: default
categories: [Aerospace, Orbital Mechanics, MATLAB, Simulink, Math]
title: "Rebuilding JUICE's Trajectory from Physics"
description: "ESA JUICE's cruise to Jupiter, computed from planet positions, gravity and published mission constraints. The spacecraft ephemeris is never an input: it is only used afterwards to check the result. The design uses a multi-revolution Lambert solver, multiple shooting in a full n-body model, primer vector theory and an interval search that bounds the global optimum. A Simulink model then flies it with navigation errors and correction manoeuvres."
image: "image.png"
video: "juice-flight-replay.mp4"
video_poster: "video-poster.jpg"
video_alt: "Replay of the simulated JUICE cruise from Earth to Jupiter with its flybys"
video_caption: "Replay of one simulated flight in Simulink with launch, tracking and manoeuvre errors on, from Earth to Jupiter. Close passes are enlarged at the top right."
link: https://github.com/Naqeeb1124/juice-trajectory
files:
  - name: "Technical Report"
    path: "juice_from_physics_report.pdf"
  - name: "Mission Analysis Report (2025)"
    path: "202200281 mission analysis.pdf"
group: "propulsion"
order: 1
context: "Self-directed project"
period: "Started Mar 2025"
summary: "ESA JUICE's gravity-assist cruise to Jupiter, designed from physics alone in MATLAB and flown in Simulink with navigation errors. The flown trajectory is used only to check the result."
---

## Approach

- **Search.** A multi-revolution Lambert solver and flyby geometry search over dates, revolutions, branches and planet sequences.
- **N-body design.** Two-sided multiple shooting with exact derivatives joins the legs in one model: Sun, planets, Moon, solar pressure, relativity and Earth's oblateness.
- **Optimality.** Primer vector theory checks each manoeuvre. In the patched-conic model, an interval search proves that no route in a stated box of dates improves on the best solution by more than 0.13 m/s.
- **Flight.** A Simulink model flies the design with launch, tracking and manoeuvre errors, a navigation filter and guidance.

## Results

FIXED uses ESA's launch day, planned lunar altitude and planet sequence. Everything else is computed.

| | FIXED design | Flown by JUICE |
|---|---|---|
| Moon | 19 Aug 2024, 750 km (given) | 19 Aug 2024, 752 km |
| Earth | 20 Aug 2024, 5905 km | 20 Aug 2024, 6832 km |
| Venus | 31 Aug 2025, 5106 km | 31 Aug 2025, 5088 km |
| Earth | 29 Sep 2026, 8627 km | 28 Sep 2026, 8639 km |
| Earth | 19 Jan 2029, 4732 km | 17 Jan 2029, 4633 km |
| Jupiter | 19 Aug 2031, 5.71 km/s | 21 Jul 2031, 5.75 km/s |

The flown column comes from ESA's trajectory file. Encounters after December 2026 are its predictions.

- The four-week difference at Jupiter comes from the date ESA chose for its tour of the moons. With that date, every flyby falls within 1.3 hours of the reference.
- In 120 simulated flights with all errors, every flight reaches Jupiter. Corrections cost 29.8 m/s on average.

## Correction

An earlier version of this page reported a 2.7 km/s mismatch at Jupiter arrival. That comparison was wrong: it used the speed two days before arrival, deep in Jupiter's gravity, instead of the excess speed of 5.75 km/s.
