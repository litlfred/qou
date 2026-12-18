# Preregistration: the photon's chiral vertex as a vector-channel term (C1 of PR 14200), 2026-12-13

Backup to C3 (PR 14212), requested by the synthesis thread after "attack all". SPECULATION tier:
nothing here is wired or enters a formal statement as more than a computed identity. Written and
pushed before any probe or Lean is run. No measured value enters.

## Setting (braided-monoidal)
`C = Rep U_q(su(2))`, generic `q`, `h = q − q⁻¹`, Hecke relation `σ² = hσ + 1` (eigenvalues `q`,
`−q⁻¹`). `V^{⊗3} = V_{3/2} ⊕ V_{1/2} ⊗ M` with `M ≅ R²` the multiplicity space, on which `H_3(q)`
acts by the `(2,1)` representation `ρ`. By PR 14212 (G1) this has the same shape as the spinor
object `V_l ⊗ (𝟙 ⊕ 𝟙)`: the spin rotations act on `V_{1/2}` only, so every `ρ(x)` is a spin scalar.
The photon `γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹` (def:photon) acts on `M` by `ρ(γ)`.
The vector (identity-coupled) part of a spin-scalar `X` on `M` is `½ tr X · 1` (PR 14212, G3);
it does not depend on which involution on `M` is read as `Γ`. The scalar part does.

## What is NOT tested
A "two-nucleon exchange" with a radial profile is not a construction the corpus defines: the braid
algebra carries no position variable. This test can only decide the CHANNEL structure of the chiral
vertex, not a radial shape. A positive here would still need a radial profile from elsewhere.

## Claims
* **V1 (vector part exists).** `½ tr ρ(σ₀σ₁⁻¹) = ½ χ_{(2,1)}(σ₀σ₁⁻¹) = −(1 + h²)/2`, nonzero for
  every `q` (exact, symbolic). Via `σ₁⁻¹ = σ₁ − h`: `χ(σ₀σ₁) = −1`, `χ(σ₀) = h`.
* **V2 (mirror parity).** Vector sign requires C-odd behaviour. Under the mirror `σ_i ↦ σ_i⁻¹`
  (fixed `q`) the chiral vertex goes to `σ₀⁻¹σ₁`; prediction: its trace part is the SAME,
  `−(1+h²)/2`, i.e. the vector part of the chiral vertex is mirror-EVEN. Under the bar involution
  (`q ↦ q⁻¹` and `σ ↦ σ⁻¹`) it is also even. So the trace part carries no C-odd signature.
* **V3 (photon trace).** `½ tr ρ(γ) = 1 + h(φ₀ + φ₁)/2 − φ₀₁(1 + h²)/2`.
* **V4 (Γ-reading dependence).** For the two natural readings of `Γ` on `M` (the sign of `σ₀`,
  `Γ₀ = (2ρ(σ₀) − h)/[2]`, and the sign of `σ₁`), the scalar part of `ρ(σ₀σ₁⁻¹)` differs, while the
  vector part is the same; record both scalar parts exactly.

## Outcomes
* Predicted: V1, V3 hold (a nonzero trace part exists), V2 holds (mirror-even), so the chiral
  vertex supplies an identity-coupled term but NOT with the C-odd vector signature. That would be a
  scope-(a) negative for C1 as a vector exchange, with the trace part recorded.
* If V2 fails (trace part mirror-odd): C1 is a positive candidate for the vector channel, subject
  to a radial profile.
