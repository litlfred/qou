# Preregistration: the K F K⁻¹ route with the per-state and doubled-space steps (pass 12)

Written 2026-12-07, before any computation for this pass. The owner chose to switch q⁻² to the
K F K⁻¹ route found by the "Map the open problems" thread (its Lean statement is owned there).

## Setting

- Convention D: K = diag(q, q⁻¹). U_q(sl₂): K E K⁻¹ = q² E and K F K⁻¹ = q⁻² F.
- Under the owner's 2026-12-05 label ruling, β⁻ (d → u, n → p) is the lowering F. β⁺ is E.
- Pass 8: the cell is the per-state expectation on the doubled space W ⊗ (V^{⊗3})*.
- Pass 9A: the hit needs the conjugate leg to be the identity, the classical return.

## Tests

K1. Adjoint weights on the doubled space, under Ad(K ⊗ K*):
    F ⊗ 1 → q⁻²;  1 ⊗ F* → q²;  F ⊗ F* → 1;  1 ⊗ 1 → 1.
    Predict: the q⁻² survives only if the transition acts on ONE leg. If both legs carry the
    transition, as in a literal |amplitude|², the weights cancel and q⁻² is lost.
K2. Consequence. The two open bits, the q⁻² handedness (pass 9B) and the classical
    conjugate leg (pass 9A), become one condition: the transition acts on one leg of the
    doubled space. Predict that the one-leg cell reproduces q⁻²·[2]⁶/24 exactly.
K3. Mirror: β⁺ (E on one leg) gives q², the bar image.

## Out of scope

The K F K⁻¹ = q⁻² F Lean statement itself belongs to the sibling thread and is cited, not
restated.
