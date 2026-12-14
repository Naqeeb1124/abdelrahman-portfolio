---
layout: default
categories: [Web Development, Aerospace, CAD, Python, Programming]
title: "Web-Based Airfoil Coordinate Generator"
description: "Web tool that generates NACA 4-digit airfoil coordinates and converts coordinate CSV files into the XYZ curve format SolidWorks imports. It has a Python/Flask backend and a React frontend, with a public demo."
files:
  - name: "Full source code (ZIP)"
    path: "full-source-code.zip"
  - name: "Run Application"
    path: "run_application.py"
  - name: "Quick Start Guide"
    path: "QUICK_START.md"
  - name: "Backend Source (GitHub)"
    path: "https://github.com/Naqeeb1124/abdelrahman-portfolio/tree/main/_projects/16-airfoil-coord-generator-xyz/airfoil-backend"
  - name: "Frontend Source (GitHub)"
    path: "https://github.com/Naqeeb1124/abdelrahman-portfolio/tree/main/_projects/16-airfoil-coord-generator-xyz/airfoil-generator"
group: "software"
order: 2
summary: "Flask and React tool that generates NACA 4-digit airfoil coordinates and converts them to the XYZ curve format SolidWorks imports."
---

## What it does

- **NACA 4-digit airfoils.** Enter a code such as 2412 and get the x, y coordinates of the section.
- **CAD import.** Upload a CSV of airfoil coordinates and get the three-column XYZ format that SolidWorks reads with *Curve Through XYZ Points*.

The backend is Python and Flask, and the frontend is React. A [public demo](https://airfoil-generator-solidworks.onrender.com/) is hosted on a free tier and can take about a minute to start.

## Running it locally

```bash
python run_application.py
```

The script installs the dependencies and serves the app at http://localhost:5000.
