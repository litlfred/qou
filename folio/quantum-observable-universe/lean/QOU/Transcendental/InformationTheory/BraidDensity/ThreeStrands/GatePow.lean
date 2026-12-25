import QOU.Transcendental.InformationTheory.BraidDensity.ClosedTower

/-!
# gate pow

One step of `ThreeStrands.lean`.

Archimedean step: T3 `gate_pow`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

section Braid

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

theorem gate_pow (n k : ℕ) (i : Fin n) :
    ((gate B n i ^ k : unitary (Lev B.toData (n + 1))) : Lev B.toData (n + 1)) =
      B.a ^ k • 1 + (B.b ^ k - B.a ^ k) • proj B n i := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, Submonoid.coe_mul, ih, gate_coe]
    simp only [mul_add, add_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, proj_sq]
    module

end Braid

end QOU.PathTower
