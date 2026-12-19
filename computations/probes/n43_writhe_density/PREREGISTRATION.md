# Preregistration: a radial writhe density as the N43 vector carrier (F3 of PR 14181), 2026-12-13

Third attack after C3 (grading exists, Γ; corpus well scalar only) and C1 (chiral vertex: trace part
C-even), both on PR 14212. Requested by the synthesis thread ("attack all"). Written and pushed before
any probe or Lean is run. No measured value enters.

## Literature
* Ribbon categories (Turaev; Kassel ch. XIV): the twist `θ` is a natural automorphism of the
  identity functor, `θ_X ∘ f = f ∘ θ_Y`, acting on a simple `V_l` by the scalar `q^{2l(l+1)}`
  (convention `θ_V = q^{2c(V)}` up to normalisation).
* Gauge invariance of the Dirac equation (any text): a phase `ψ ↦ e^{iχ}ψ` shifts
  `A_μ ↦ A_μ + ∂_μχ`; physical content is in `F = dA`.

## Claims
* **W1 (naturality).** Any operator `f(θ)` on the spinor object `S_l = V_l ⊗ (𝟙 ⊕ 𝟙)` is
  `f(θ_{V_l}) · 1` on each spin block: identity-coupled (vector channel, PR 14212 G3), depending on
  `l`, not on position. It commutes with every equivariant `D` and with `Γ`. So by
  `reebLift_sq_of_comm` / `centralShift_sq` it gives no spin-orbit source.
  Checked exactly on `l = 1/2, 3/2` with the Dąbrowski–Sitarz `D`, and in Lean in the abstract form
  "an element commuting with `D` and `Γ` adds no cross term".
* **W2 (a writhe phase is pure gauge).** For any phase `χ(t, x)` the induced potentials
  `V⁰ = ∂_t χ`, `A = −∇χ` have zero field strength `E = −∇V⁰ − ∂_t A = 0` (exact, symbolic, for
  general `χ` and for `χ = t·w(r)`). So a radial "writhe rate" `w(r)` enters only together with a
  compensating `A = −t∇w`, and the pair is a gauge transformation, not a well.
* **W3 (consequence).** A vector well with `∇V⁰ ≠ 0` that is not gauge needs `E ≠ 0`, i.e. a time
  component that is not `∂_t` of any phase. Neither the twist (W1) nor a writhe phase (W2) supplies
  one. Scope (b) exclusion of "framing/writhe as the vector carrier", invariants: naturality and
  exactness.
* **W4 (side record, not a test of N43).** `θ` restricted to block `l` is `q^{2l(l+1)}·1`: a vector
  channel `l(l+1)` term (an `l²`-type, not `l·s`, term). Record its form only.

## Outcomes
* Predicted: W1–W3 hold; F3 is excluded; N43 stays counted with no corpus candidate for the vector half.
* If W2 fails for some admissible `χ` (nonzero `E`): a writhe phase can carry a vector well; positive.
