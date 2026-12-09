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

| Requirement | Target |
| --- | --- |
| Handle deflection at 600 in-lbf | **≥ 1.0 in** (larger is better: more sensitivity) |

### Safety requirements

| Failure mode | Required safety factor | Criterion |
| --- | --- | --- |
| Static strength (yield or brittle fracture) | X<sub>o</sub> ≥ 2 | Yield strength for ductile materials, ultimate strength for brittle materials |
| Crack growth from an assumed 0.04 in (1 mm) surface crack | X<sub>K</sub> ≥ 2 | K<sub>IC</sub> / K, with K = 1.12 σ √(πa) |
| Fatigue, 10⁵ cycles, fully reversed | X<sub>S</sub> ≥ 1.5 | Fatigue strength at 10⁵ cycles / stress amplitude |

### Economic and environmental considerations

Beyond the hard requirements, the design was judged on:

- **Cost:** low material cost and good machinability.
- **Weight:** lighter is easier to handle.
- **Sustainability:** the material should be recyclable and resistant to fresh-water corrosion.

### Design freedom

Any material could be used, and the wrench did not have to be rectangular or have a uniform cross-section. The design variables were the **material**, the **cross-section dimensions** (width h in the bending plane and thickness b), and the overall **geometry**.


