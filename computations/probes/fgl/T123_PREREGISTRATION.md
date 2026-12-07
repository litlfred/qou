# Preregistration T1-T3: vertex factors as characters of the torus (written before the run)

Scope (a). Companion to PR 12419 (`neutron_vertex_factor`). Exact sympy, no float, **no target value**: unlike the neutron probe, nothing here is compared with F_req, so nothing can be selected against it. Parent: `docs/audits/2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md` section 4.

Framework (from the neutron preregistration, Lean `OneSidedWeakVertex`): per weak vertex W_L/avg = 1-o, W_R/avg = 1+o, o = h/[2], (1+o)/(1-o) = q^2.

## T1 character test
Prediction: every framework factor (1+o)^a, (1-o)^a is a monomial c * q^m * [2]^n (a character of the torus times a power of the common bar-even weight), because 1+o = 2q/[2] and 1-o = 2/(q[2]).
Decoys (must FAIL): 1/(1+2o) (the lead from the earlier probe), 1+o^2, 1+h, (1+o)/(2+o).
Pass: all 9 framework candidates (k=1,2; four signs; plus (1+o)^-2 etc.) are monomials with integer (m, n) in [-8, 8]; every decoy is not. Fail: a framework factor is not a monomial, or a decoy is.

## T2 bar parity
Prediction: no single-handed framework factor is bar-even (f(1/q) != f(q)); the left-right product (1+o)^a (1-o)^a is bar-even. Decoys (must be bar-even, so the test can say yes): (1-o^2)^k, 1+o^2. Pass: as stated for all. Fail: any single-handed factor bar-even, or the LR product not.

## T3 one-vertex-per-turn product versus rapidity composition
Two readings of k same-handed vertices: (P) independent characters, weight (1+o)^k; (R) composed rapidity, weight 1 + o(q^k) (hyperbolic law). Prediction: (P) and (R) agree at k=1 and differ for k>=2 as exact rational functions; difference at k=2 is
(1+o)^2 - (1+o(q^2)) = -2 o^2 (1-o)/(1+o^2)... computed exactly, not assumed. Decoy for the detector: k=1 must give zero difference and the o -> 0 limit must give zero. Values at the aether point are REPORTED, not scored against anything.
Consequence if P != R: the neutron rule must name which reading it uses; the notation row for o must carry the addition law so the two are not conflated.
