---
layout: default
categories: [Aerospace, Math, Python, Aerodynamics]
title: "Joukowsky Airfoils"
image: "image.png"
description: "Potential-flow theory of Joukowsky airfoils. Derives the stream functions for flow around a circular cylinder, maps them conformally onto an airfoil, and includes a Python program that visualizes the transform and the resulting flow field. Team of 3; I did most of the work."
files:
  - name: "Project Report"
    path: "Airfoils_and_Joukowsky_transform.pdf"
  - name: "Python Code"
    path: "code/joukowski_airfoil.py"
group: "optimization"
order: 5
summary: "Potential-flow theory of Joukowsky airfoils, with a Python tool whose sliders reshape the mapped airfoil and its flow field."
---

## The report

The report builds potential-flow theory from Laplace's equation: the elementary flows and their stream functions, flow around a circular cylinder, and the Joukowsky map that carries the cylinder flow onto an airfoil.

## The visualizer

The Python program shows the circle before and after the map and the flow around the resulting airfoil. Six sliders control the horizontal and vertical offset of the circle, its radius, the angle of attack, the free-stream speed and the strength of the transform, so the effect of each parameter on the shape and the flow can be seen directly.
