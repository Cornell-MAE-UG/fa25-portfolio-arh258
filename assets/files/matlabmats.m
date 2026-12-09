%% MAE 3270 Torque Wrench - Final Design (Ti-6Al-4V, annealed)
% Material properties from Granta EduPack Level 3, Ti-6Al-4V annealed.
% Strength, toughness and fatigue use the LOW end of Granta's range
% (conservative); modulus, density, Poisson's ratio and price use midpoints.

%% Inputs
name = 'Ti-6Al-4V, annealed';
M = 600;                % max torque (in-lbf)
L = 16;                 % length from drive to where load applied (in)
h = 0.375;              % width, in the bending plane (in)
b = 0.65;               % thickness (in)
E = 16.65E6;            % Young's modulus (psi), Granta 16.0-17.3 Msi
nu = 0.34;              % Poisson's ratio, Granta 0.31-0.37
su = 114.E3;            % yield strength (psi), Granta 114-132 ksi
KIC = 76.4E3;           % fracture toughness (psi sqrt(in)), Granta 76.4-97.4
sfatigue = 60.2e3;      % fatigue strength, 10^5 cycles, R = -1 (psi),
%   Granta fatigue model 60.2-78.3 ksi
rho = 0.160;            % lb/in^3, Granta 0.159-0.161
cost = 11.6;            % $/lb, Granta 10.8-12.4
recyclable = 'yes';
fresh_water_resistance = 'passes (Granta)';
machinability = 'poor (machining speed 38.2 sfm)';

%% Requirements
delta_req = 1.0;   % required deflection (in)
Xo_req = 2.0;      % strength safety factor
XK_req = 2.0;      % crack growth safety factor
XS_req = 1.5;      % fatigue safety factor
a = 0.04;          % assumed crack depth (in)
F = 1.12;          % geometry factor, surface crack

%% Calculations
P     = M/L;                 % load at handle (lbf)
I     = b*h^3/12;            % area moment of inertia (in^4)
delta = P*L^3/(3*E*I);       % load point deflection (in)
sigma = M*(h/2)/I;           % max normal stress at drive (psi)

Xo = su/sigma;               % strength
K  = F*sigma*sqrt(pi*a);     % stress intensity (psi sqrt(in))
XK = KIC/K;                  % crack growth
XS = sfatigue/sigma;         % fatigue (fully reversed, sigma_a = sigma_max)

weight   = rho*L*b*h;        % lb (bar from drive to load point)
mat_cost = weight*cost;      % USD

% Drive check: 3/8 in square drive in torsion
ad    = 0.375;
tau_d = M/(0.208*ad^3);      % max shear = max principal stress (psi)

%% Output
fails = {'  (fails this criterion)', ''};

fprintf('Material: %s\n\n', name);
fprintf('Stress and deflection analysis\n');
fprintf('load point deflection = %.3f in%s\n', delta, fails{(delta >= delta_req) + 1});
fprintf('max normal stress = %.2f ksi\n\n', sigma/1e3);

fprintf('Safety factor results\n');
fprintf('safety factor for strength = %.2f%s\n',     Xo, fails{(Xo >= Xo_req) + 1});
fprintf('safety factor for crack growth = %.2f%s\n', XK, fails{(XK >= XK_req) + 1});
fprintf('safety factor for fatigue = %.2f%s\n\n',    XS, fails{(XS >= XS_req) + 1});

fprintf('Environmental and economic factors\n');
fprintf('weight = %.3f lb\n', weight);
fprintf('material cost = %.2f\n', mat_cost);
fprintf('Recyclable, %s\n', recyclable);
fprintf('Resistance to fresh water corrosion, %s\n', fresh_water_resistance);
fprintf('machinability rating, %s\n\n', machinability);

fprintf('Drive check (3/8 in square, torsion)\n');
fprintf('drive max principal stress = %.1f ksi\n', tau_d/1e3);
fprintf('drive strength factor = %.2f%s\n', su/tau_d, fails{(su/tau_d >= Xo_req) + 1});
fprintf('drive fatigue factor = %.2f%s\n', sfatigue/tau_d, fails{(sfatigue/tau_d >= XS_req) + 1});

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
