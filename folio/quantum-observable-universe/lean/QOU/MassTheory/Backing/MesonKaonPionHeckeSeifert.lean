import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.GroupWithZero.Units.Basic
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
  `c` (the statement's `c = 2π`, carried as an opaque unit, so no transcendental enters),
  stated with the denominator `2n` cleared; then `V_S(T(2,5))/V_S(T(2,3)) = 9/5` in the
  cleared form `5 r = 9` when `2` and `3` are units.
* Hence the model ratio is `(81/25)(q⁵ − q⁻⁵)`, in the cleared form
  `25 · tr ρ(σ₁⁵) · r² = 81 (q⁵ − qi⁵)`.
-/

namespace QOU.MassTheory.Backing.MesonKaonPionHeckeSeifert

open Matrix

variable {R : Type*} [CommRing R]

section Character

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

/-- `v` is the Seifert volume `V_S(T(2,n)) = c · (1 − 1/2 − 1/n)` of the torus knot `T(2,n)`
for the normalisation `c`, with the denominator `2n` cleared: `2n · v = c · (n − 2)`. -/
def IsSeifertVol (c : R) (n : ℕ) (v : R) : Prop := 2 * (n : R) * v = c * ((n : R) - 2)

/-- `V_S(T(2,5))/V_S(T(2,3)) = 9/5`: with `r = V₅ · V₃⁻¹`, `5 r = 9` (for `c`, `2`, `3`
units; `V₃` is then a unit). -/
theorem seifert_ratio (c V3 V5 : R) (hc : IsUnit c) (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R))
    (hV3 : IsSeifertVol c 3 V3) (hV5 : IsSeifertVol c 5 V5) :
    IsUnit V3 ∧ 5 * V5 = 9 * V3 ∧ 5 * (V5 * Ring.inverse V3) = 9 := by
  unfold IsSeifertVol at hV3 hV5
  push_cast at hV3 hV5
  have e3 : 6 * V3 = c := by linear_combination hV3
  have e5 : 10 * V5 = 3 * c := by linear_combination hV5
  have h6 : IsUnit (6 : R) := by
    have := h2.mul h3; norm_num at this; exact this
  have hu3 : IsUnit V3 := by
    rw [← e3] at hc; exact isUnit_of_mul_isUnit_right hc
  have key : 6 * (5 * V5 - 9 * V3) = 0 := by linear_combination 3 * e5 - 9 * e3
  have h59 : 5 * V5 = 9 * V3 := sub_eq_zero.mp (h6.mul_right_eq_zero.mp key)
  refine ⟨hu3, h59, ?_⟩
  rw [← mul_assoc, h59, mul_assoc, Ring.mul_inverse_cancel _ hu3, mul_one]

/-- **`prop:meson-kaon-pion-hecke-seifert`.** With `ρ` the `(2,1)` representation
(`q * qi = 1`) and `V_S` normalised by any unit `c`, the volume ratio
`r = V_S(T(2,5))/V_S(T(2,3))` satisfies `5 r = 9`, and the model ratio
`tr ρ(σ₁⁵) · r²` satisfies `25 · tr ρ(σ₁⁵) · r² = 81 (q⁵ − qi⁵)`, i.e. it equals
`(81/25)(q⁵ − q⁻⁵)` wherever `5` is invertible. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/meson-kaon-pion-hecke-seifert.md
theorem meson_kaon_pion_hecke_seifert (q qi c V3 V5 : R) (hq : q * qi = 1) (hc : IsUnit c)
    (h2 : IsUnit (2 : R)) (h3 : IsUnit (3 : R))
    (hV3 : IsSeifertVol c 3 V3) (hV5 : IsSeifertVol c 5 V5) :
    (s1 q qi * s1 q qi = (q - qi) • s1 q qi + 1 ∧
      s2 q qi * s2 q qi = (q - qi) • s2 q qi + 1 ∧
      s1 q qi * s2 q qi * s1 q qi = s2 q qi * s1 q qi * s2 q qi) ∧
    trace (s1 q qi ^ 5) = q ^ 5 - qi ^ 5 ∧
    5 * (V5 * Ring.inverse V3) = 9 ∧
    25 * (trace (s1 q qi ^ 5) * (V5 * Ring.inverse V3) ^ 2) = 81 * (q ^ 5 - qi ^ 5) := by
  have hr := rep21_relations q qi hq
  have ht := chi21_sigma1_pow5 q qi
  obtain ⟨-, -, hs⟩ := seifert_ratio c V3 V5 hc h2 h3 hV3 hV5
  refine ⟨hr, ht, hs, ?_⟩
  rw [ht]
  linear_combination (q ^ 5 - qi ^ 5) * (5 * (V5 * Ring.inverse V3) + 9) * hs

end Seifert

end QOU.MassTheory.Backing.MesonKaonPionHeckeSeifert
