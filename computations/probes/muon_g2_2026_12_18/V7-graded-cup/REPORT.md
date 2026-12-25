# V7 report: no graded cup sign; every positive readout gives a non-positive one-cup term

2026-12-25. Preregistration: `PREREGISTRATION.md`, written before any computation. Lean:
`QOU/StandardModel/GradedCupSignNoGo.lean` (checks with `lean -DautoImplicit=false`, no sorry). Probe:
`positivity_probe.py` (exact sympy). Convention fixed by the owner: δ = q + q⁻¹.

| test | prediction | outcome |
|---|---|---|
| G1: can a cup be odd under a ℤ/2-grading? | no | **no** (`cup_not_odd`): γ(e) = −e and e² = δe give 2δe = 0 |
| G2: is every positive state ≥ 0 on cups, so the one-cup term ≤ 0? | yes | **yes** (`firstV_state_nonpos`). Spin-½ module: G·eᵢ is symmetric with eigenvalues {δ² − 1, 0}, so ≥ 0. G·first(V) is negative definite. Sampled vector states give a maximum of −2 |
| G3: does framing change the sign? | no | **no**: the spin-½ twist is q^{3/2} > 0 under δ > 0 |

**Verdict (preregistered rule): no-go.** The framework does not force a graded sign on a cup. It
also forbids one: no nonzero cup is odd. Every positive state gives a one-cup term ≤ 0, and that
includes open readouts (vector states, which are not class functions), closed traces and framed
readouts. A positive one-loop sign on the cup line would need a functional that is not a state.
Nothing here was chosen by its sign.

Left open, as before: a photon that does not act in B₃, or a braid-breaking deformation with a stated
principle. By `CupLineWordArtefacts`, the latter makes its coefficients depend on the word.
