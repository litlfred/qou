import Mathlib.Data.Matrix.Mul
import Mathlib.Data.ZMod.Defs
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.GroupTheory.Perm.Sign
import QOU.BringsSurface.BringConeA5Obstruction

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

theorem hecke_mirror {K : Type*} [Field K] {q s : K} (hq : q ≠ 0) (hs : s ≠ 0)
    (h : (s - q) * (s + q⁻¹) = 0) : (s⁻¹ - q⁻¹) * (s⁻¹ + q) = 0 := by
  have : (s⁻¹ - q⁻¹) * (s⁻¹ + q) = -(s - q) * (s + q⁻¹) * (s⁻¹ * s⁻¹) := by
    field_simp; ring
  rw [this, neg_mul, h]; simp

theorem hecke_signtwist {K : Type*} [Field K] {q s : K} (hq : q ≠ 0) (hs : s ≠ 0)
    (h : (s - q) * (s + q⁻¹) = 0) : (-s⁻¹ - q) * (-s⁻¹ + q⁻¹) = 0 := by
  have : (-s⁻¹ - q) * (-s⁻¹ + q⁻¹) = -(s - q) * (s + q⁻¹) * (s⁻¹ * s⁻¹) := by
    field_simp; ring
  rw [this, neg_mul, h]; simp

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
theorem dominant_channel {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 1 < q) : |q⁻¹| < |q| ∧ |q⁻¹| < |-q| := by
  have h0 : 0 < q := lt_trans one_pos hq
  have hi : q⁻¹ < q := lt_trans (inv_lt_one_of_one_lt₀ hq) hq
  rw [abs_neg, abs_of_pos h0, abs_of_pos (inv_pos.mpr h0)]
  exact ⟨hi, hi⟩

end QOU.BringsSurface.BringChiralityBits
