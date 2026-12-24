import HeckeTemperleyLieb.OcneanuWeightMarkov3

/-!
# R2: the full-twist strand tower does not have the Kummer zero set

C-5 (`climax-volume-mass/vertex-algebra-relations.md`) defines the obstruction
`κₙ = tr_M(Ř₍ₙ₊₁₎ − L₋₁ Ř₍ₙ₎)`, and C-5a asks it to vanish exactly when `n ∣ 6`. `Ř₍ₙ₎` is
defined nowhere in the corpus, so two candidate definitions were fixed by the owner **before**
anything was computed (bean `qou-cvru`, issue #7935).

**Candidate A (strand tower, full twist).** Level `n` carries `H₍ₙ₊₁₎(q)`, `L₋₁` is the Ocneanu
inclusion, and `Ř₍ₙ₎` is the full twist `Δ²`. With the Ocneanu-normalised trace at convention D
(`z = q³/(q²+1)`), and `Δ²` acting on the block `V_λ` by `q^{2c(λ)}` (`c` the content sum), the
trace is `Σ_λ f^λ w_λ q^{2c(λ)}` with `w_λ = ocneanuWeight`. The definitions `twist2`, `twist3`
below **are** that formula, written out at `n = 2, 3`; the eigenvalue `q^{2c(λ)}` of the full twist
is standard and is taken as part of the candidate's definition, not proved here.

* `kappa1_eq`: `κ₁ = (q²−1)(q⁸+q⁶+q⁴+1)/(q²+1)²`, over any commutative ring in which `q`,
  `q² − 1`, `q² + 1` and `q⁴ + q² + 1` are units.
* `kappa1_eq_zero_iff`: in such a ring `κ₁ = 0` exactly when `q⁸ + q⁶ + q⁴ + 1 = 0`.
* `kappa1_ne_zero`: `κ₁ ≠ 0` for every real `q ≠ 0` with `q² ≠ 1`.
* `candidateA_not_kummer_zero_set`: hence the zero set is not `{n : n ∣ 6}`, since `1 ∣ 6`.

This is a scope-(a) negative: this tower, with this element, alone. It does not exclude other
definitions of `Ř₍ₙ₎`, and the conjecture C-5a stays open.

**Candidate B (jet in `q`).** There `κₙ = ε·∂_q tr_M(Ř)` does not depend on `n`.
`levelIndependent_not_kummer_zero_set` is the scope-(b) exclusion; the invariant is
level-independence.
-/

namespace QOU.SchurWeyl.R2TwistTower

open YoungDiagram

variable {R : Type*} [CommRing R]

/-- Convention-D Markov parameter. -/
noncomputable def zD (q : R) : R := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- Candidate-A full-twist trace on two strands, `Σ_{λ ⊢ 2} f^λ w_λ q^{2c(λ)}`. -/
noncomputable def twist2 (q : R) : R :=
  ocneanuWeight q (zD q) (ofRowLens [2] (by decide)) * q ^ 2
    + ocneanuWeight q (zD q) (ofRowLens [1, 1] (by decide)) * Ring.inverse q ^ 2

/-- Candidate-A full-twist trace on three strands, `Σ_{λ ⊢ 3} f^λ w_λ q^{2c(λ)}` (`f^{(2,1)} = 2`,
content sum `0`). -/
noncomputable def twist3 (q : R) : R :=
  ocneanuWeight q (zD q) (ofRowLens [3] (by decide)) * q ^ 6
    + 2 * ocneanuWeight q (zD q) (ofRowLens [2, 1] (by decide))
    + ocneanuWeight q (zD q) (ofRowLens [1, 1, 1] (by decide)) * Ring.inverse q ^ 6

/-- Candidate-A level-1 obstruction `κ₁ = tr_M(Δ²₍₃₎) − tr_M(Δ²₍₂₎)`. -/
noncomputable def kappa1 (q : R) : R := twist3 q - twist2 q

theorem w_two (q : R) (h2 : IsUnit (q ^ 2 - 1)) (h : IsUnit (q ^ 2 + 1)) :
    ocneanuWeight q (zD q) (ofRowLens [2] (by decide))
      = (q ^ 4 + q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2 := by
  have k0 : hookLength (ofRowLens [2] (by decide)) (0, 0) = 2 := by decide
  have k1 : hookLength (ofRowLens [2] (by decide)) (0, 1) = 1 := by decide
  rw [ocneanuWeight,
    show (ofRowLens [2] (by decide : _)).cells = {(0, 0), (0, 1)} from by decide,
    mul_inverse_common_unit (h2.pow 2) (x' := 1 + q * zD q) (y' := q ^ 2 + 1) (by simp; ring)
      (by simp [k0, k1]; ring), zD]
  linear_combination -Ring.inverse (q ^ 2 + 1) * Ring.mul_inverse_cancel _ h

theorem w_oneOne (q : R) (h2 : IsUnit (q ^ 2 - 1)) (h : IsUnit (q ^ 2 + 1)) :
    ocneanuWeight q (zD q) (ofRowLens [1, 1] (by decide))
      = q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 := by
  have k0 : hookLength (ofRowLens [1, 1] (by decide)) (0, 0) = 2 := by decide
  have k1 : hookLength (ofRowLens [1, 1] (by decide)) (1, 0) = 1 := by decide
  rw [ocneanuWeight,
    show (ofRowLens [1, 1] (by decide : _)).cells = {(0, 0), (1, 0)} from by decide,
    mul_inverse_common_unit (h2.pow 2) (x' := q ^ 2 - q * zD q) (y' := q ^ 2 + 1) (by simp; ring)
      (by simp [k0, k1]; ring), zD]
  linear_combination -q ^ 2 * Ring.inverse (q ^ 2 + 1) * Ring.mul_inverse_cancel _ h

theorem w_three (q : R) (h2 : IsUnit (q ^ 2 - 1)) (h : IsUnit (q ^ 2 + 1))
    (h' : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    ocneanuWeight q (zD q) (ofRowLens [3] (by decide))
      = (q ^ 4 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2 := by
  rw [ocneanuWeight_rowLens_three _ _ h2, markovWeight0, zD]
  have e := Ring.mul_inverse_cancel _ h
  have e' := Ring.mul_inverse_cancel _ h'
  generalize Ring.inverse (q ^ 2 + 1) = a at e ⊢
  generalize Ring.inverse (q ^ 4 + q ^ 2 + 1) = b at e' ⊢
  grind

theorem w_twoOne (q : R) (h2 : IsUnit (q ^ 2 - 1)) (h : IsUnit (q ^ 2 + 1))
    (h' : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    ocneanuWeight q (zD q) (ofRowLens [2, 1] (by decide))
      = q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 := by
  rw [ocneanuWeight_rowLens_twoOne _ _ h2, markovWeight2, zD]
  have e := Ring.mul_inverse_cancel _ h
  have e' := Ring.mul_inverse_cancel _ h'
  generalize Ring.inverse (q ^ 2 + 1) = a at e ⊢
  generalize Ring.inverse (q ^ 4 + q ^ 2 + 1) = b at e' ⊢
  grind

theorem w_oneCubed (q : R) (h2 : IsUnit (q ^ 2 - 1)) (h : IsUnit (q ^ 2 + 1)) :
    ocneanuWeight q (zD q) (ofRowLens [1, 1, 1] (by decide)) = 0 := by
  rw [ocneanuWeight_rowLens_oneCubed _ _ h2, markovWeight1, zD,
    show q ^ 3 * Ring.inverse (q ^ 2 + 1) * (q ^ 2 + 1) - q ^ 3 = 0 by
      linear_combination q ^ 3 * Ring.mul_inverse_cancel _ h]
  ring

theorem kappa1_eq (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 - 1)) (h : IsUnit (q ^ 2 + 1))
    (h' : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    kappa1 q = (q ^ 2 - 1) * (q ^ 8 + q ^ 6 + q ^ 4 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2 := by
  rw [kappa1, twist3, twist2, w_two q h2 h, w_oneOne q h2 h, w_three q h2 h h', w_twoOne q h2 h h',
    w_oneCubed q h2 h]
  linear_combination -(Ring.inverse (q ^ 2 + 1) ^ 2 * (q * Ring.inverse q + 1))
    * Ring.mul_inverse_cancel q hq

/-- **When candidate A vanishes at level 1**, over any commutative ring in which the denominators
are units: exactly at the roots of `q⁸ + q⁶ + q⁴ + 1`. -/
theorem kappa1_eq_zero_iff (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 - 1))
    (h : IsUnit (q ^ 2 + 1)) (h' : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    kappa1 q = 0 ↔ q ^ 8 + q ^ 6 + q ^ 4 + 1 = 0 := by
  rw [kappa1_eq q hq h2 h h', (h.ringInverse.pow 2).mul_left_eq_zero, h2.mul_right_eq_zero]

theorem kappa1_ne_zero (q : ℝ) (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1) : kappa1 q ≠ 0 := by
  obtain ⟨h2, h, h', -⟩ := hook_units_real hq2
  rw [Ne, kappa1_eq_zero_iff q hq.isUnit h2 h h']
  positivity

/-- **Candidate A does not have the Kummer zero set.** Any level sequence `κ` whose level-1 term is
the candidate-A defect `kappa1 q` fails `κ n = 0 ↔ n ∣ 6` already at `n = 1`, for every real
`q` with `q ≠ 0` and `q² ≠ 1` (in particular at the substrate `q₀`). Scope (a): this tower with
this element, alone. -/
theorem candidateA_not_kummer_zero_set (q : ℝ) (hq : q ≠ 0) (hq2 : q ^ 2 ≠ 1)
    (κ : ℕ → ℝ) (h1 : κ 1 = kappa1 q) : ¬ ∀ n ≥ 1, (κ n = 0 ↔ n ∣ 6) := by
  intro h
  exact kappa1_ne_zero q hq hq2 (h1 ▸ (h 1 le_rfl).2 (by decide))

/-- **Candidate B (jet in `q`) is excluded by level-independence.** A level-independent sequence
vanishes at every level or at none, so it cannot vanish exactly at `n ∣ 6`: `κ 1 = 0` forces
`κ 4 = 0`, but `4 ∤ 6`. Holds in any type with a zero. -/
theorem levelIndependent_not_kummer_zero_set {R : Type*} [Zero R] (κ : ℕ → R)
    (hconst : ∀ n m, κ n = κ m) : ¬ ∀ n ≥ 1, (κ n = 0 ↔ n ∣ 6) := by
  intro h
  have h1 : κ 1 = 0 := (h 1 le_rfl).2 (by decide)
  have h4 : (4 : ℕ) ∣ 6 := (h 4 (by decide)).1 (by rw [hconst 4 1]; exact h1)
  exact absurd h4 (by decide)

end QOU.SchurWeyl.R2TwistTower

