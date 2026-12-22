# Findings: proton radius from the quantum pressure (scope a negative)

Probe `computations/probes/length_proton_radius_pressure_probe.py`; output `2026-12-19-proton-radius-pressure-output.json`; preregistration `2026-12-19-proton-radius-pressure-prereg.md`.

Result: 0 of 160 formulas r = u c P^a fall within 1% of 0.8409 fm. Chance expectation was 0.236 hits per target, so 0 is unremarkable.
Closest: hbar c/M_p x (1/2) P^(-1/2) = 1.007 fm (+20%); lambda-bar_pi x 2 P^(1/4) = 0.914 fm (+8.6%).
Current derived values stay where they were: isospin gap 4.83 fm, Casimir gap 2.3 to 2.8 fm.

How to calculate a radius from the pressure: the pressure P is a pure number, so r_p = (a length unit) x (a pure number built from P). The unit is one of the
three calibration lengths (or hbar c/M_p). What is missing is the derived pure number, the same missing structural input as the volume map, the area unit and the repulsive scale.
Dimensional fact for scale: r_p/(hbar c/M_p) = 3.998 and r_p/lambda-bar_pi = 0.5948; neither is derived here.
Scope (a). Nothing wired; no Lean (a formula chosen to match would be a fit).
