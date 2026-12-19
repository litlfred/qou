import QOU.MassTheory.MTower.CumulantH3

/-!
# TL-monomial log-additivity in `H₃(q)` at convention D (review-salvage P2)

Probe-side Lean for `docs/audits/2026-12-03-review-salvage.md` §P2. Not a content block.

The face-gluing proposal (vetted 2026-12-03, `topological-principles-vet`) glues faces by the
Temperley–Lieb projector `P₋ = (q − σ)/[2]`, `[2] = q + q⁻¹`. This file proves, for the
canonical Ocneanu weights of `markovTrace3`:

* `trace_pm_general`: `τ(P₋) = (q − z)/[2]` for every Markov parameter `z`;
* `trace_pm0_convD`, `trace_pm1_convD`: at convention D, `z = q³/(q²+1)`, `τ(P₋) = [2]⁻²`;
* `pm_idem`: `P₋² = P₋` (Hecke quadratic relation, `q·q⁻¹ = 1`);
* `trace_pm0_pm1_convD`: `τ(P₋⁰P₋¹) = τ(P₋⁰)·τ(P₋¹) = [2]⁻⁴`;
* `trace_pm0_pm1_pm0`: `τ(P₋⁰P₋¹P₋⁰) = τ(P₋⁰P₋¹)` for **every** `z` (cyclicity + idempotence).

So on these monomials `−log τ` is additive: no connected two- or three-slot term. This is the
`n = 3` instance of the cap in the vetting verdict (per-face-constant ⇒ `B(A)/B(2) ≤ C(A,2)`);
it is **not** the general-`n` scope-(b) exclusion, which needs the Jones normal form.

Base ring `ℝ`: `markovTrace3` is built on the archimedean seminormal `(2,1)` matrix (§7c).
References: Jones (1983, 1987) `[jones1987]`, Wenzl (1988) `[wenzl1988]`.
-/

namespace QOU.MassTheory.ReviewSalvage

open QOU.SchurWeyl QOU.SchurWeyl.MTowerF2 Hecke

variable (q : ℝ)

/-- `[2] = q + q⁻¹`. -/
noncomputable def qtwo : ℝ := q + q⁻¹

/-- Convention-D Markov parameter `z_D = q³/(q²+1)`. -/
noncomputable def zD : ℝ := q ^ 3 / (q ^ 2 + 1)

/-- The TL projector `P₋ = (q − σ_i)/[2]`, written as `a·1 + b·σ_i`. -/
noncomputable def pm (i : Fin 2) : Hecke ℝ q q⁻¹ 2 :=
  (q * (qtwo q)⁻¹) • (1 : Hecke ℝ q q⁻¹ 2) + (-(qtwo q)⁻¹) • Hecke.σ ℝ q q⁻¹ 2 i

/-- Shorthand for the canonical Ocneanu trace at parameter `z`. -/
noncomputable abbrev T (hq : q ≠ 0) (z : ℝ) : Hecke ℝ q q⁻¹ 2 → ℝ :=
  markovTrace3 q hq (markovWeight0 q z) (markovWeight1 q z) (markovWeight2 q z)

theorem qtwo_ne (hq : q ≠ 0) : qtwo q ≠ 0 := by
  unfold qtwo
  have : q + q⁻¹ = (q ^ 2 + 1) / q := by
    rw [eq_div_iff hq]; linear_combination inv_mul_cancel₀ hq
  rw [this]; exact div_ne_zero (by positivity) hq

/-- `τ(P₋⁰) = (q − z)/[2]` for every Markov parameter `z`. -/
theorem trace_pm_general (hq : q ≠ 0) (z : ℝ) :
    T q hq z (pm q 0) = (q - z) / qtwo q := by
  simp only [T, pm, markovTrace3_add, markovTrace3_smul]
  rw [markovWeights_one, markovWeights_σ0]
  simp only [div_eq_mul_inv]
  ring

/-- **Jones point.** At convention D, `τ(P₋⁰) = [2]⁻²`. -/
theorem trace_pm0_convD (hq : q ≠ 0) :
    T q hq (zD q) (pm q 0) = ((qtwo q) ^ 2)⁻¹ := by
  rw [trace_pm_general]
  unfold zD qtwo
  have h2 : q ^ 2 + 1 ≠ 0 := by positivity
  have e := mul_inv_cancel₀ hq
  have e2 := mul_inv_cancel₀ h2
  have es := mul_inv_cancel₀ (qtwo_ne q hq)
  unfold qtwo at es
  simp only [div_eq_mul_inv, ← inv_pow]
  linear_combination ((q + q⁻¹)⁻¹ ^ 2 - q * (q + q⁻¹)⁻¹) * e2
    - (q ^ 2 + 1)⁻¹ * q * (q + q⁻¹)⁻¹ * es + (q ^ 2 + 1)⁻¹ * (q + q⁻¹)⁻¹ ^ 2 * e

/-- The same for `P₋¹`. -/
theorem trace_pm1_convD (hq : q ≠ 0) :
    T q hq (zD q) (pm q 1) = ((qtwo q) ^ 2)⁻¹ := by
  simp only [T, pm, markovTrace3_add, markovTrace3_smul]
  rw [markovWeights_markov_σ1, markovWeights_one]
  unfold zD qtwo
  have h2 : q ^ 2 + 1 ≠ 0 := by positivity
  have e := mul_inv_cancel₀ hq
  have e2 := mul_inv_cancel₀ h2
  have es := mul_inv_cancel₀ (qtwo_ne q hq)
  unfold qtwo at es
  simp only [div_eq_mul_inv, ← inv_pow]
  linear_combination ((q + q⁻¹)⁻¹ ^ 2 - q * (q + q⁻¹)⁻¹) * e2
    - (q ^ 2 + 1)⁻¹ * q * (q + q⁻¹)⁻¹ * es + (q ^ 2 + 1)⁻¹ * (q + q⁻¹)⁻¹ ^ 2 * e

/-- **Idempotence** `P₋² = P₋` from the Hecke quadratic relation `σ² = (q − q⁻¹)σ + 1`. -/
theorem pm_idem (hq : q ≠ 0) (i : Fin 2) : pm q i * pm q i = pm q i := by
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have hs := σ_quadratic_qou ℝ q q⁻¹ 2 hqi i
  have ht := qtwo_ne q hq
  set s := Hecke.σ ℝ q q⁻¹ 2 i
  unfold pm
  set c := (qtwo q)⁻¹ with hc
  have e : ((q * c) • (1 : Hecke ℝ q q⁻¹ 2) + (-c) • s) * ((q * c) • 1 + (-c) • s)
      = ((q * c) * (q * c)) • (1 : Hecke ℝ q q⁻¹ 2) + (2 * (q * c) * (-c)) • s
        + ((-c) * (-c)) • (s * s) := by
    simp only [add_mul, mul_add, smul_mul_smul_comm, one_mul, mul_one]
    module
  rw [e, hs]
  have hcq : c * qtwo q = 1 := inv_mul_cancel₀ ht
  match_scalars
  · unfold qtwo at hcq
    linear_combination (q * c) * hcq - c ^ 2 * hqi
  · unfold qtwo at hcq
    linear_combination (-c) * hcq

/-- **Two-slot factorisation at convention D**: `τ(P₋⁰P₋¹) = τ(P₋⁰)·τ(P₋¹) = [2]⁻⁴`. -/
theorem trace_pm0_pm1_convD (hq : q ≠ 0) :
    T q hq (zD q) (pm q 0 * pm q 1)
      = T q hq (zD q) (pm q 0) * T q hq (zD q) (pm q 1) := by
  have hf := markovWeights_two_slot_factor q hq (zD q) (q * (qtwo q)⁻¹) (-(qtwo q)⁻¹)
    (q * (qtwo q)⁻¹) (-(qtwo q)⁻¹)
  simp only [T, pm] at hf ⊢
  rw [hf, markovWeights_slot1]

/-- **Three-slot**: `τ(P₋⁰P₋¹P₋⁰) = τ(P₋⁰P₋¹)` for every Markov parameter `z`
(cyclicity of the trace and `P₋² = P₋`). No connected three-slot term arises. -/
theorem trace_pm0_pm1_pm0 (hq : q ≠ 0) (z : ℝ) :
    T q hq z (pm q 0 * pm q 1 * pm q 0) = T q hq z (pm q 0 * pm q 1) := by
  simp only [T]
  rw [markovTrace3_mul_comm, ← mul_assoc, pm_idem q hq 0]

/-- **Log-additivity on the monomials, convention D.** With `τ(P₋) = [2]⁻²`, all three
monomials have `τ = [2]⁻⁴` or `[2]⁻²` exactly as the factorised count predicts. -/
theorem trace_monomials_convD (hq : q ≠ 0) :
    T q hq (zD q) (pm q 0 * pm q 1) = ((qtwo q) ^ 4)⁻¹ ∧
    T q hq (zD q) (pm q 0 * pm q 1 * pm q 0) = ((qtwo q) ^ 4)⁻¹ := by
  have h2 : T q hq (zD q) (pm q 0 * pm q 1) = ((qtwo q) ^ 4)⁻¹ := by
    rw [trace_pm0_pm1_convD, trace_pm0_convD, trace_pm1_convD]
    rw [← mul_inv, ← pow_add]
  exact ⟨h2, by rw [trace_pm0_pm1_pm0, h2]⟩

end QOU.MassTheory.ReviewSalvage
