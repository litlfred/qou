import QOU.BringsSurface.BringPermutohedronTriangulationAndHeckeGraph
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.Fintype.Perm

/-!
# `S₅` and the binary icosahedral group are different extensions of `A₅`

`Aut⁺(Bring) ≅ S₅` and the binary icosahedral group `2I ≅ SL(2, 𝔽₅)` both have order `120`, and
both contain or cover the icosahedral rotation group `A₅`. They are not isomorphic. `S₅` has `25`
involutions (`s5_involutions`: 10 transpositions and 15 double transpositions). `SL(2, 𝔽₅)` has
exactly one, `−1` (`sl25_involutions`), so its `ℤ/2` is central and the extension is not split.
`SL(2, 𝔽₅)` is written here as integer 4-tuples `(a, b, c, d)` with entries below 5 and
`ad − bc ≡ 1 (mod 5)` (`sl25_card`: 120 of them).

This bears on any identification of Bring's `S₅` with the `120` unit quaternions of `2I` (the
vertices of the 600-cell): the two groups have the same order, but they are not the same group.
-/

namespace QOU.Brings.IcosahedralExtensions

open Equiv

set_option maxRecDepth 100000

/-- **`S₅` has 25 involutions.** -/
theorem s5_involutions :
    (Finset.univ.filter fun g : Perm (Fin 5) => g * g = 1 ∧ g ≠ 1).card = 25 := by
  decide +kernel

/-- The 4-tuples over `𝔽₅` with determinant `1`. -/
def sl25 : List (ℕ × ℕ × ℕ × ℕ) :=
  ((List.range 5).flatMap fun a => (List.range 5).flatMap fun b =>
    (List.range 5).flatMap fun c => (List.range 5).map fun d => (a, b, c, d)).filter
      fun m => (m.1 * m.2.2.2 + 4 * (m.2.1 * m.2.2.1)) % 5 = 1

/-- The square of a 2×2 matrix over `𝔽₅`. -/
def sq5 (m : ℕ × ℕ × ℕ × ℕ) : ℕ × ℕ × ℕ × ℕ :=
  let (a, b, c, d) := m
  ((a * a + b * c) % 5, (a * b + b * d) % 5, (c * a + d * c) % 5, (c * b + d * d) % 5)

/-- **`|SL(2, 𝔽₅)| = 120`.** -/
theorem sl25_card : sl25.length = 120 := by decide +kernel

/-- **`SL(2, 𝔽₅)` has exactly one involution**, `−1 = (4, 0, 0, 4)`. -/
theorem sl25_involutions :
    sl25.filter (fun m => sq5 m = (1, 0, 0, 1) ∧ m ≠ (1, 0, 0, 1)) = [(4, 0, 0, 4)] := by
  decide +kernel

end QOU.Brings.IcosahedralExtensions
