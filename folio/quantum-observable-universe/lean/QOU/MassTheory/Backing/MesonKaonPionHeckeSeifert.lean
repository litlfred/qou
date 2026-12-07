import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# Backing for `prop:meson-kaon-pion-hecke-seifert`

* The `(2,1)` representation of `H₃(q)` in the normalisation
  `σ² = (q − q⁻¹)σ + 1`, written explicitly over a commutative ring with
  `q * qi = 1`: `σ₁ ↦ [[q, qi], [0, −qi]]`, `σ₂ ↦ [[−qi, 0], [q, q]]`.
  Both matrices satisfy the quadratic relation and the braid relation, and
  `tr ρ(σ₁⁵) = q⁵ − qi⁵`.
* The Seifert side: `V_S(T(2,n)) = c · (1 − 1/2 − 1/n)` for any normalisation
  `c ≠ 0` (the statement's `c = 2π`), so `V_S(T(2,5))/V_S(T(2,3)) = 9/5` when
  `2, 3, 5` are invertible.
* Hence the model ratio is `(81/25)(q⁵ − q⁻⁵)`.
-/

namespace QOU.MassTheory.Backing.MesonKaonPionHeckeSeifert

open Matrix

section Character

variable {R : Type*} [CommRing R]

/-- `ρ(σ₁)` on the `(2,1)` representation. -/
def s1 (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, qi; 0, -qi]
/-- `ρ(σ₂)` on the `(2,1)` representation. -/
def s2 (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![-qi, 0; q, q]

theorem rep21_relations (q qi : R) (hq : q * qi = 1) :
    s1 q qi * s1 q qi = (q - qi) • s1 q qi + 1 ∧
    s2 q qi * s2 q qi = (q - qi) • s2 q qi + 1 ∧
    s1 q qi * s2 q qi * s1 q qi = s2 q qi * s1 q qi * s2 q qi := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [s1, s2, Matrix.mul_apply, Fin.sum_univ_two] <;>
    first
      | ring1
      | linear_combination hq

/-- `χ^{(2,1)}(σ₁⁵) = tr ρ(σ₁)⁵ = q⁵ − qi⁵`. -/
theorem chi21_sigma1_pow5 (q qi : R) :
    trace (s1 q qi ^ 5) = q ^ 5 - qi ^ 5 := by
  simp [pow_succ, s1, Matrix.trace, Fin.sum_univ_two, Matrix.mul_apply]
  ring

end Character

section Seifert

variable {K : Type*} [Field K]

/-- `V_S(T(2,n)) = c · (1 − 1/2 − 1/n)`. -/
def seifertVol (c : K) (n : ℕ) : K := c * (1 - 1 / 2 - 1 / (n : K))

theorem seifert_ratio (c : K) (hc : c ≠ 0) (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0)
    (h5 : (5 : K) ≠ 0) : seifertVol c 5 / seifertVol c 3 = 9 / 5 := by
  unfold seifertVol
  push_cast
  have h6 : (6 : K) ≠ 0 := by
    have : (6 : K) = 2 * 3 := by norm_num
    rw [this]; exact mul_ne_zero h2 h3
  have h10 : (10 : K) ≠ 0 := by
    have : (10 : K) = 2 * 5 := by norm_num
    rw [this]; exact mul_ne_zero h2 h5
  have e3 : (1 - 1 / 2 - 1 / 3 : K) = 1 / 6 := by field_simp; ring
  have e5 : (1 - 1 / 2 - 1 / 5 : K) = 3 / 10 := by field_simp; ring
  rw [e3, e5]
  field_simp
  ring

/-- **`prop:meson-kaon-pion-hecke-seifert`.** With `ρ` the `(2,1)` representation
and `V_S` normalised by any `c ≠ 0`, the model ratio
`tr ρ(σ₁⁵) · (V_S(T(2,5))/V_S(T(2,3)))²` equals `(81/25)(q⁵ − q⁻⁵)`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-theory/meson-kaon-pion-hecke-seifert.md
theorem meson_kaon_pion_hecke_seifert (q c : K) (hq : q ≠ 0) (hc : c ≠ 0)
    (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0) (h5 : (5 : K) ≠ 0) :
    (s1 q q⁻¹ * s1 q q⁻¹ = (q - q⁻¹) • s1 q q⁻¹ + 1 ∧
      s2 q q⁻¹ * s2 q q⁻¹ = (q - q⁻¹) • s2 q q⁻¹ + 1 ∧
      s1 q q⁻¹ * s2 q q⁻¹ * s1 q q⁻¹ = s2 q q⁻¹ * s1 q q⁻¹ * s2 q q⁻¹) ∧
    trace (s1 q q⁻¹ ^ 5) = q ^ 5 - q⁻¹ ^ 5 ∧
    seifertVol c 5 / seifertVol c 3 = 9 / 5 ∧
    trace (s1 q q⁻¹ ^ 5) * (seifertVol c 5 / seifertVol c 3) ^ 2
      = 81 / 25 * (q ^ 5 - q⁻¹ ^ 5) := by
  have hr := rep21_relations q q⁻¹ (mul_inv_cancel₀ hq)
  have ht := chi21_sigma1_pow5 q q⁻¹
  have hs := seifert_ratio c hc h2 h3 h5
  refine ⟨hr, ht, hs, ?_⟩
  rw [ht, hs, div_pow]; norm_num; ring

end Seifert

end QOU.MassTheory.Backing.MesonKaonPionHeckeSeifert
