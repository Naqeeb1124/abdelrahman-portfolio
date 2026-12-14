---
layout: default
categories: [Programming]
title: "Shape Hunt Game"
description: "Object-oriented C++ puzzle game built on the CMU Graphics library. The player moves, rotates, resizes and flips six composite shapes, built from basic shapes through inheritance and polymorphism, to match targets across progressive levels with lives and scoring. Toolbar actions are polymorphic operation classes created by a factory method."
link: https://github.com/Naqeeb1124/FOR-C-PROJECT
files:
  - name: "Full ZIP file"
    path: "ShapeHuntGame.zip"
group: "software"
order: 4
summary: "Object-oriented C++ puzzle game: composite shapes built through inheritance and polymorphism, with levels, lives and scoring."
---

## The game

The player sees a target shape on a grid and has to match it with their own shape by moving, rotating, resizing and flipping it. Levels get harder as the game goes on, with lives and a score.

## Design

- **Shapes.** An abstract `Shape` class with three basic shapes (rectangle, circle, triangle). Six composite shapes (sign, house, person, car, flower, robot) are built from them, from two parts up to four parts of three kinds.
- **Operations.** Every toolbar action is a subclass of `Operation`, created by a factory method in the application manager, so adding an action does not touch the rest of the code.
- **Graphics.** Drawing and input go through the CMU Graphics library behind a `GUI` class; a `Grid` class manages the board.

The project builds with CMake or a Makefile.
