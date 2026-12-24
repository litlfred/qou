# Preregistration: a function ring that respects the arctan (Cayley) coordinate, built from O(SU_q(2))

Owner, 2026-12-07 02:09Z, verbatim: *"See if we can define quantum function ring that respects
arctan change of coordinates with \calO_SU_q2 or so..... Then a lot.of structure caries over...
Including duality etc ..."*, *"Does that work?"*. Committed before any Lean or computation.

## Construction

`A = O(SU_q(2))`, generators `a, b, c, d`; relations (Klimyk–Schmüdgen §4.1):
`ab = q ba, ac = q ca, bd = q db, cd = q dc, bc = cb, ad − q bc = 1, da − q⁻¹ bc = 1`;
`Δ u_ij = Σ_k u_ik ⊗ u_kj`. Diagonal torus `π : A → k[z, z⁻¹]`, `a ↦ z`, `d ↦ z⁻¹`, `b, c ↦ 0`
(the `U(1)` whose invariants are the Podleś sphere). Tower: the `(b, c)`-adic filtration
`I = ⟨b, c⟩`, stage `k` = `A / I^{k+1}`; stage 0 is the torus.

Cayley coordinate: `X = a + d`, `Y = a − d` (so `x = X/2`, `iy = Y/2`), `t = y/(1 + x)`;
on the torus `z = (1 + i t)/(1 − i t)`.

## Predictions

| # | Statement | Prediction |
|---|---|---|
| R1 | Stage 0: for commuting `z₁, z₂` (or `x_i² + y_i² = 1`), the product carries `t` by the arctan law `(t₁ + t₂)/(1 − t₁t₂)`, and the antipode `z ↦ z⁻¹` is `t ↦ −t` (the q-involution on the coordinate) | exact |
| R2 | In `A`: `X² − Y² = 4 + 2(q + q⁻¹) bc` (circle relation deformed by `[2] bc`) | exact |
| R3 | In `A`: `XY − YX = −2(q − q⁻¹) bc` (commutator `−2h bc`) | exact |
| R4 | `Δ X = (X⊗X + Y⊗Y)/2 + (b⊗c + c⊗b)`, `Δ Y = (X⊗Y + Y⊗X)/2 + (b⊗c − c⊗b)`: the arctan law holds modulo `I ⊗ I`, with explicit corrections | exact (matrix product) |
| R5 | The Cayley map respects the coproduct **exactly** on all of `A` | no: only on the torus; the corrections are R2–R4, first at stage 2 (`bc ∈ I²`) |
| R6 | The deformations at stage 2 are `cosh`/`sinh` of the rapidity: `[2]/2 = cosh λ`, `h/2 = sinh λ` | yes |
No measured value enters.
