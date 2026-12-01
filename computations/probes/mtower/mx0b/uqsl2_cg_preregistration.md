# U_q(sl₂) Clebsch–Gordan as a concrete matrix model: pre-registration

Owner ("Mark now, build later"), relayed by the M_tower lead on 2026-12-01 at 14:51Z. The task is
an infrastructure build in Lean at generic `q`: `V_k` as `𝕜^{k+1}` with explicit `E, F, K`; `Δ` on
`V_j ⊗ V_k`; `V₁⊗V₁ ≅ V₂ ⊕ V₀` with the q-symmetriser; then `V_j⊗V₁ ≅ V_{j+1} ⊕ V_{j−1}` for
`j ≥ 1`, via explicit highest-weight vectors. Written before any proof.

## One shared module (coordination with F20)

Everything builds on the corpus structure `QOU.Mass.QuantumSl2.Rep q ι` and its coproduct
`Rep.tensor` (`Δ E = E⊗K + 1⊗E`, `Δ F = F⊗1 + K⁻¹⊗F`), both in
`BraidKnotOctonion/QuantumSl2Fundamental.lean` (coassociativity already proved). F20's R-TL front
(steps 2 and 4) uses the same `E, F, K` on `(𝕜²)^{⊗n}`: `Rep.powRep` there is iterated
`Rep.tensor` of the fundamental. The new file adds irreducibles and decompositions; it adds no
second copy of `U_q`.

## Conventions

- Field `𝕜`, with `q ≠ 0` and `q − q⁻¹ ≠ 0`.
- `[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`.
- On `V_k` with basis `v_0, …, v_k`:
  - `K v_i = q^{k−2i} v_i`;
  - `E v_i = [k−i+1] v_{i−1}`;
  - `F v_i = [i+1] v_{i+1}`.
- At `k = 1` this is the corpus `fund'` (`K = diag(q, q⁻¹)`, `E e₁ = e₀`).

## Stages and hypotheses

- **S1.** `irrep k : Rep q (Fin (k+1))` satisfies all relations for every `k`. The key identity is
  `[k−i][i+1] − [i][k−i+1] = [k−2i]`. Pass = Lean, general `k`.
- **S2.** `V₁ ⊗ V₁ ≅ V₂ ⊕ V₀`. The map sends
  - `v₀ ↦ v₀⊗v₀`;
  - `v₁ ↦ v₁⊗v₀ + q⁻¹ v₀⊗v₁` (the q-symmetriser);
  - `v₂ ↦ v₁⊗v₁`;
  - `u ↦ q v₀⊗v₁ − v₁⊗v₀` (the q-antisymmetriser).

  It intertwines all four generators and has an explicit inverse (needs `q + q⁻¹ ≠ 0`).
  Pass = Lean.
- **S3.** For every `j ≥ 1`: `w = v₀⊗u₀` and `x = v₁⊗u₀ − q[j] v₀⊗u₁` satisfy `Δ(E)w = Δ(E)x = 0`,
  `Δ(K)w = q^{j+1}w` and `Δ(K)x = q^{j−1}x`. Pass = Lean, general `j`.
- **S4 (stretch).** The explicit intertwiner `V_{j+1} ⊕ V_{j−1} → V_j ⊗ V_1`, derived in advance
  from the `F`-strings:
  - `v_m ↦ v_m⊗u₀ + q^{m−1−j} v_{m−1}⊗u₁`;
  - `v'_m ↦ [m+1] v_{m+1}⊗u₀ − q^{m+1}[j−m] v_m⊗u₁`.

  It intertwines `E, F, K^{±1}`, and the dimensions match: `(j+2) + j = 2(j+1)`. Its invertibility
  comes from 2×2 weight blocks with nonzero determinant. Pass = Lean, general `j`. If general `j`
  does not close, `j ≤ 3` is done by explicit matrices and the general case is reported as open.
