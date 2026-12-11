import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.Ring

/-!
# M_tower front F3c — splay defect of the colour-tower mass (`[CommRing R]` / `[Field K]`)

Algebraic core (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SplayDefect.lean`
(bean `qou-splp` item (A), epic `qou-mfx2`).

For any multiplicative-to-additive homomorphism `L : G → R` (`L (a * b) = L a + L b`)
into `[CommRing R]`:
* `map_extensive`: `h * L (a * b) = h * L a + h * L b`.
* `f_extensive_coord_gen`: if `E u = x` then `h * L (E u) = h * L x`.
* `splay_defect_mul`: `h * L (E (a * b)) - h * L (E a) - h * L (E b) = h * (L (E (a * b)) - L (E a * E b))`.
* `splay_defect_div` (`[CommGroupWithZero G]`): when `L (x / y) = L x - L y`,
  `h * L (E (a * b)) - h * L (E a) - h * L (E b) = h * L (E (a * b) / (E a * E b))`.

The cut forms of the `log` instantiation (`log (ab) = log a + log b`, the splay defect) are
`logCut_mulPos` and `logCut_mulPos3` in `QOU/Core/LogCutMulPos.lean`.
No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.MTowerF3c

theorem map_extensive {G R : Type*} [Mul G] [CommRing R]
    (L : G → R) {a b : G} (hL : L (a * b) = L a + L b) (h : R) :
    h * L (a * b) = h * L a + h * L b := by
  rw [hL]
  ring

theorem f_extensive_coord_gen {α β R : Type*} [CommRing R]
    (L : β → R) (E : α → β) (h : R) (u : α) (x : β) (hu : E u = x) :
    h * L (E u) = h * L x := by
  rw [hu]

theorem splay_defect_mul {G R : Type*} [Mul G] [CommRing R]
    (L : G → R) (E : G → G) (h : R) (a b : G)
    (hL : L (E a * E b) = L (E a) + L (E b)) :
    h * L (E (a * b)) - h * L (E a) - h * L (E b) =
      h * (L (E (a * b)) - L (E a * E b)) := by
  rw [hL]
  ring

theorem splay_defect_div {K R : Type*} [DivisionCommMonoid K] [CommRing R]
    (L : K → R) (E : K → K) (h : R) (a b : K)
    (hL_mul : L (E a * E b) = L (E a) + L (E b))
    (hL_div : L (E (a * b) / (E a * E b)) = L (E (a * b)) - L (E a * E b)) :
    h * L (E (a * b)) - h * L (E a) - h * L (E b) =
      h * L (E (a * b) / (E a * E b)) := by
  rw [hL_div, hL_mul]
  ring

end QOU.MTowerF3c
