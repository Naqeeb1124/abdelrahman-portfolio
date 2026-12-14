---
layout: default
categories: [Aerospace, CAD, CAM, Mechanical Design]
title: "Rocket Part CAD + CAM"
image: "image.png"
description: "Manufacturing plan for two parts of a mini rocket assembly (P-1003 and P-1004). Parts were modeled in SolidWorks and CNC-turning toolpaths built in Mastercam (turning, drilling, boring, grooving, internal threading). Theoretical machining times are compared with the actual times. Team project; I was responsible for part P-1004 (CAD, CAM toolpaths, and machining analysis)."
files:
  - name: "Final Report"
    path: "Final Report (Task 4) (REE 222) (Group 2).pdf"
  - name: "Part 1004 CAD"
    path: "parts-cad-cam/part1004-cad.pdf"
  - name: "Part 1004 CAD Drawing"
    path: "parts-cad-cam/part1004-cad.SLDDRW"
  - name: "Part 1004 CAM File (Mastercam)"
    path: "parts-cad-cam/cam-p1004.emcam"
group: "design"
order: 3
context: "REE 222 Engineering Production, Zewail City"
summary: "SolidWorks models and Mastercam CNC-turning toolpaths for two mini-rocket parts, with theoretical machining times compared against measured ones."
---

## Parts

| Part | Stock | Operations |
|---|---|---|
| P-1003 | 0.8 in long, 1 in diameter | external turning, drilling, boring, grooving, parting off |
| P-1004 (my part) | 1.2 in long, 1 in diameter | external turning, grooving, drilling, internal threading, internal taper turning, parting |

Both parts were modelled in SolidWorks, and the CNC turning toolpaths were built in Mastercam.

## Machining time

| Part | Measured | Theoretical |
|---|---|---|
| P-1003 | 2 min 24 s | 1 min 1 s |
| P-1004 | 1 min 2 s | 42 s |

The report attributes the differences to setup time and to differences in feed rate (0.0047 against 0.004 in/rev for P-1003, 0.019 against 0.0028 in/rev for P-1004).
