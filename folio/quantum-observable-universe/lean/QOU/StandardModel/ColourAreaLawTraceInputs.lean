import QOU.StandardModel.ColourHaarLinkGluing

set_option autoImplicit false

/-!
# Everything the leading-order area law uses comes from the paper's trace (S6, epic `qou-f2xg`)

By `ColourPlaquetteWeightBridge.same_leading_terms`, the leading order of the coloured-surface sum
comes only from the flat disc with every plaquette in the fundamental `V` or the antifundamental
`V*`. On a flat disc every link is shared by at most two plaquettes, or by one plaquette and the
Wilson loop (in `V`). So the link integral is evaluated only on the pairs `{V, V*}`, `{V, V}` and
`{V*, V*}`, of total degree 3, 2 and 4. It needs the quantum dimensions of `V` and `V*`, and the
coupling of `V` with `V*`.

This file derives those inputs from the library's `sl₃` Jimbo–Markov trace, in the balanced
normalisation of `ColourHaarLinkGluing`:

* `balanced_fund`: the one-strand block has balanced weight `[3] = q² + 1 + qi²`;
* `alt2_sq`, `jTrace_alt2`: the two-strand antisymmetriser is a quasi-idempotent, and its trace is
  `D (1 + q²)`;
* `balanced_antifund`: the `(1,1)` block (the channel `V*`) has balanced weight `[3]` too;
* `raw_dual_ratio`: in the raw normalisation the two differ by `q²`, so the duality `d_{V*} = d_V`
  that Schur orthogonality needs holds only after rescaling. This is a second, independent reason for
  the balanced normalisation;
* the coupling `{V, V*}` is the degree-three Haar projection `ColourHaarDegreeThree.haarProj`.
  `{V, V}` (degree 2) and `{V*, V*}` (degree 4) do not couple, because their degree is not divisible
  by 3 (triality); this needs no Haar data.

So the leading-order area law, and its tension of 8 (twist) or 2 (dimension degree) per plaquette,
uses only link data in degree at most 3. **All of those data are now derived from the paper's
trace**, apart from the named premise that the plaquette is the inverse full twist. Sub-leading orders
reach degree 6 (`docs/audits/2026-12-25-confinement-haar-degree-three.md`, § 6).
-/

namespace QOU.StandardModel.ColourAreaLawTraceInputs

open QOU.SchurWeyl HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower QOU.MassTheory.BridgeASl3Tower
  HeckeTemperleyLieb.Sl3JimboTower

variable {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1)

include hqi in
/-- **The fundamental:** the one-strand trace is `D = 1 + q² + q⁴`, with balanced weight `[3]`. -/
theorem balanced_fund : qi ^ 2 * jTrace R hqi 0 3 1 = q ^ 2 + 1 + qi ^ 2 := by
  rw [jTrace_one, qDimPoly_three, pow_one]
  linear_combination (q * qi + 1) * (1 + q ^ 2) * hqi

variable (R q qi) in
/-- The generator `σ` of `H₂`. -/
noncomputable abbrev g : Hecke R q qi 1 := Hecke.σ R q qi 1 0

variable (R q qi) in
/-- The two-strand antisymmetriser `1 − qi σ`. -/
noncomputable def alt2 : Hecke R q qi 1 := 1 - qi • g R q qi

include hqi in
theorem alt2_mul_σ : alt2 R q qi * g R q qi = (-qi) • alt2 R q qi := by
  have hq := Hecke.σ_quadratic_qou R q qi 1 hqi 0
  simp only [alt2, sub_mul, one_mul, smul_mul_assoc, g, hq, smul_add, smul_smul]
  rw [mul_sub, mul_comm qi q, hqi]
  module

include hqi in
/-- `alt2` is a quasi-idempotent: `alt2 · alt2 = (1 + qi²) · alt2`. -/
theorem alt2_sq : alt2 R q qi * alt2 R q qi = (1 + qi ^ 2) • alt2 R q qi := by
  conv_lhs => rw [show alt2 R q qi * alt2 R q qi = alt2 R q qi * (1 - qi • g R q qi) from rfl]
  rw [mul_sub, mul_one, mul_smul_comm, alt2_mul_σ hqi, smul_smul]
  module

include hqi in
/-- The trace of the two-strand antisymmetriser: `τ(alt2) = D (1 + q²)`. -/
theorem jTrace_alt2 :
    jTrace R hqi 1 3 (alt2 R q qi) = (1 + q ^ 2 + q ^ 4) * (1 + q ^ 2) := by
  have hD : qDimPoly q 3 = 1 + q ^ 2 + q ^ 4 := qDimPoly_three q
  have t1σ : jTrace R hqi 1 3 (Hecke.σ R q qi 1 0) = q ^ 5 * (1 + q ^ 2 + q ^ 4) := by
    have h := jTrace_markov_pos (d := 3) hqi (by norm_num) (1 : Hecke R q qi 0)
    rw [map_one, one_mul, jTrace_one, pow_one, hD] at h
    exact h
  rw [alt2, jTrace_sub, jTrace_smul, jTrace_one, hD, g, t1σ]
  linear_combination (-(q ^ 4) * (1 + q ^ 2 + q ^ 4)) * hqi

variable (hQ2 : IsUnit (1 + qi ^ 2))

include hqi in
/-- **The antifundamental:** the `(1,1)` block `(1 + qi²)⁻¹ alt2` has balanced weight `[3]`, equal to
the fundamental's. -/
theorem balanced_antifund :
    qi ^ 4 * jTrace R hqi 1 3 ((hQ2.unit⁻¹ : Rˣ) • alt2 R q qi) = q ^ 2 + 1 + qi ^ 2 := by
  have hinv : ((hQ2.unit⁻¹ : Rˣ) : R) * (1 + qi ^ 2) = 1 := hQ2.val_inv_mul
  rw [Units.smul_def, jTrace_smul, jTrace_alt2 hqi]
  linear_combination qi ^ 4 * q ^ 2 * (1 + q ^ 2 + q ^ 4) * hinv -
    qi ^ 4 * ((hQ2.unit⁻¹ : Rˣ) : R) * (1 + q ^ 2 + q ^ 4) * (q * qi + 1) * hqi +
    (qi ^ 2 * (q * qi + 1) + ((q * qi) ^ 3 + (q * qi) ^ 2 + q * qi + 1) * (1 + q ^ 2)) * hqi

include hqi in
/-- **Raw normalisation breaks duality:** the raw weight of `V*` is `q²` times that of `V`. -/
theorem raw_dual_ratio :
    jTrace R hqi 1 3 ((hQ2.unit⁻¹ : Rˣ) • alt2 R q qi) = q ^ 2 * jTrace R hqi 0 3 1 := by
  have hinv : ((hQ2.unit⁻¹ : Rˣ) : R) * (1 + qi ^ 2) = 1 := hQ2.val_inv_mul
  rw [Units.smul_def, jTrace_smul, jTrace_alt2 hqi, jTrace_one, qDimPoly_three, pow_one]
  linear_combination q ^ 2 * (1 + q ^ 2 + q ^ 4) * hinv -
    ((hQ2.unit⁻¹ : Rˣ) : R) * (1 + q ^ 2 + q ^ 4) * (q * qi + 1) * hqi

end QOU.StandardModel.ColourAreaLawTraceInputs
