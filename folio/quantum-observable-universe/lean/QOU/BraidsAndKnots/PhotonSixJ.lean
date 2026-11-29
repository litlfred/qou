import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# The 2 → 2 photon recoupling matrix on the channels `{0, 2, 4}`

Item (a) of bean `qou-g2ph` (options doc §6). Four colour-2 (spin-1) legs recouple through the
`s`-channel `i ∈ {0, 2, 4}` or the `t`-channel `k ∈ {0, 2, 4}`. With loop parameter `d`
(`d = q + q⁻¹ = [2]` with QOU's Hecke `q`, skill `qou-notation` §7a; the Kauffman loop value
`−A² − A⁻²` is `−d` at `q = A²`, and every entry of `F` is even in `d`, so the sign does not
matter) and quantum dimensions `Δ₂ = d² − 1`, `Δ₄ = d⁴ − 3d² + 1`, the unitary
recoupling matrix `U` has entries with square roots of `Δ₂, Δ₄`. Its conjugate
`F = D^{1/2} U D^{−1/2}` (`D = diag(1, Δ₂, Δ₄)`) is rational in `d`:

    F = [[1/Δ₂,      1/Δ₂,              1/Δ₂           ],
         [1,          (d²−3)/(d²−2),    −1/(d²−2)       ],
         [Δ₄/Δ₂,     −Δ₄/(Δ₂(d²−2)),    1/(Δ₂(d²−2))   ]]

`F_sq`: `F · F = 1` over any field where `Δ₂ ≠ 0` and `d² − 2 ≠ 0`. This is the recoupling
involution, and it holds with no square root. The entries agree with the exact quantum Racah
`6j`-symbols at `q = 3/2` and `q = 5/4` (computed, not proved here). At `q = 1` (`d = 2`) they
are the classical values `U₂₂ = 1/2`, `U₄₄ = 1/6`. `F_twentytwo_zero`: the spin-1 self-exchange
entry vanishes exactly at `d² = 3`. The physical reading (γγ channels) is speculative and
stays out of this file.
-/

namespace QOU.QTetrahedron.PhotonSixJ

variable {K : Type*} [Field K]

/-- The rational recoupling matrix on the channels `{0, 2, 4}`. -/
def F (d : K) : Matrix (Fin 3) (Fin 3) K :=
  let D2 := d ^ 2 - 1; let D4 := d ^ 4 - 3 * d ^ 2 + 1; let e := d ^ 2 - 2
  !![1 / D2, 1 / D2, 1 / D2;
     1, (d ^ 2 - 3) / e, -1 / e;
     D4 / D2, -D4 / (D2 * e), 1 / (D2 * e)]

/-- **The recoupling matrix is an involution.** -/
theorem F_sq (d : K) (h1 : d ^ 2 - 1 ≠ 0) (h2 : d ^ 2 - 2 ≠ 0) : F d * F d = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [F, Matrix.mul_apply, Fin.sum_univ_three, Matrix.one_apply] <;>
    field_simp <;> ring

/-- **The spin-1 self-exchange channel vanishes exactly at `d² = 3`.** -/
theorem F_twentytwo_zero (d : K) (h2 : d ^ 2 - 2 ≠ 0) : F d 1 1 = 0 ↔ d ^ 2 = 3 := by
  show (d ^ 2 - 3) / (d ^ 2 - 2) = 0 ↔ d ^ 2 = 3
  rw [div_eq_zero_iff, sub_eq_zero]
  simp [h2]

end QOU.QTetrahedron.PhotonSixJ
