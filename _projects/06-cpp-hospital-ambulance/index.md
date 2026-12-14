---
layout: default
categories: [Programming, Data Structures & Algorithms]
title: "Ambulance Management System"
description: "C++ simulation of ambulance dispatch across multiple hospitals. Emergency patients are served by severity, with car-type rules for special and normal patients, request cancellations, forwarding of emergencies between hospitals, and summary statistics. Team project for CIE 205 (Data Structures & Algorithms); I did most of the work."
link: https://github.com/Fatma-Hassaan/Ambulance_management_system
files:
  - name: "Full code(ZIP)"
    path: "Ambulance-management.zip"
group: "software"
order: 5
context: "CIE 205 Data Structures and Algorithms, Zewail City"
summary: "C++ discrete-event simulation of ambulance dispatch across several hospitals, with severity queues, car-type rules and summary statistics."
---

## The simulation

Patients request ambulances across several hospitals, and the program simulates dispatch over time:

- **Emergency** patients are served first, in order of severity, and are forwarded to another hospital when none of their hospital's cars is free.
- **Special** patients can only be served by special cars; **normal** patients use normal cars and may cancel their request.
- Two car types travel at different speeds over a distance matrix between hospitals.

It reads the scenario from a file, runs in an interactive or a silent mode, and writes summary statistics for comparing allocation policies.
