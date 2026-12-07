# Preregistration: "12 = 3 tetrahedra x 4" (written before the probe ran)

Issue 12454. Scope (a). Orientation only; nothing selected, nothing wired.

Target: at the muon pin (CODATA 2022 m_mu/m_e) the constant that makes m_p exact is 12 - s, s = 4.478e-4 (relative 3.73e-5). Measured, not assumed, by the probe.

## Part 1, corpus structure
Question: does a corpus-proved structure give a count of 12 as (3 tetrahedra) x (4)? Sources searched: docs/audits (q-tetra-fcc-deficit, tetra-fold, tetrahedra-folding-level-cut, binding-error-anatomy), Lean FccUpTetrahedraCounting, library INDEX. Prediction P1: 4_1 supplies 2 tetrahedra (Lean-proved volume squeeze), the Borromean complement supplies no integer count of regular ideal tetrahedra (volume ratio non-integer), and the only corpus-proved 12 is the FCC site (12 edges = 4 up-tetrahedra x 3 edges), which is a different product. So "3 tetrahedra" is not produced.

## Part 2, q-dependent tetrahedron pieces
Pieces X(q) (all vanish or are O(h^2) as q -> 1), fixed before running:
 V_T = volume of the regular hyperbolic tetrahedron of edge 2 ln q (Schlafli integral, validated against the ideal value 1.01494 at large edge),
 delta = FCC edge deficit (proved closed form), theta_T(q) - arccos(1/3), h^2, hbar_q^2.
Multipliers m in {1, 3, 4, 6, 12} (the integer readings). Trial count 5 x 5 = 25 candidates, each as shift = m X, and also shift = m X with X squared-free. Hit rule fixed in advance: |ln(m X / s)| < 0.01. Null: log-uniform over 6 decades, so expected hits 25 x 0.02/13.8 = 0.04. A hit would be reported as one of 25 trials, not as evidence.
Prediction P2: no hits; q-dependent pieces start at O(h^2) = 0.04 relative, needing cancellation of two decades to reach 3.7e-5.

## Part 3, integer count
Prediction P3: any integer count n m_e is q-independent, so it moves m_p identically at every pin and cannot produce a pin-dependent shortfall; the shortfall is s = 12 - c_need which is q-dependent by construction.
