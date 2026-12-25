import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Module.Pi
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fintype.Basic

/-!
# Coordinates of a vector with respect to three vectors

Cramer's rule in dimension three, over any commutative ring (`det3_cramer`).

-- Ref: G. Cramer, *Introduction à l'analyse des lignes courbes algébriques*, 1750.
-/

set_option autoImplicit false

namespace QOU.TripleLinking

variable {R : Type*} [CommRing R]

/-- The determinant of three vectors. -/
def det3 (a b c : Fin 3 → R) : R := a 0 * (b 1 * c 2 - b 2 * c 1) + a 1 * (b 2 * c 0 - b 0 * c 2) + a 2 * (b 0 * c 1 - b 1 * c 0)

lemma det3_add (a a' b c : Fin 3 → R) : det3 (a + a') b c = det3 a b c + det3 a' b c := by simp only [det3, Pi.add_apply]; ring

lemma det3_sub (a a' b c : Fin 3 → R) : det3 (a - a') b c = det3 a b c - det3 a' b c := by simp only [det3, Pi.sub_apply]; ring

lemma det3_smul (k : R) (a b c : Fin 3 → R) : det3 (k • a) b c = k * det3 a b c := by simp only [det3, Pi.smul_apply, smul_eq_mul]; ring

lemma det3_left (a b : Fin 3 → R) : det3 a a b = 0 := by simp only [det3]; ring

lemma det3_right (a b : Fin 3 → R) : det3 a b a = 0 := by simp only [det3]; ring

lemma det3_cycle (a b c : Fin 3 → R) : det3 b c a = det3 a b c := by simp only [det3]; ring

/-- **Cramer's rule.** -/
theorem det3_cramer (y a b c : Fin 3 → R) : det3 y b c • a + det3 y c a • b + det3 y a b • c = det3 a b c • y := by
  ext i; fin_cases i <;> simp only [det3, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;> ring

/-- The vector product. -/
def cr (a b : Fin 3 → R) : Fin 3 → R := ![a 1 * b 2 - a 2 * b 1, a 2 * b 0 - a 0 * b 2, a 0 * b 1 - a 1 * b 0]

lemma det3_cr (a b : Fin 3 → R) : det3 a b (cr a b) = cr a b 0 ^ 2 + cr a b 1 ^ 2 + cr a b 2 ^ 2 := by
  have h0 : cr a b 0 = a 1 * b 2 - a 2 * b 1 := rfl
  have h1 : cr a b 1 = a 2 * b 0 - a 0 * b 2 := rfl
  have h2 : cr a b 2 = a 0 * b 1 - a 1 * b 0 := rfl
  simp only [det3, h0, h1, h2]; ring

end QOU.TripleLinking
