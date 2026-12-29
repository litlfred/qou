import QOU.MassTheory.MTower.CumulantH3
import QOU.Core.RingInverse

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

The base is any commutative ring with `q·qi = 1` in which `q² + 1` and `q⁴ + q² + 1` are units;
`[2] = q⁻¹(q² + 1)` is then a unit, with inverse `q(q² + 1)⁻¹`.
References: Jones (1983, 1987) `[jones1987]`, Wenzl (1988) `[wenzl1988]`.
-/

namespace QOU.MassTheory.ReviewSalvage

open QOU.SchurWeyl QOU.SchurWeyl.MTowerF2 Hecke

variable {R : Type*} [CommRing R] (q qi : R)

/-- `[2] = q + q⁻¹`. -/
def qtwo : R := q + qi

/-- Convention-D Markov parameter `z_D = q³/(q²+1)`. -/
noncomputable def zD : R := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- The TL projector `P₋ = (q − σ_i)/[2]`, written as `a·1 + b·σ_i`. -/
noncomputable def pm (i : Fin 2) : Hecke R q qi 2 :=
  (q * Ring.inverse (qtwo q qi)) • (1 : Hecke R q qi 2)
    + (-Ring.inverse (qtwo q qi)) • Hecke.σ R q qi 2 i

/-- Shorthand for the canonical Ocneanu trace at parameter `z`. -/
noncomputable abbrev T (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1)) (z : R) :
    Hecke R q qi 2 → R :=
  markovTrace3 q qi hq h2 (markovWeight0 q z) (markovWeight1 q z) (markovWeight2 q z)

variable {q qi}

theorem inverse_qtwo (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (qtwo q qi) = q * Ring.inverse (q ^ 2 + 1) := by
  apply QOU.Core.RingInverse.inverse_eq_of_mul_eq_one
  unfold qtwo
  linear_combination Ring.mul_inverse_cancel _ h2 + Ring.inverse (q ^ 2 + 1) * hq

theorem isUnit_qtwo (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1)) : IsUnit (qtwo q qi) := by
  refine IsUnit.of_mul_eq_one (a := _) (q * Ring.inverse (q ^ 2 + 1)) ?_
  unfold qtwo
  linear_combination Ring.mul_inverse_cancel _ h2 + Ring.inverse (q ^ 2 + 1) * hq

/-- `τ(P₋⁰) = (q − z)/[2]` for every Markov parameter `z`. -/
theorem trace_pm_general (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) (z : R) :
    T q qi hq h2 z (pm q qi 0) = (q - z) * Ring.inverse (qtwo q qi) := by
  simp only [T, pm, markovTrace3_add, markovTrace3_smul]
  rw [markovWeights_one q qi hq h2 h3, markovWeights_σ0 q qi hq h2 h3]
  ring

/-- The same for `P₋¹`. -/
theorem trace_pm_general_one (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) (z : R) :
    T q qi hq h2 z (pm q qi 1) = (q - z) * Ring.inverse (qtwo q qi) := by
  simp only [T, pm, markovTrace3_add, markovTrace3_smul]
  rw [markovWeights_markov_σ1 q qi hq h2 h3, markovWeights_one q qi hq h2 h3]
  ring

/-- At convention D, `(q − z_D)/[2] = [2]⁻²`. -/
theorem sub_zD_mul (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1)) :
    (q - zD q) * Ring.inverse (qtwo q qi) = Ring.inverse (qtwo q qi) ^ 2 := by
  rw [inverse_qtwo hq h2]
  unfold zD
  linear_combination (-q ^ 2 * Ring.inverse (q ^ 2 + 1)) * Ring.mul_inverse_cancel _ h2

/-- **Jones point.** At convention D, `τ(P₋⁰) = [2]⁻²`. -/
theorem trace_pm0_convD (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    T q qi hq h2 (zD q) (pm q qi 0) = Ring.inverse (qtwo q qi) ^ 2 := by
  rw [trace_pm_general hq h2 h3, sub_zD_mul hq h2]

/-- The same for `P₋¹`. -/
theorem trace_pm1_convD (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    T q qi hq h2 (zD q) (pm q qi 1) = Ring.inverse (qtwo q qi) ^ 2 := by
  rw [trace_pm_general_one hq h2 h3, sub_zD_mul hq h2]

/-- **Idempotence** `P₋² = P₋` from the Hecke quadratic relation `σ² = (q − q⁻¹)σ + 1`. -/
theorem pm_idem (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1)) (i : Fin 2) :
    pm q qi i * pm q qi i = pm q qi i := by
  have hs := σ_quadratic_qou R q qi 2 hq i
  have hcq := Ring.inverse_mul_cancel _ (isUnit_qtwo hq h2)
  set s := Hecke.σ R q qi 2 i
  unfold pm
  set c := Ring.inverse (qtwo q qi) with hc
  have e : ((q * c) • (1 : Hecke R q qi 2) + (-c) • s) * ((q * c) • 1 + (-c) • s)
      = ((q * c) * (q * c)) • (1 : Hecke R q qi 2) + (2 * (q * c) * (-c)) • s
        + ((-c) * (-c)) • (s * s) := by
    simp only [add_mul, mul_add, smul_mul_smul_comm, one_mul, mul_one]
    module
  rw [e, hs]
  unfold qtwo at hcq
  match_scalars
  · linear_combination (q * c) * hcq - c ^ 2 * hq
  · linear_combination (-c) * hcq

/-- **Two-slot factorisation at convention D**: `τ(P₋⁰P₋¹) = τ(P₋⁰)·τ(P₋¹) = [2]⁻⁴`. -/
theorem trace_pm0_pm1_convD (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    T q qi hq h2 (zD q) (pm q qi 0 * pm q qi 1)
      = T q qi hq h2 (zD q) (pm q qi 0) * T q qi hq h2 (zD q) (pm q qi 1) := by
  have hf := markovWeights_two_slot_factor q qi hq h2 h3 (zD q)
    (q * Ring.inverse (qtwo q qi)) (-Ring.inverse (qtwo q qi))
    (q * Ring.inverse (qtwo q qi)) (-Ring.inverse (qtwo q qi))
  simp only [T, pm] at hf ⊢
  rw [hf, markovWeights_slot1 q qi hq h2 h3]

/-- **Three-slot**: `τ(P₋⁰P₋¹P₋⁰) = τ(P₋⁰P₋¹)` for every Markov parameter `z`
(cyclicity of the trace and `P₋² = P₋`). No connected three-slot term arises. -/
theorem trace_pm0_pm1_pm0 (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1)) (z : R) :
    T q qi hq h2 z (pm q qi 0 * pm q qi 1 * pm q qi 0)
      = T q qi hq h2 z (pm q qi 0 * pm q qi 1) := by
  simp only [T]
  rw [markovTrace3_mul_comm, ← mul_assoc, pm_idem hq h2 0]

/-- **Log-additivity on the monomials, convention D.** With `τ(P₋) = [2]⁻²`, all three
monomials have `τ = [2]⁻⁴` or `[2]⁻²` exactly as the factorised count predicts. -/
theorem trace_monomials_convD (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    T q qi hq h2 (zD q) (pm q qi 0 * pm q qi 1) = Ring.inverse (qtwo q qi) ^ 4 ∧
    T q qi hq h2 (zD q) (pm q qi 0 * pm q qi 1 * pm q qi 0)
      = Ring.inverse (qtwo q qi) ^ 4 := by
  have h : T q qi hq h2 (zD q) (pm q qi 0 * pm q qi 1) = Ring.inverse (qtwo q qi) ^ 4 := by
    rw [trace_pm0_pm1_convD hq h2 h3, trace_pm0_convD hq h2 h3, trace_pm1_convD hq h2 h3]
    ring
  exact ⟨h, by rw [trace_pm0_pm1_pm0, h]⟩

end QOU.MassTheory.ReviewSalvage
