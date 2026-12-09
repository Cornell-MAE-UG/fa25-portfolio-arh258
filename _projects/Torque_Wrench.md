---
layout: project
title: "Torque Wrench Design"
description: "Design and FEM analysis of a 600 in-lbf, 3/8 in drive horizontally indicating torque wrench (MAE 3270, Fall 2026)"
technologies: [Ansys, Granta, Fusion]
image:
---


# Torque Wrench Overview and Requirements
This project is the final design project for MAE 3270 (Mechanics of Engineering Materials). The goal was to design a **non-ratcheting, 3/8 in drive, horizontally indicating torque wrench rated for 600 in-lbf**, combining material selection, stress analysis, fracture mechanics, fatigue, CAD and finite element analysis into one assignment.

The process had four stages:

1. **Hand calculations:** a MATLAB script based on beam theory, checked against a provided baseline design, which is used to iterate the revised design.
2. **Material selection:** Used Granta EduPack charts to evaluate possible materials.
3. **CAD:** a model of the improved design was built in Autodesk Fusion.
4. **FEM:** stress and deflection analysis of both the baseline and the improved design in ANSYS Mechanical, compared against the hand calculations.

- Rated torque: **T = 600 in-lbf**, applied as a lateral force P = T/L at the handle
- Fatigue loading: **fully reversed ±600 in-lbf for 10⁵ cycles** (R = −1).
- Boundary condition: the upper 0.4 in of the 3/8 in square drive is held fixed

### Performance requirement

Performance Requirement
- Minimum handle deflection at the rated 600 in-lbf: 1.0 in

### Safety requirements

| Failure mode | Required safety factor |
| --- | --- | 
| Static strength (yield or brittle fracture) | X<sub>o</sub> ≥ 2 |
| Crack growth from an assumed 0.04 in (1 mm) surface crack | X<sub>K</sub> ≥ 2 |
| Fatigue, 10⁵ cycles, fully reversed | X<sub>S</sub> ≥ 1.5  |

### Economic and environmental considerations

The design also considered:

- **Cost:** low material cost and good machinability.
- **Weight:** lighter is easier to handle.
- **Sustainability:** the material should be recyclable and resistant to fresh-water corrosion.

# 1 The Baseline Design
## 1.1 Results
1. Results from hand calculation of base design showing maximum normal stress (anywhere) and deflection of the load point.
2. Results from FEM calculation of base design. From the FEM find the maximum normal stress (anywhere) and deflection of the load point.

## 1.2 Results
1. How do the FEM and hand calculated maximum normal stresses compare? If they differ significantly, why?
2. How do the FEM and hand calculated displacements compare? If they differ, why?

# 2 My Design
## 2.1 Results
1. Image(s) of CAD model. Must show all key dimensions.
2. Describe material used and its relevant mechanical properties.
3. Diagram communicating how loads and boundary conditions were applied to your FEM model.
4. Contour plot of maximum normal stress from FEM
5. Summarize results from FEM calculation showing maximum normal stress (anywhere) and load point deflection
6. Give weight in lb, cost in USD and summarize recyclability, machinability and corrosion resistance of your design.

## 2.2 Reflection
1. What other environmental, economic, safety or aesthetic factors would you consider in a design that you were going to manufacture and sell?
2. What additional information, knowledge and skills would you need to acquire to fully design, cost and manufacture such a torque wrench?
3. Beyond Google searching and AI queries, and if your job depended on it, how would you go about acquiring the requisite knowledge and skills and where might you find needed information
4. As you consider the above questions, why do you think that lifelong learning is essential for engineers? How do you envision yourself approaching continuous learning throughout your career?






