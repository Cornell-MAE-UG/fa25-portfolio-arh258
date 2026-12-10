---
layout: project
title: "Torque Wrench Design"
description: "Design and FEM analysis of a 600 in-lbf, 3/8 in drive horizontally indicating torque wrench (MAE 3270, Fall 2026)"
technologies: [Ansys, Granta, Fusion]
image: /assets/images/genimage.png
---


# Torque Wrench Overview and Requirements
This project is the final design project for MAE 3270 (Mechanics of Engineering Materials). The goal was to design a **non-ratcheting, 3/8 in drive, horizontally indicating torque wrench rated for 600 in-lbf**, combining material selection, stress analysis, fracture mechanics, fatigue, CAD and finite element analysis into one assignment.

The process had four stages:

1. **Hand calculations:** a MATLAB script based on beam theory, checked against a provided baseline design, which is used to iterate the revised design.
2. **Material selection:** Used Granta charts to evaluate possible materials.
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
**1. Results from hand calculation of base design showing maximum normal stress (anywhere) and deflection of the load point.**

The baseline wrench was modeled as a cantilever beam clamped at the drive, with the load applied at the end of the handle. The load acts sideways across the width h, so the beam bends about the axis through its thickness b.

**Baseline inputs (M42 steel)**

| Input | Value |
| --- | --- |
| Rated torque, T | 600 in-lbf |
| Length from drive to load point, L | 16 in |
| Width (in bending direction), h | 0.45 in |
| Thickness, b | 0.50 in |
| Young's modulus, E | 32 × 10⁶ psi |

**Equations**

- Load at the handle: P = T / L = 600 / 16 = 37.5 lbf
- Area moment of inertia: I = b h³ / 12 = (0.50)(0.45)³ / 12 = 3.797 × 10⁻³ in⁴
- Maximum normal stress (at the drive, where the bending moment is largest): σ<sub>max</sub> = T (h/2) / I
- Load point deflection: δ = P L³ / (3 E I)

**Results**

| Result | Value |
| --- | --- |
| Maximum normal stress | **35.56 ksi**, at the top and bottom surfaces of the handle at the drive |
| Load point deflection | **0.421 in** (fails the 1 in requirement) |

[View the MATLAB hand calculation code (PDF)]({{ "/assets/code.pdf" | relative_url }})


MATLAB output:

```
Stress and deflection analysis
load point deflection = 0.421 in  (fails this criterion)
max normal stress = 35.56 ksi

Safety factor results
safety factor for strength = 10.4
safety factor for crack growth = 1.06  (fails this criterion)
safety factor for fatigue = 4.22
```

These match the sample results given in the assignment, which verifies the script.

**2. Results from FEM calculation of base design. From the FEM find the maximum normal stress (anywhere) and deflection of the load point.**

<img src="{{ '/assets/images/deformation.png' | relative_url }}" alt="Granta chart 3" width="700">
<p><em>Overall deformation</em></p>

<img src="{{ '/assets/images/stressbig.png' | relative_url }}" alt="Granta chart 4" width="700">
<p><em>Overall Stress Distribution</em></p>

<img src="{{ '/assets/images/stresssmall.png' | relative_url }}" alt="Granta chart 4" width="700">
<p><em>Zoomed in Stress concentration</em></p>

Deflection of the load point: .4667in
Max Normal Stress: 96156 psi

## 1.2 Questions
**1. How do the FEM and hand calculated maximum normal stresses compare? If they differ significantly, why?**
The FEM maximum normal stress is 96.2 ksi, about 2.7 times the hand calculation of 35.56 ksi. The difference comes from the fact that the FEM peak is at the sharp corner where the drive meets the handle (see the zoomed stress plot). Beam theory ignores this corner. It assumes a perfectly clamped beam with stress varying smoothly through the depth, so it predicts only the nominal bending stress. In practice, there is a sharp corner that must transfer the load, which creates a stress concentration. In theory the stress at a perfectly sharp corner is unbounded, so the FEM peak keeps increasing as the mesh is refined, and it should be read as a local stress concentration rather than the true nominal stress. Away from the corner, along the top and bottom surfaces of the handle, the FEM stress is close to the hand calculation, because the handle behaves like a long, slender beam (L/h ≈ 36) where beam theory is accurate. In a real design, a fillet at the drive-handle junction would reduce this concentration.
**2. How do the FEM and hand calculated displacements compare? If they differ, why?**
The FEM load point deflection is 0.467 in, about 11% higher than the hand calculation of 0.421 in. The hand calculation assumes the handle is perfectly clamped at the drive center, so the beam starts bending only from that point clamped point. In the FEM, only the upper 0.4 in of the drive is fixed. The unclamped 0.1 in of the drive twists under the 600 in-lbf torque, and the drive-handle connection deforms locally, which adds to the load point deformation.
# 2 My Design
## 2.1 Results
**1. Image(s) of CAD model. Must show all key dimensions.**
<img src="{{ '/assets/images/fusion1.png' | relative_url }}" alt="Granta chart 3" width="700">
<p><em>Design in the Fusion portal.</em></p>

<img src="{{ '/assets/images/drawing.png' | relative_url }}" alt="Granta chart 4" width="700">
<p><em>Drawing with descriptive dimensions of Design.</em></p>


**2. Describe material used and its relevant mechanical properties.**
The material I decided to use is Ti-6Al-4V, so that my design would meet requirements. The baseline steel material was not a good selection for two main reasons: it did not have a high enough deflection, and the crack growth safety factor is too low. You could improve the deflection by thinning out the beam, but that decreases the crack growth safety factor. Thus, this material is not the right choice for the goals. 

First, we used Level 2 Granta to find a suitable family for the project requirements and objectives. I plotted fatigue strength against Young's modulus (Figure 1) and fracture toughness against Young's modulus (Figure 2), each with a slope-1 selection line.

<img src="{{ '/assets/images/matspic.png' | relative_url }}" alt="Granta chart 1" width="700">
<p><em>Figure 1: Level 2, fatigue strength vs. Young's modulus, with slope-1 line.</em></p>

<img src="{{ '/assets/images/mats2.png' | relative_url }}" alt="Granta chart 2" width="700">
<p><em>Figure 2: Level 2, fracture toughness vs. Young's modulus, with slope-1 line.</em></p>

Titanium alloys sit above the line on both charts. They are strong in fatigue relative to their stiffness, and tough relative to their stiffness. Some polymers and foams also sit above the fatigue line, but I excluded them because they are far too weak to carry the load in a reasonably sized handle. Steels sit near or below the lines because their high stiffness limits deflection. I am also relatively familiar with titanium alloys due to my work over this past summer.

I then used Level 3 combined with the project requirements to isolate a specific material to use for my design. 

<img src="{{ '/assets/images/tit2.png' | relative_url }}" alt="Granta chart 3" width="700">
<p><em>Figure 3: Level 3, fatigue strength vs. Young's modulus, materials passing all limits in color.</em></p>

<img src="{{ '/assets/images/tit.png' | relative_url }}" alt="Granta chart 4" width="700">
<p><em>Figure 4: Level 3, fracture toughness vs. Young's modulus, materials passing all limits in color.</em></p>


Among the titanium alloys that passed, I selected Ti-6Al-4V, annealed. It is the most widely used titanium alloy, and the least expensive of the high-strength grades. Its fracture toughness is several times that of the baseline M42, which solves the baseline's crack growth failure, and its modulus is about half that of steel, which roughly doubles the deflection for the same stress. 

To be conservative, I used the low end of Granta's range for strength, toughness and fatigue, and the midpoint for the other properties.

- Young's modulus: 16.65 x 10^6 psi (Granta range 16.0-17.3)
- Shear modulus: 6.17 x 10^6 psi (range 5.8-6.53)
- Poisson's ratio: 0.34 (range 0.31-0.37)
- Yield strength: 114 ksi (range 114-132)
- Fracture toughness: 76.4 ksi√in (range 76.4-97.4)
- Fatigue strength at 10^5 cycles, R = -1: 60.2 ksi (range 60.2-78.3, from Granta's fatigue strength model at 10^5 cycles)
- Fatigue strength at 10^7 cycles: 47.4-55.3 ksi (for reference only; the requirement is 10^5 cycles)
- Density: 0.160 lb/in^3 (range 0.159-0.161)
- Price: $11.60/lb (range $10.8-12.4)
- Recyclable: yes
- Fresh water durability: passes
- Machinability: poor (machining speed 38.2 sfm, much slower than steel or aluminum)
- Weldability: good

To be conservative, I used the low end of Granta's range for strength, toughness and fatigue, and the midpoint for the other properties:

**Hand calculation results (h = 0.375 in, b = 0.65 in, L = 16 in)**

| Result | Value | Requirement |
| --- | --- | --- |
| Load point deflection | 1.077 in | ≥ 1.0 in |
| Maximum normal stress | 39.38 ksi | — |
| Strength safety factor | 2.89 | ≥ 2 |
| Crack growth safety factor | 4.89 | ≥ 2 |
| Fatigue safety factor | 1.53 | ≥ 1.5 |

The design meets every requirement.

Manufacturing cost would increase overall as a tradeoff from the baseline. This material selection and CAD design meets objectives.

**3. Diagram communicating how loads and boundary conditions were applied to your FEM model.**

<img src="{{ '/assets/images/bcs.png' | relative_url }}" alt="Loads and boundary conditions" width="700">
<p><em>Loads and boundary conditions. (A) Zero displacement in X, Y and Z on the top 0.4 in of the drive. (B) 37.5 lbf force applied sideways across the handle width at the end face.</em></p>

**4. Contour plot of maximum normal stress from FEM**

<img src="{{ '/assets/images/stressmine.png' | relative_url }}" alt="Normal stress contour" width="700">
<p><em>Normal stress along the handle. The maximum of 63.9 ksi occurs at the corner where the drive meets the handle.</em></p>

**5. Summarize results from FEM calculation showing maximum normal stress (anywhere) and load point deflection**

<img src="{{ '/assets/images/deformationmine.png' | relative_url }}" alt="Deformation" width="700">
<p><em>Total deformation. The load point deflects 1.178 in.</em></p>

<img src="{{ '/assets/images/vonmiss.png' | relative_url }}" alt="Von Mises stress" width="700">
<p><em>Von Mises (equivalent) stress.</em></p>

| Result | FEM | Hand calculation |
| --- | --- | --- |
| Load point deflection | **1.178 in** | 1.077 in |
| Maximum normal stress (anywhere) | **63.9 ksi**, at the drive–handle corner | 39.4 ksi (handle) |
| Maximum von Mises stress | **109.3 ksi**, at the drive–handle corner | — |

The FEM deflection is 9.4% higher than the hand calculation, similar to the baseline (11%). Only the upper 0.4 in of the drive is fixed, so the drive twists slightly and the handle rotates at its root, which adds deflection at the load point. The design exceeds the 1 in requirement in both the hand calculation and the FEM.

Away from the drive, the normal stress along the handle matches the hand calculation of 39.4 ksi, which the safety factors are based on. The maximum normal stress and von Mises stress both occur at the sharp corner where the drive meets the handle, a stress concentration that beam theory does not capture. Because Ti-6Al-4V is ductile, the FEM strength check compares the maximum von Mises stress to the yield strength: 114 / 109.3 = 1.04. Per the course guidance, the peak FEM stress does not need to meet the safety factor, since it is a local concentration at a sharp corner. There would be future iteration to reduce this peak.


**6. Give weight in lb, cost in USD and summarize recyclability, machinability and corrosion resistance of your design.**

| Item | Value |
| --- | --- |
| Weight | **0.645 lb** (10.32 oz, from the Fusion model) |
| Material cost | **$7.48** (0.645 lb × $11.60/lb; Granta price range $10.8–12.4/lb gives $6.97–8.00) |
| Recyclability | **Recyclable** (Granta) |
| Machinability | **Poor compared to steel**: Granta lists a machining speed of only 38.2 sfm, so machining is slow and tooling wear is high, which raises manufacturing cost |
| Corrosion resistance | **Good**: passes Granta's fresh water durability rating, so no plating or coating is needed |

The design is about 38% lighter than the 1.04 lb baseline, but its raw material costs slightly more ($7.48 vs. $6.26). Titanium's main drawback is machinability: machining time, not raw material, would dominate the real part cost.


## 2.2 Reflection
**1. What other environmental, economic, safety or aesthetic factors would you consider in a design that you were going to manufacture and sell?**
 I would add a fillet at the drive-handle corner, since the FEM showed a stress concentration there. Economically, titanium's poor machinability means machining cost would far exceed the realistic costs, so a cheaper material with a hardened steel insert would be worth comparing. For aesthetics and usability, I would consider grip comfort, a readable scale and a durable finish. I would also add aethetics as a consideration and shoot for a material that does not rust/discolor in time.

**2. What additional information, knowledge and skills would you need to acquire to fully design, cost and manufacture such a torque wrench?**
To estimate cost, I would need real manufacturing quotes, setup times and batch sizes. I would also need to know the relevant product standards and liability requirements for selling a measuring tool. I would also need to gain expertise in stress-reduction mechanisms to address the high stress region present in my current design,


**3. Beyond Google searching and AI queries, and if your job depended on it, how would you go about acquiring the requisite knowledge and skills and where might you find needed information**
I would read the standards directly and try and connect with specialists on my choice material for more infomation on it. I would also build and test a prototype to check my analysis against real measurements.

**4. As you consider the above questions, why do you think that lifelong learning is essential for engineers? How do you envision yourself approaching continuous learning throughout your career?**

This project showed that a simple analysis can miss important details, like the stress concentration at the drive, and a real product has many more. Everything will keep changing over my career. I will keep learning by treating each project as a chance to gain something new and never miss an opportunity to learn from a professional. This is the only way for myself and society to achieve progress.




