import Mathlib.Tactic.Ring
import Mathlib.Data.Fin.VecNotation

/-!
# The brackets of a family of vectors in the plane
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

variable {A R : Type*} [CommRing R]

/-- The determinants of the labels. -/
def labelP (x : A → Fin 2 → R) (a b : A) : R := x a 0 * x b 1 - x a 1 * x b 0

theorem labelP_plucker (x : A → Fin 2 → R) (i j k l : A) : labelP x i j * labelP x k l - labelP x i k * labelP x j l + labelP x i l * labelP x j k = 0 := by
  unfold labelP
  ring

theorem labelP_swap (x : A → Fin 2 → R) (a b : A) : labelP x b a = -labelP x a b := by
  unfold labelP
  ring

end QOU.HyperbolicVolume.Neumann
