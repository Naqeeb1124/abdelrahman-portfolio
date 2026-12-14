---
layout: default
title: "Robotic Arm Design & Control"
description: "Design, kinematic modelling and build of a 3-DOF servo-driven robotic arm. Analytical forward and inverse kinematics run in a MATLAB digital twin with joint limits, reach scaling and smoothed trajectories, which commands the Arduino-controlled hardware over serial. The links are laser-cut plywood Warren trusses sized around the servos' torque limits. Team of 4; I did the technical work."
categories: [Mechatronics, Robotics, Control Systems, CAD]
image: "robitic-arm.png"
files:
  - name: "Project Report"
    path: "Mechatronics_Project_Report.pdf"
  - name: "Arduino Control Code"
    path: "Arduino_matlab/Arduino_matlab.ino"
  - name: "MATLAB Visualization & Control"
    path: "Arduino_matlab/visualization_and_control_script.m"
  - name: "SolidWorks - Arm"
    path: "solidworks-parts/arm.SLDPRT"
  - name: "SolidWorks - Baseplate Cutout"
    path: "solidworks-parts/baseplate-cutout.SLDPRT"
  - name: "SolidWorks - Forearm"
    path: "solidworks-parts/forearm.SLDPRT"
  - name: "SolidWorks - Part2"
    path: "solidworks-parts/Part2.SLDPRT"
  - name: "DXF - Arm"
    path: "dxf files/arm.DXF"
  - name: "DXF - Baseplate"
    path: "dxf files/baseplate.DXF"
  - name: "DXF - Forearm"
    path: "dxf files/forearm.DXF"
group: "gnc"
order: 4
context: "SPC 428 Mechatronics, Zewail City"
period: "Fall 2025"
summary: "3-DOF servo arm with analytical forward and inverse kinematics and a MATLAB digital twin that drives the Arduino hardware over serial."
---

## Kinematics

The arm is a yaw–pitch–pitch chain: a rotating base, a shoulder and an elbow. Forward kinematics gives the tip position from the three joint angles, and a geometric inverse-kinematics solution (atan2 and the law of cosines) gives the joint angles for a target point.

## Digital twin

A MATLAB model of the arm, written without the Robotics Toolbox, takes targets as Cartesian coordinates or keyboard commands. It clamps targets above the floor, scales unreachable targets back into the workspace, enforces the servo limits, and interpolates smooth joint trajectories. The same script drives the hardware over a serial link to an Arduino Uno.

## Hardware

The links are laser-cut 3 mm plywood Warren trusses (17 cm and 18.95 cm), light enough for SG90 servos: the shoulder's static load is 0.39 kg·cm against a 1.8 kg·cm stall torque, a safety factor of about 4.6. Positions were checked against a calibrated LiDAR camera.
