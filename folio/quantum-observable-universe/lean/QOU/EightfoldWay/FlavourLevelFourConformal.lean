import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Why the flavour condensation sits at level 4, and why it has no real-q₀ analogue

Preregistered in `computations/eightfold_way/PREREGISTRATION_flavour_level_four.md`.

* **Dynkin index.** Write `t = 2j` for the spin-`j` representation of `su(2)`. Its Dynkin index,
  normalised to `1` on spin `½`, is `t(t+1)(t+2)/6`. Spin `1` (`t = 2`), the only irreducible
  3-dimensional representation, has index `4`. So `SU(3)` at level `ℓ`, restricted along
  `W = Sym² V`, is `SU(2)` at level `4ℓ` (Dynkin 1952, cited).
* **Conformality.** With `k = 4ℓ`, the central charges `3k/(k+2)` and `8ℓ/(ℓ+3)` agree iff `ℓ = 1`.
  In cleared form: `3·(4ℓ)·(ℓ+3) = 8ℓ·(4ℓ+2) ↔ ℓ = 1` for positive `ℓ`.
* **Real q.** Over an ordered ring with `1 < q`, the twist square `q^{j(j+2)}` of `L_j` exceeds `1`
  for every `j ≥ 1`. So no `L_j` with `j ≥ 1` can be a summand of a connected commutative separable
  algebra (`HeckeTemperleyLieb/TLGenericCommAlgebra.lean`), and the D₄ algebra `L₀ ⊕ L₄` has no analogue at real `q₀`. For the
  simple current `L₄` itself, `q⁴·[5]_q > 5q⁴`, so it is not invertible either.

All results are ring-first: generic `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` or `ℕ`,
with no division, no `ℝ` and no measured value.
-/

namespace QOU.EightfoldWay.FlavourLevelFourConformal

/-- Six times the Dynkin index of the su(2) representation with `t = 2j`: `t(t+1)(t+2)`. -/
def sixDynkin (t : ℕ) : ℕ := t * (t + 1) * (t + 2)

/-- Spin ½ has index 1 and spin 1 has index 4. -/
theorem dynkin_half_and_one : sixDynkin 1 = 6 * 1 ∧ sixDynkin 2 = 6 * 4 := by
  decide

/-- The three 3-dimensional representations have indices 4 (spin 1), 1 (spin ½ ⊕ 0) and
0 (three trivials). -/
theorem dynkin_three_dim :
    sixDynkin 2 = 6 * 4 ∧ sixDynkin 1 + sixDynkin 0 = 6 * 1 ∧
      sixDynkin 0 + sixDynkin 0 + sixDynkin 0 = 0 := by
  decide

/-- **Conformality forces level 1.** With `k = 4ℓ`, the central charges agree, in the cleared form
`3k(ℓ+3) = 8ℓ(k+2)`, iff `ℓ = 1`, for positive `ℓ`. -/
theorem conformal_iff_level_one (l : ℕ) (hl : 0 < l) :
    3 * (4 * l) * (l + 3) = 8 * l * (4 * l + 2) ↔ l = 1 := by
  constructor
  · intro h
    have h' : 20 * l * l = 20 * l := by nlinarith
    have : l * l = l * 1 := by nlinarith
    exact Nat.eq_of_mul_eq_mul_left hl this
  · rintro rfl; norm_num

/-- At level `k = 4` the central charge is `2`, that of `SU(3)₁`: `3·4 = 2·(4+2)` and
`8·1 = 2·(1+3)`. -/
theorem central_charge_two : 3 * 4 = 2 * (4 + 2) ∧ 8 * 1 = 2 * (1 + 3) := by
  decide

/-- The reducible 3-dimensional embedding (index 1) is never conformal: `3ℓ(ℓ+3) ≠ 8ℓ(ℓ+2)`
for positive `ℓ`. -/
theorem index_one_never_conformal (l : ℕ) (hl : 0 < l) :
    3 * l * (l + 3) ≠ 8 * l * (l + 2) := by
  intro h
  nlinarith

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Twist growth at real q.** For `1 < q` and `j ≥ 1`, the twist square `q^{j(j+2)}` of `L_j`
exceeds `1`, so `θ_j ≠ 1`. -/
theorem twist_sq_gt_one (q : R) (hq : 1 < q) (j : ℕ) (hj : 1 ≤ j) :
    1 < q ^ (j * (j + 2)) := by
  have : 0 < j * (j + 2) := Nat.mul_pos hj (by omega)
  exact one_lt_pow₀ hq (by omega)

/-- The simple current `L₄` is not invertible at real `q > 1`: in the cleared form
`q⁴·[5]_q = 1 + q² + q⁴ + q⁶ + q⁸`, this exceeds `5q⁴`. -/
theorem dim_L4_gt_five (q : R) (hq : 1 < q) :
    5 * q ^ 4 < 1 + q ^ 2 + q ^ 4 + q ^ 6 + q ^ 8 := by
  have key : 1 + q ^ 2 + q ^ 4 + q ^ 6 + q ^ 8 - 5 * q ^ 4
      = (q ^ 4 - 1) ^ 2 + q ^ 2 * (q ^ 2 - 1) ^ 2 := by ring
  have h1 : 0 < q ^ 2 - 1 := by nlinarith
  have h2 : 0 < (q ^ 2 - 1) ^ 2 := by positivity
  have h3 : 0 < q ^ 2 := by positivity
  have h4 : 0 ≤ (q ^ 4 - 1) ^ 2 := sq_nonneg _
  nlinarith [mul_pos h3 h2]

/-- **No real-q₀ analogue of the D₄ condensation.** At `1 < q`, the would-be simple current `L₄`
has twist square `q^{24} > 1` and cleared dimension `q⁴·[5]_q > 5q⁴`. -/
theorem no_real_D4_condensation (q : R) (hq : 1 < q) :
    1 < q ^ (4 * (4 + 2)) ∧ 5 * q ^ 4 < 1 + q ^ 2 + q ^ 4 + q ^ 6 + q ^ 8 :=
  ⟨twist_sq_gt_one q hq 4 (by norm_num), dim_L4_gt_five q hq⟩

/-- **`prop:su2-level-four-conformal-embedding`, bundled.** The Dynkin indices of the three
3-dimensional representations are `4, 1, 0`; the index-4 embedding is conformal (cleared central
charges equal) exactly at level `ℓ = 1`; the index-1 embedding is never conformal; and at real
`q > 1` the would-be condensable `L_4` has twist square `> 1` and dimension `> 5`. -/
theorem su2_level_four_conformal_embedding :
    (sixDynkin 2 = 6 * 4 ∧ sixDynkin 1 + sixDynkin 0 = 6 * 1 ∧
      sixDynkin 0 + sixDynkin 0 + sixDynkin 0 = 0) ∧
    (∀ l : ℕ, 0 < l → (3 * (4 * l) * (l + 3) = 8 * l * (4 * l + 2) ↔ l = 1)) ∧
    (∀ l : ℕ, 0 < l → 3 * l * (l + 3) ≠ 8 * l * (l + 2)) ∧
    (∀ q : R, 1 < q →
      1 < q ^ (4 * (4 + 2)) ∧ 5 * q ^ 4 < 1 + q ^ 2 + q ^ 4 + q ^ 6 + q ^ 8) :=
  ⟨dynkin_three_dim, conformal_iff_level_one, index_one_never_conformal, no_real_D4_condensation⟩

end QOU.EightfoldWay.FlavourLevelFourConformal
