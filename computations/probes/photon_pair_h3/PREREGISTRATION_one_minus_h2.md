# Preregistration: is (1 - h^2) of the photon-vertex sum the alpha_EM loop factor (1 - h^2 alpha) at alpha = 1? (2026-12-12, before running)

D = (v - v^-1)^2 with v = s0 s1^-1 (true whole-word inverse), so the odd join is J(v,v) = -D. Irreps of H3 as in four_signs_probe.py. The alpha_EM loop step is the single-generator step -h^2 per loop (`EmFormBLoopMeasure.formB_coeff_succ`).

Predictions (a coincidence of shape is expected; a relation is not):
- R1: on the 2-dim irrep D = -[3]_q (1 - h^2) is an identity in q (already computed in Addendum 3), scalar.
- R2: on both 1-dim irreps D = 0, so the factor (1 - h^2) is irrep-specific: no irrep-uniform loop factor.
- R3: the iterate D^m (m loops of the photon vertex) is a geometric series in c = -[3](1 - h^2); its step c is NOT -h^2 at any q in (1, 1.5]; and c/(-h^2) is not a function of h^2 alone (it carries [3]_q = h^2 + 3).
- R4: scaling the vertex weights by a coupling g (v -> g v) does not turn (1 - h^2) into (1 - alpha h^2): the "1" and the "h^2" scale together.
Outcome rule: if R1-R4 hold it is recorded as a shape coincidence in PR 13861, no Lean class, no Conditional row.
