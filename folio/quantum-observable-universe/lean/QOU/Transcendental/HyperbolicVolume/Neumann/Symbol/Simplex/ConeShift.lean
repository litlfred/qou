import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.ConeTerm
import QOU.Transcendental.QCalculus.ExtendedBloch.Coherent.RogShift

/-!
# The cone term for other logarithms

The logarithms `L i` of the values `± x i (e)` change by `k i π i`. The change of the cone term is a linear expression in the logarithms, and a
multiple of `½ π²` that depends on the signs.

Archimedean step: T3 coneTerm_shift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open ExtendedBloch

variable {A : Type*}

/-- The logarithms that differ from `L` by multiples of `π i`. -/
noncomputable def shiftLog (k : A → ℤ) (L : A → ℂ) (i : A) : ℂ := L i + k i * (Real.pi * Complex.I)

/-- The data of three labels: honest logarithms of the determinants, and logarithms of the values with the signs `(-1) ^ s i`. -/
structure IsConeLog (x : A → Fin 2 → ℂ) (c : A → A → ℂ) (s : A → ℤ) (e : Fin 2 → ℂ) (L : A → ℂ) (a b d : A) : Prop where
  val_a : Complex.exp (L a - s a * (Real.pi * Complex.I)) = x a 0 * e 0 + x a 1 * e 1
  val_b : Complex.exp (L b - s b * (Real.pi * Complex.I)) = x b 0 * e 0 + x b 1 * e 1
  val_d : Complex.exp (L d - s d * (Real.pi * Complex.I)) = x d 0 * e 0 + x d 1 * e 1
  det_ab : Complex.exp (c a b) = x a 0 * x b 1 - x a 1 * x b 0
  det_ad : Complex.exp (c a d) = x a 0 * x d 1 - x a 1 * x d 0
  det_bd : Complex.exp (c b d) = x b 0 * x d 1 - x b 1 * x d 0

/-- **The change of the cone term.** -/
theorem coneTerm_shift {x : A → Fin 2 → ℂ} {c : A → A → ℂ} {s : A → ℤ} {e : Fin 2 → ℂ} {L : A → ℂ} {a b d : A} (h : IsConeLog x c s e L a b d)
    (k : A → ℤ) : coneTerm x c e (shiftLog k L) a b d = coneTerm x c e L a b d + cls (Real.pi * Complex.I / 2 *
      ((k b - k a) * (L d - L b) + (k d - k b) * (L a - L b) + 2 * c a b * (k b - k a) + 2 * c b d * (k d - k b) - 2 * c a d * (k d - k a)) +
      ((k b - k a) * (s d - s b) + (k d - k b) * (s b - s a)) * Real.pi ^ 2 / 2) := by
  have ne : ∀ {u v : ℂ}, Complex.exp u = v → v ≠ 0 := fun h => h ▸ Complex.exp_ne_zero _
  have nb := ne h.val_b
  have nad := ne h.det_ad
  have hz : coneZ x e a b d ≠ 0 := div_ne_zero (mul_ne_zero (ne h.val_d) (ne h.det_ab)) (mul_ne_zero nb nad)
  have h1 : 1 - coneZ x e a b d = coneP x e none (some a) * coneP x e (some b) (some d) / (coneP x e none (some b) * coneP x e (some a) (some d)) := by
    rw [coneZ, eq_div_iff (mul_ne_zero (show coneP x e none (some b) ≠ 0 from nb) (show coneP x e (some a) (some d) ≠ 0 from nad)), sub_mul,
      div_mul_cancel₀ _ (mul_ne_zero (show coneP x e none (some b) ≠ 0 from nb) (show coneP x e (some a) (some d) ≠ 0 from nad))]
    simp only [coneP]; ring
  have hz1 : 1 - coneZ x e a b d ≠ 0 := by
    rw [h1]; exact div_ne_zero (mul_ne_zero (ne h.val_a) (ne h.det_bd)) (mul_ne_zero nb nad)
  have ea : Complex.exp (coneA c L a b d - (s d - s b : ℤ) * (Real.pi * Complex.I)) = coneZ x e a b d := by
    rw [show coneA c L a b d - (s d - s b : ℤ) * (Real.pi * Complex.I) = (L d - s d * (Real.pi * Complex.I)) + c a b -
      ((L b - s b * (Real.pi * Complex.I)) + c a d) by simp only [coneA]; push_cast; ring, Complex.exp_sub, Complex.exp_add, Complex.exp_add,
      h.val_d, h.det_ab, h.val_b, h.det_ad]; rfl
  have eb : Complex.exp (-(coneB c L a b d - (s b - s a : ℤ) * (Real.pi * Complex.I))) = 1 - coneZ x e a b d := by
    rw [show -(coneB c L a b d - (s b - s a : ℤ) * (Real.pi * Complex.I)) = (L a - s a * (Real.pi * Complex.I)) + c b d -
      ((L b - s b * (Real.pi * Complex.I)) + c a d) by simp only [coneB]; push_cast; ring, Complex.exp_sub, Complex.exp_add, Complex.exp_add,
      h.val_a, h.det_bd, h.val_b, h.det_ad, h1]; rfl
  have key := rog_shift hz hz1 ea eb (k d - k b) (k b - k a)
  have e1 : coneTerm x c e (shiftLog k L) a b d = rog (coneZ x e a b d, coneA c L a b d + (k d - k b : ℤ) * (Real.pi * Complex.I),
      coneB c L a b d + (k b - k a : ℤ) * (Real.pi * Complex.I)) + cls (pairSum c (shiftLog k L) a b d) := by
    have e2 : coneTerm x c e (shiftLog k L) a b d = rog (coneZ x e a b d, coneA c (shiftLog k L) a b d, coneB c (shiftLog k L) a b d) +
      cls (pairSum c (shiftLog k L) a b d) := rfl
    rw [e2]; congr 4
    · simp only [coneA, shiftLog]; push_cast; ring
    · simp only [coneB, shiftLog]; push_cast; ring
  rw [e1, key, show coneTerm x c e L a b d = rog (coneZ x e a b d, coneA c L a b d, coneB c L a b d) + cls (pairSum c L a b d) from rfl,
    add_assoc, add_assoc, ← map_add, ← map_add]
  congr 2
  simp only [coneA, coneB, pairSum, shiftLog]
  push_cast
  ring

end QOU.HyperbolicVolume.Neumann
