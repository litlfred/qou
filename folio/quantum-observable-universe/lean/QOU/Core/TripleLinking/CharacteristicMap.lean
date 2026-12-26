import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# The characteristic map of three points of the 3-sphere: algebra over a commutative ring

For three points `x, y, z` of `S³ ⊂ ℍ = ℝ⁴` DeTurck, Gluck, Komendarczyk, Melvin, Shonkwiler and
Vela-Vick define `F(x, y, z) ∈ ℝ³` with the components `ix·y + iy·z + iz·x` and likewise for `j` and
`k`. This file holds the polynomial identities behind their first computation. All of them hold over
every commutative ring.

* `charF_cyc`, `charF_swap`: `F` is invariant under cyclic permutations and changes sign under
  transpositions.
* `charF_dot_self`: `|F(x, y, z)|²` is the Gram determinant of `y - x` and `z - x`, that is, four
  times the squared area of the triangle `x y z`.
* `rot_det`, `rot_dot`: the map `ρ_x(v) = -x v x̄` of the imaginary quaternions has
  determinant `-|x|⁶` and multiplies inner products by `|x|⁴`.
* `charF_eq`: if `|x|² = 1`, and `A`, `B` are the imaginary parts of `-x̄ y` and `-x̄ z`, then
  `F(x, y, z) = ρ_x((1 - x·z) A - (1 - x·y) B - A × B)`.
* `linear_trace`: the identity that makes a divergence-free field a closed 2-form.

-- Ref: [dgkmsv2009] D. DeTurck, H. Gluck, R. Komendarczyk, P. Melvin, C. Shonkwiler, D. S. Vela-Vick,
--   *Triple linking numbers, ambiguous Hopf invariants and integral formulas for three-component links*, §2.
-/

set_option autoImplicit false

namespace QOU.TripleLinking

variable {R : Type*} [CommRing R]

local infixl:74 " ⨯₃ " => crossProduct
local infixl:72 " ⬝₃ " => dotProduct

/-- The inner product of `R⁴`. -/
def dotF (x y : Fin 4 → R) : R := x 0 * y 0 + x 1 * y 1 + x 2 * y 2 + x 3 * y 3

/-- The map `F` with the components `ix·y + iy·z + iz·x`, `jx·y + jy·z + jz·x`, `kx·y + ky·z + kz·x`. -/
def charF (x y z : Fin 4 → R) : Fin 3 → R :=
  ![dotF ![-x 1, x 0, -x 3, x 2] y + dotF ![-y 1, y 0, -y 3, y 2] z + dotF ![-z 1, z 0, -z 3, z 2] x,
    dotF ![-x 2, x 3, x 0, -x 1] y + dotF ![-y 2, y 3, y 0, -y 1] z + dotF ![-z 2, z 3, z 0, -z 1] x,
    dotF ![-x 3, -x 2, x 1, x 0] y + dotF ![-y 3, -y 2, y 1, y 0] z + dotF ![-z 3, -z 2, z 1, z 0] x]

/-- The imaginary part of `-x̄ y`. -/
def imL (x y : Fin 4 → R) : Fin 3 → R :=
  ![x 1 * y 0 - x 0 * y 1 - x 3 * y 2 + x 2 * y 3, x 2 * y 0 + x 3 * y 1 - x 0 * y 2 - x 1 * y 3,
    x 3 * y 0 - x 2 * y 1 + x 1 * y 2 - x 0 * y 3]

/-- The map `v ↦ -x v x̄` of the imaginary quaternions. -/
def rot (x : Fin 4 → R) (v : Fin 3 → R) : Fin 3 → R :=
  ![-((x 0 ^ 2 + x 1 ^ 2 - x 2 ^ 2 - x 3 ^ 2) * v 0 + 2 * (x 1 * x 2 - x 0 * x 3) * v 1 + 2 * (x 1 * x 3 + x 0 * x 2) * v 2),
    -(2 * (x 1 * x 2 + x 0 * x 3) * v 0 + (x 0 ^ 2 - x 1 ^ 2 + x 2 ^ 2 - x 3 ^ 2) * v 1 + 2 * (x 2 * x 3 - x 0 * x 1) * v 2),
    -(2 * (x 1 * x 3 - x 0 * x 2) * v 0 + 2 * (x 2 * x 3 + x 0 * x 1) * v 1 + (x 0 ^ 2 - x 1 ^ 2 - x 2 ^ 2 + x 3 ^ 2) * v 2)]

lemma rot_add (x : Fin 4 → R) (u v : Fin 3 → R) : rot x (u + v) = rot x u + rot x v := by
  ext i; fin_cases i <;> simp [rot] <;> ring

lemma rot_smul (x : Fin 4 → R) (c : R) (v : Fin 3 → R) : rot x (c • v) = c • rot x v := by
  ext i; fin_cases i <;> simp [rot] <;> ring

theorem charF_cyc (x y z : Fin 4 → R) : charF y z x = charF x y z := by
  ext i; fin_cases i <;> simp [charF, dotF] <;> ring

theorem charF_swap (x y z : Fin 4 → R) : charF y x z = -charF x y z := by
  ext i; fin_cases i <;> simp [charF, dotF] <;> ring

theorem charF_dot_self (x y z : Fin 4 → R) : charF x y z ⬝₃ charF x y z =
    dotF (y - x) (y - x) * dotF (z - x) (z - x) - dotF (y - x) (z - x) ^ 2 := by
  simp [charF, dotF, dotProduct, Fin.sum_univ_three]; ring

theorem rot_dot (x : Fin 4 → R) (u v : Fin 3 → R) : rot x u ⬝₃ rot x v = dotF x x ^ 2 * (u ⬝₃ v) := by
  simp [rot, dotF, dotProduct, Fin.sum_univ_three]; ring

theorem rot_det (x : Fin 4 → R) (u v w : Fin 3 → R) :
    rot x u ⬝₃ (rot x v ⨯₃ rot x w) = -dotF x x ^ 3 * (u ⬝₃ (v ⨯₃ w)) := by
  simp [rot, dotF, dotProduct, crossProduct, Fin.sum_univ_three]; ring

/-- The components `ix·y`, `jx·y`, `kx·y`. -/
def dotI (x y : Fin 4 → R) : Fin 3 → R :=
  ![dotF ![-x 1, x 0, -x 3, x 2] y, dotF ![-x 2, x 3, x 0, -x 1] y, dotF ![-x 3, -x 2, x 1, x 0] y]

lemma charF_eq_dotI (x y z : Fin 4 → R) : charF x y z = dotI x y + dotI y z + dotI z x := by
  ext i; fin_cases i <;> rfl

lemma dotI_swap (x y : Fin 4 → R) : dotI y x = -dotI x y := by
  ext i; fin_cases i <;> simp [dotI, dotF] <;> ring

lemma rot_imL (x y : Fin 4 → R) : rot x (imL x y) = dotF x x • dotI x y := by
  ext i; fin_cases i <;> simp [rot, imL, dotI, dotF] <;> ring

lemma rot_imL_mul (x y z : Fin 4 → R) :
    rot x (dotF x y • imL x z - dotF x z • imL x y - imL x y ⨯₃ imL x z) = dotF x x ^ 2 • dotI y z := by
  ext i; fin_cases i <;> simp [rot, imL, dotI, dotF, crossProduct] <;> ring

theorem charF_eq {x : Fin 4 → R} (hx : dotF x x = 1) (y z : Fin 4 → R) : charF x y z =
    rot x ((1 - dotF x z) • imL x y - (1 - dotF x y) • imL x z - imL x y ⨯₃ imL x z) := by
  have e : (1 - dotF x z) • imL x y - (1 - dotF x y) • imL x z - imL x y ⨯₃ imL x z =
      imL x y + (-1 : R) • imL x z +
        (dotF x y • imL x z - dotF x z • imL x y - imL x y ⨯₃ imL x z) := by module
  rw [e, rot_add, rot_add, rot_smul, rot_imL, rot_imL, rot_imL_mul, hx, charF_eq_dotI, dotI_swap x z]
  module

theorem linear_trace (a : Fin 3 → Fin 3 → R) (u v w : Fin 3 → R) :
    (fun i => a i ⬝₃ w) ⬝₃ (u ⨯₃ v) + (fun i => a i ⬝₃ u) ⬝₃ (v ⨯₃ w) + (fun i => a i ⬝₃ v) ⬝₃ (w ⨯₃ u) =
      (a 0 0 + a 1 1 + a 2 2) * (w ⬝₃ (u ⨯₃ v)) := by
  simp [dotProduct, crossProduct, Fin.sum_univ_three]; ring

end QOU.TripleLinking
