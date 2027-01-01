import Mathlib.Data.Matrix.Mul
import Mathlib.Data.ZMod.Defs
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.GroupTheory.Perm.Sign
import QOU.BringsSurface.BringConeA5Obstruction
import QOU.StandardModel.OddExteriorAnomalyFreedom

/-!
# Relations between the chirality bits

Several sign choices appear in the Bring / SU(2) / `W(A₄)` picture. This file
proves which of them move together.

* **Orientation class.** On the image of `B₃` in `SL(2, ℤ)`, the mirror
  `σᵢ ↦ σᵢ⁻¹` is conjugation by `J = diag(1, -1)`, which has determinant `-1`
  (`mirror_is_J`, `det_J`). So the crossing sign is the orientation of the
  plane. Mod 5 the conjugator becomes `D5 = 2 • J` with `2² = -1`
  (`D5_eq`, `two_sq`): the mirror turns inner exactly when a square root of
  `-1` is chosen. On the Hecke side the mirror carries the quadratic relation
  at `q` to the one at `q⁻¹` (`hecke_mirror`), while the sign twist
  `σ ↦ -σ⁻¹` keeps `q` (`hecke_signtwist`).
* **Weight class.** The diagram flip that swaps the two end nodes is inner in
  `B₃` (Garside element, `garside`), so the end-node swap adds nothing at the
  group level. What remains of simplex vs dual simplex is the scalar `-1`,
  which reverses the sign of the cubic invariant `p₃`.
* **Bridge.** In the sign-twisted representation `x ↦ sgn σ • (x ∘ σ)`, the
  cubic is multiplied by `sgn σ` (`cubic_sgn_twist`). There the sign of `p₃`
  behaves like an orientation, the same kind of object as the crossing sign.
-/

namespace QOU.BringsSurface.BringChiralityBits

open QOU.BringsSurface.BringConeA5Obstruction

abbrev MZ := Matrix (Fin 2) (Fin 2) ℤ
def S : MZ := !![1, 1; 0, 1]
def T : MZ := !![1, 0; -1, 1]
def Sinv : MZ := !![1, -1; 0, 1]
def Tinv : MZ := !![1, 0; 1, 1]
def J : MZ := !![1, 0; 0, -1]

theorem inv_ok : S * Sinv = 1 ∧ T * Tinv = 1 := by decide
theorem det_J : J.det = -1 := by decide
theorem mirror_is_J : J * S * J = Sinv ∧ J * T * J = Tinv ∧ J * J = 1 := by decide

def Δ : MZ := S * T * S
theorem garside : Δ * S = T * Δ ∧ Δ * T = S * Δ := by decide
theorem det_Δ : Δ.det = 1 := by decide

abbrev M5 := Matrix (Fin 2) (Fin 2) (ZMod 5)
def J5 : M5 := !![1, 0; 0, -1]
def D5 : M5 := !![2, 0; 0, 3]
theorem D5_eq : D5 = (2 : ZMod 5) • J5 := by decide
theorem two_sq : (2 : ZMod 5) ^ 2 = -1 := by decide

theorem hecke_mirror {R : Type*} [CommRing R] {q s : Rˣ}
    (h : ((s : R) - (q : R)) * ((s : R) + ((q⁻¹ : Rˣ) : R)) = 0) :
    (((s⁻¹ : Rˣ) : R) - ((q⁻¹ : Rˣ) : R)) * (((s⁻¹ : Rˣ) : R) + (q : R)) = 0 := by
  have hs : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := s.mul_inv
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have : (((s⁻¹ : Rˣ) : R) - ((q⁻¹ : Rˣ) : R)) * (((s⁻¹ : Rˣ) : R) + (q : R)) =
      -(((s : R) - (q : R)) * ((s : R) + ((q⁻¹ : Rˣ) : R))) *
        (((s⁻¹ : Rˣ) : R) * ((s⁻¹ : Rˣ) : R)) := by
    linear_combination
      ((q : R) * (s : R) * ((s⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) - (q : R) * ((s⁻¹ : Rˣ) : R)
        + (q : R) * ((q⁻¹ : Rˣ) : R) + ((s⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) * hs
      + (-(s : R) ^ 2 * ((s⁻¹ : Rˣ) : R) ^ 2 - ((s⁻¹ : Rˣ) : R) ^ 2) * hq
  rw [this, h]; simp

theorem hecke_signtwist {R : Type*} [CommRing R] {q s : Rˣ}
    (h : ((s : R) - (q : R)) * ((s : R) + ((q⁻¹ : Rˣ) : R)) = 0) :
    (-((s⁻¹ : Rˣ) : R) - (q : R)) * (-((s⁻¹ : Rˣ) : R) + ((q⁻¹ : Rˣ) : R)) = 0 := by
  have hs : (s : R) * ((s⁻¹ : Rˣ) : R) = 1 := s.mul_inv
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have : (-((s⁻¹ : Rˣ) : R) - (q : R)) * (-((s⁻¹ : Rˣ) : R) + ((q⁻¹ : Rˣ) : R)) =
      -(((s : R) - (q : R)) * ((s : R) + ((q⁻¹ : Rˣ) : R))) *
        (((s⁻¹ : Rˣ) : R) * ((s⁻¹ : Rˣ) : R)) := by
    linear_combination
      ((q : R) * (s : R) * ((s⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) - (q : R) * ((s⁻¹ : Rˣ) : R)
        + (q : R) * ((q⁻¹ : Rˣ) : R) + ((s⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) * hs
      + (-(s : R) ^ 2 * ((s⁻¹ : Rˣ) : R) ^ 2 - ((s⁻¹ : Rˣ) : R) ^ 2) * hq
  rw [this, h]; simp

theorem cubic_sgn_twist (σ : Equiv.Perm (Fin 5)) (x : Fin 5 → ℤ) :
    ∑ i, ((Equiv.Perm.sign σ : ℤ) * x (σ i)) ^ 3
      = (Equiv.Perm.sign σ : ℤ) * ∑ i, x i ^ 3 := by
  rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h | h
  · rw [h]; simp only [Units.val_one, one_mul]; exact cubic_perm σ x
  · rw [h]; simp only [Units.val_neg, Units.val_one, neg_mul, one_mul]
    rw [cubic_neg (fun i => x (σ i)), cubic_perm σ x]

/-- Twisted action of a permutation on `ℤ⁵`. -/
def twist (σ : Equiv.Perm (Fin 5)) (x : Fin 5 → ℤ) : Fin 5 → ℤ :=
  fun i => (Equiv.Perm.sign σ : ℤ) * x (σ i)

/-- In the sign-twisted representation a transposition fixing the last
coordinate sends the simplex vertex to its negative, the dual vertex. So the
twisted orbit contains both, and the simplex/dual bit is no longer a choice. -/
theorem twist_vtx5 : twist (Equiv.swap 0 1) vtx5 = -vtx5 := by
  funext i
  simp only [twist, Equiv.Perm.sign_swap (show (0 : Fin 5) ≠ 1 by decide), Pi.neg_apply]
  fin_cases i <;> decide

/-- At real `q > 1` the positive crossing `σ` has its larger eigenvalue `q` on
the symmetric (plain) channel; the negative crossing `σ⁻¹` has its larger
eigenvalue `-q` on the antisymmetric (sign) channel. -/
theorem dominant_channel {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : Rˣ} (hq : (1 : R) < q) :
    |((q⁻¹ : Rˣ) : R)| < |(q : R)| ∧ |((q⁻¹ : Rˣ) : R)| < |-(q : R)| := by
  have h0 : (0 : R) < q := lt_trans zero_lt_one hq
  have hmul : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hinv_pos : (0 : R) < ((q⁻¹ : Rˣ) : R) := by
    by_contra hle
    push Not at hle
    have : (q : R) * ((q⁻¹ : Rˣ) : R) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h0.le hle
    rw [hmul] at this
    exact not_le.mpr zero_lt_one this
  have hinv_lt_one : ((q⁻¹ : Rˣ) : R) < 1 := by
    by_contra hge
    push Not at hge
    have : (1 : R) < (q : R) * ((q⁻¹ : Rˣ) : R) := by
      calc (1 : R) < q := hq
        _ = (q : R) * 1 := (mul_one _).symm
        _ ≤ (q : R) * ((q⁻¹ : Rˣ) : R) := mul_le_mul_of_nonneg_left hge h0.le
    rw [hmul] at this
    exact lt_irrefl _ this
  have hi : ((q⁻¹ : Rˣ) : R) < q := lt_trans hinv_lt_one hq
  rw [abs_neg, abs_of_pos h0, abs_of_pos hinv_pos]
  exact ⟨hi, hi⟩

/-! ### The hypercharge direction is off the real cubic cone

On the traceless plane the real cone `p₃ = 0` separates `p₃ > 0` from
`p₃ < 0`. This cone is NOT Bring's surface: Bring lies on `p₂ = 0`, which has
no nonzero real points (`bring_no_real_points`), so its orientation cannot
co-orient the real cone. The Standard-Model split charge
`(y₂, y₂, y₃, y₃, y₃)` with `2y₂ + 3y₃ = 0` has `4 p₃ = -15 y₃³`, so it is
never on the real cone. Conjugating the charge (`y ↦ -y`, which by
`stateCharge_compl` is the same as swapping which of `Λ^even` / `Λ^odd` is
matter) moves it to the other side. -/

/-- A real point of Bring's quadric `p₂ = 0` is zero. -/
theorem bring_no_real_points {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (x : Fin 5 → K) (h : ∑ i, x i ^ 2 = 0) : x = 0 := by
  funext j
  have hle := Finset.single_le_sum (fun i _ => sq_nonneg (x i)) (Finset.mem_univ j)
  rw [h] at hle
  exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp (le_antisymm hle (sq_nonneg _))

open QOU.StandardModel.OddExterior in
theorem split_p3 {K : Type*} [CommRing K] (y2 y3 : K) (htr : 2 * y2 + 3 * y3 = 0) :
    4 * ∑ i, splitCharge y2 y3 i ^ 3 = -15 * y3 ^ 3 := by
  simp only [Fin.sum_univ_five, splitCharge, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.cons_val_four, Matrix.head_cons,
    Matrix.tail_cons]
  linear_combination (4 * y2 ^ 2 - 6 * y2 * y3 + 9 * y3 ^ 2) * htr

open QOU.StandardModel.OddExterior in
theorem split_off_cone (y2 y3 : ℚ) (htr : 2 * y2 + 3 * y3 = 0) (h3 : y3 ≠ 0) :
    ∑ i, splitCharge y2 y3 i ^ 3 ≠ 0 := by
  intro h
  have := split_p3 y2 y3 htr
  rw [h, mul_zero] at this
  have : y3 ^ 3 = 0 := by linarith
  exact h3 (pow_eq_zero_iff (by norm_num) |>.mp this)

open QOU.StandardModel.OddExterior in
theorem split_conj_side {K : Type*} [CommRing K] (y2 y3 : K) :
    ∑ i, (-splitCharge y2 y3 i) ^ 3 = -∑ i, splitCharge y2 y3 i ^ 3 := by
  rw [← Finset.sum_neg_distrib]; congr 1; funext i; ring

/-- **Power iteration of a crossing.** If `σ` satisfies the Hecke relation at
`q`, then `σⁿ [2]_q = qⁿ (σ + q⁻¹) + (-q⁻¹)ⁿ (q - σ)`. The first term is the
plain channel (eigenvalue `q`), the second the sign channel (`-q⁻¹`). For real
`q > 1`, `σⁿ / qⁿ` tends to the plain projector: long words of positive
crossings select the plain channel. -/
theorem crossing_pow {R : Type*} [CommRing R] {q : Rˣ} {s : R}
    (h : (s - (q : R)) * (s + ((q⁻¹ : Rˣ) : R)) = 0) (n : ℕ) :
    s ^ n * ((q : R) + ((q⁻¹ : Rˣ) : R)) =
      (q : R) ^ n * (s + ((q⁻¹ : Rˣ) : R)) + (-((q⁻¹ : Rˣ) : R)) ^ n * ((q : R) - s) := by
  induction n with
  | zero => ring
  | succ n ih =>
    have e : s ^ (n + 1) * ((q : R) + ((q⁻¹ : Rˣ) : R)) =
        s * (s ^ n * ((q : R) + ((q⁻¹ : Rˣ) : R))) := by ring
    rw [e, ih]
    linear_combination ((q : R) ^ n - (-((q⁻¹ : Rˣ) : R)) ^ n) * h

end QOU.BringsSurface.BringChiralityBits
