import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.EdgeIntShift
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.ConeShift
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IntegralSimplex

/-!
# The term of a face for other logarithms

If the logarithms of the three linear forms change by multiples of `π i`, the term of the face changes by a sum over the edges. The term of an
edge depends only on the data of this edge. So in a sum over a closed surface the choice of the logarithms has no effect.

Archimedean step: T3 faceTerm_shift
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {A : Type*}

/-- The data of a face with the vertices `(0, 0)`, `(1, 0)`, `(0, 1)` and the labels `a`, `b`, `d`. -/
structure IsFaceLog (x : A → Fin 2 → ℂ) (c : A → A → ℂ) (s : A → ℤ) (B : (Fin 2 → ℝ) → SL2C) (l : A → (Fin 2 → ℝ) → ℂ) (a b d : A) : Prop where
  cone : IsConeLog x c s (col (B ![0, 1])) (fun i => l i ![0, 1]) a b d
  smooth : ∃ V, IsOpen V ∧ corner ℝ 2 ⊆ V ∧ ContDiffOn ℝ 1 (l a) V ∧ ContDiffOn ℝ 1 (l b) V

/-- The term of the edge from `i` to `j`. The function `v` gives the values of the logarithms at the second end. -/
noncomputable def shiftEdge (c : A → A → ℂ) (s k : A → ℤ) (v : A → ℂ) (i j : A) : CModPiSq :=
  cls (Real.pi * Complex.I / 2 * (2 * c i j * (k j - k i) + k i * v j - k j * v i) + (k i * s j + k j * s i) * Real.pi ^ 2 / 2)

/-- **The change of the term of a face.** -/
theorem faceTerm_shift {x : A → Fin 2 → ℂ} {c : A → A → ℂ} {s : A → ℤ} {B : (Fin 2 → ℝ) → SL2C} {l : A → (Fin 2 → ℝ) → ℂ} {a b d : A}
    (h : IsFaceLog x c s B l a b d) (k : A → ℤ) :
    faceTerm x c B (fun i r => l i r + k i * (Real.pi * Complex.I)) a b d = faceTerm x c B l a b d +
      (shiftEdge c s k (fun i => l i ![0, 1]) b d - shiftEdge c s k (fun i => l i ![0, 1]) a d + shiftEdge c s k (fun i => l i ![1, 0]) a b) := by
  obtain ⟨V, hV, hS, ha, hb⟩ := h.smooth
  have h1 : faceInt B (fun r => l a r + k a * (Real.pi * Complex.I)) = faceInt B (l a) := by simp only [faceInt, fderiv_add_const]
  have h2 := coneTerm_shift h.cone k
  have h3 : coneTerm x c (col (B ![0, 1])) (fun i => l i ![0, 1] + k i * (Real.pi * Complex.I)) a b d = _ := h2
  simp only [faceTerm, h1, edgeInt_add_const hV (fun t ht => hS ⟨fun j => by fin_cases j <;> [exact sub_nonneg.2 ht.2; exact ht.1], by simp [Fin.sum_univ_two]⟩) ha hb, h3, shiftEdge, ← map_add, ← map_sub]
  have h4 : ∀ (u v w : ℂ) (T : CModPiSq), cls u + (T + cls v) = cls w + T + cls (u + v - w) := fun u v w T => by
    rw [map_sub, map_add]; abel
  rw [h4 _ _ (faceInt B (l a) - edgeInt (l a) (l b))]
  congr 1
  refine cls_eq (-(k b * s b)) ?_
  push_cast
  ring

end QOU.HyperbolicVolume.Neumann
