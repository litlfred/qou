import QOU.Transcendental.InformationTheory.BraidDensity.ThreeStrands.ExistsOffdiagonalTangentOfMem

/-!
# norm sub mid lt

An element `c + (d - c) P` with a projection `P` is close to the scalar `(c + d) / 2`.

One step of `ThreeStrands.lean`.

Archimedean step: T3 `norm_sub_mid_lt`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

section Braid

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

/-- An element `c + (d - c) P` with a projection `P` is close to the scalar `(c + d) / 2`. -/
theorem norm_sub_mid_lt {n : ℕ} {P : Lev B.toData n} (hPP : P * P = P) (hPs : star P = P) {c d : ℂ}
    (hk1 : ‖d - c‖ < 1) : ‖c • (1 : Lev B.toData n) + (d - c) • P - ((c + d) / 2) • 1‖ < 1 := by
  have e : c • (1 : Lev B.toData n) + (d - c) • P - ((c + d) / 2) • 1 =
      ((d - c) / 2) • ((2 : ℂ) • P - 1) := by module
  rw [e, norm_smul, norm_div]
  have h1 := norm_two_smul_sub_one_le hPP hPs
  calc _ ≤ ‖d - c‖ / ‖(2 : ℂ)‖ * 1 := by gcongr
    _ < 1 := by rw [mul_one, Complex.norm_ofNat]; linarith [norm_nonneg (d - c)]

end Braid

end QOU.PathTower
