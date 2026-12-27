import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.EdgeIntShift
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IntegralSimplex

/-!
# The term of a face for another scale of the first label

Multiply the first linear form by `exp m`, and add `m` to its logarithm and to the logarithms of its determinants. The Rogers dilogarithm does not
change, and the term of the face changes by a term of the second vertex minus a term of the third vertex.

Archimedean step: T3 faceTerm_scale
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

universe u v

variable {A : Type u} {A' : Type v}

/-- **The change of the term of a face with the scale of the first label.** -/
theorem faceTerm_scale {x : A → Fin 2 → ℂ} {c : A → A → ℂ} {x' : A' → Fin 2 → ℂ} {c' : A' → A' → ℂ} {B : (Fin 2 → ℝ) → SL2C}
    {l : A → (Fin 2 → ℝ) → ℂ} {l' : A' → (Fin 2 → ℝ) → ℂ} {a b d : A} {a' b' d' : A'} {m : ℂ} (xa : x' a' = Complex.exp m • x a)
    (xb : x' b' = x b) (xd : x' d' = x d) (cab : c' a' b' = c a b + m) (cad : c' a' d' = c a d + m) (cbd : c' b' d' = c b d)
    (la : ∀ r, l' a' r = l a r + m) (lb : l' b' = l b) (ld : l' d' = l d) {V : Set (Fin 2 → ℝ)} (hV : IsOpen V) (hS : corner ℝ 2 ⊆ V)
    (ha : ContDiffOn ℝ 1 (l a) V) (hb : ContDiffOn ℝ 1 (l b) V) :
    faceTerm x' c' B l' a' b' d' = faceTerm x c B l a b d +
      cls (m / 2 * ((l b ![1, 0] - c a b) - (l d ![0, 1] - c a d))) := by
  have la' : l' a' = fun r => l a r + m := funext la
  have h1 : faceInt B (fun r => l a r + m) = faceInt B (l a) := by simp only [faceInt, fderiv_add_const]
  have h2 : edgeInt (fun r => l a r + m) (l b) = edgeInt (l a) (l b) + m * (l b ![0, 1] - l b ![1, 0]) / 2 := by
    have := edgeInt_add_const hV hS ha hb m 0
    simpa using this
  have hz : ∀ e, coneZ x' e a' b' d' = coneZ x e a b d := fun e => by
    simp only [coneZ, coneP, xa, xb, xd, Pi.smul_apply, smul_eq_mul]
    rw [show Complex.exp m * x a 0 * x b 1 - Complex.exp m * x a 1 * x b 0 = Complex.exp m * (x a 0 * x b 1 - x a 1 * x b 0) by ring,
      show Complex.exp m * x a 0 * x d 1 - Complex.exp m * x a 1 * x d 0 = Complex.exp m * (x a 0 * x d 1 - x a 1 * x d 0) by ring,
      mul_left_comm, mul_left_comm (x b 0 * _ + _), mul_div_mul_left _ _ (Complex.exp_ne_zero m)]
  have e : ∀ (x : A → Fin 2 → ℂ) (c : A → A → ℂ) (e : Fin 2 → ℂ) (L : A → ℂ) (a b d : A), coneTerm x c e L a b d =
    rog (coneZ x e a b d, coneA c L a b d, coneB c L a b d) + cls (pairSum c L a b d) := fun _ _ _ _ _ _ _ => rfl
  have h3 : coneA c' (fun i => l' i ![0, 1]) a' b' d' = coneA c (fun i => l i ![0, 1]) a b d := by
    simp only [coneA, cab, cad, lb, ld]; ring
  have h4 : coneB c' (fun i => l' i ![0, 1]) a' b' d' = coneB c (fun i => l i ![0, 1]) a b d := by
    simp only [coneB, cbd, cad, lb, la]; ring
  have e' : ∀ (x : A' → Fin 2 → ℂ) (c : A' → A' → ℂ) (e : Fin 2 → ℂ) (L : A' → ℂ) (a b d : A'), coneTerm x c e L a b d =
    rog (coneZ x e a b d, coneA c L a b d, coneB c L a b d) + cls (pairSum c L a b d) := fun _ _ _ _ _ _ _ => rfl
  rw [faceTerm, faceTerm, la', lb, h1, h2, e, e', hz, h3, h4]
  have h5 : ∀ (u v w t : ℂ) (T : CModPiSq), u + v = w + t → cls u + (T + cls v) = cls w + (T + cls t) := fun u v w t T h => by
    have := congrArg cls h
    rw [map_add, map_add] at this
    linear_combination (norm := abel) this
  rw [add_assoc, add_assoc, ← map_add]
  refine h5 _ _ _ _ _ ?_
  simp only [pairSum, cab, cad, cbd, la, lb, ld]
  ring

end QOU.HyperbolicVolume.Neumann
