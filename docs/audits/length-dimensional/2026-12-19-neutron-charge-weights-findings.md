# Findings: neutron mean-square radius from quark-letter charges on the cusps (scope a negative)

Probe `computations/probes/length_neutron_charge_weights_probe.py`; output `2026-12-19-neutron-charge-weights-output.json`; preregistration `2026-12-19-neutron-charge-weights-prereg.md`.
Case A (the rule as fixed): the three Borromean cusps are equivalent (SnapPy: same shape 2i and same cusp volume), so a_u = a_d and r_n^2 = sum_i Q_i a = 0 exactly. Target ratio -0.1633; the rule gives 0, wrong sign and size.
Case B (letter-dependent weight x = a_d/a_u): matching the target needs x = 1.0755 (algebra only). Family of 8 corpus-built values: closest q^(2/3) = 1.0720 gives -0.1553 (4.9% off); none within 3%. Null mean hits per family 0.036.
So neither the symmetric cusps nor a power of q for the d/u weight reproduces the neutron sign and size. The sign of r_n^2 is a charge-distribution effect (u and d at different positions), and the corpus has no letter-dependent cusp weight.
Scope (a). Nothing wired; no Lean.
