import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IntegralSimplex

/-!
# The term of a face is invariant under `SL(2, ℂ)`

Multiply the frame from the left by `g`, and let the linear forms change so that their values change by a common sign. Then the term of the
face does not change.

Archimedean step: T3 faceTerm_left
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

universe u v

variable {A : Type u} {A' : Type v}

/-- **Invariance of the term of a face.** -/
theorem faceTerm_left {x : A → Fin 2 → ℂ} {c : A → A → ℂ} {x' : A' → Fin 2 → ℂ} {c' : A' → A' → ℂ} {B : (Fin 2 → ℝ) → SL2C}
    {l : A → (Fin 2 → ℝ) → ℂ} {l' : A' → (Fin 2 → ℝ) → ℂ} {a b d : A} {a' b' d' : A'} (g : SL2C) {ε : ℂ} (hε : ε ^ 2 = 1)
    (xa : ∀ j, x' a' 0 * g 0 j + x' a' 1 * g 1 j = ε * x a j) (xb : ∀ j, x' b' 0 * g 0 j + x' b' 1 * g 1 j = ε * x b j)
    (xd : ∀ j, x' d' 0 * g 0 j + x' d' 1 * g 1 j = ε * x d j) (cab : c' a' b' = c a b) (cad : c' a' d' = c a d) (cbd : c' b' d' = c b d)
    (la : l' a' = l a) (lb : l' b' = l b) (ld : l' d' = l d) (hB : ∀ᵐ r ∂(volume.restrict (corner ℝ 2)), ∀ i j, DifferentiableAt ℝ (fun q => B q i j) r) :
    faceTerm x' c' (fun r => g * B r) l' a' b' d' = faceTerm x c B l a b d := by
  have hg : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
    have := g.det_coe
    rwa [Matrix.det_fin_two] at this
  have hε0 : ε ≠ 0 := fun h => by simp [h] at hε
  have hmul : ∀ (h : SL2C) i j, (g * h) i j = g i 0 * h 0 j + g i 1 * h 1 j := fun h i j => by
    rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]
  have h1 : faceInt (fun r => g * B r) (l a) = faceInt B (l a) := by
    refine integral_congr_ae (hB.mono fun r hr => ?_)
    have hd : ∀ i j v, fderiv ℝ (fun q => (g * B q) i j) r v = g i 0 * fderiv ℝ (fun q => B q 0 j) r v + g i 1 * fderiv ℝ (fun q => B q 1 j) r v :=
      fun i j v => by
        have e : (fun q => (g * B q) i j) = fun q => g i 0 * B q 0 j + g i 1 * B q 1 j := funext fun q => hmul _ i j
        rw [e, fderiv_fun_add ((hr 0 j).const_mul _) ((hr 1 j).const_mul _), fderiv_const_mul (hr 0 j), fderiv_const_mul (hr 1 j)]
        rfl
    have e : ∀ v, diagAt (fun r => g * B r) r v = diagAt B r v := fun v => by
      simp only [diagAt, formH, hd]
      simp only [hmul]
      linear_combination (B r 1 1 * fderiv ℝ (fun q => B q 0 0) r v - B r 0 1 * fderiv ℝ (fun q => B q 1 0) r v) * hg
    simp only [e]
  have pdet : ∀ {i j : A'} {i₁ j₁ : A}, (∀ k, x' i 0 * g 0 k + x' i 1 * g 1 k = ε * x i₁ k) → (∀ k, x' j 0 * g 0 k + x' j 1 * g 1 k = ε * x j₁ k) →
      x' i 0 * x' j 1 - x' i 1 * x' j 0 = x i₁ 0 * x j₁ 1 - x i₁ 1 * x j₁ 0 := fun {i j i₁ j₁} hi hj => by
    have : ε ^ 2 * (x i₁ 0 * x j₁ 1 - x i₁ 1 * x j₁ 0) = x' i 0 * x' j 1 - x' i 1 * x' j 0 := by
      rw [show ε ^ 2 * (x i₁ 0 * x j₁ 1 - x i₁ 1 * x j₁ 0) = (ε * x i₁ 0) * (ε * x j₁ 1) - (ε * x i₁ 1) * (ε * x j₁ 0) by ring, ← hi, ← hj, ← hi, ← hj]
      linear_combination (x' i 0 * x' j 1 - x' i 1 * x' j 0) * hg
    rw [← this, hε, one_mul]
  have pval : ∀ {i : A'} {i₁ : A}, (∀ k, x' i 0 * g 0 k + x' i 1 * g 1 k = ε * x i₁ k) → ∀ h : SL2C,
      x' i 0 * col (g * h) 0 + x' i 1 * col (g * h) 1 = ε * (x i₁ 0 * col h 0 + x i₁ 1 * col h 1) := fun {i i₁} hi h => by
    show x' i 0 * (g * h) 0 1 + x' i 1 * (g * h) 1 1 = ε * (x i₁ 0 * h 0 1 + x i₁ 1 * h 1 1)
    rw [hmul, hmul]
    linear_combination h 0 1 * hi 0 + h 1 1 * hi 1
  have hz : ∀ h : SL2C, coneZ x' (col (g * h)) a' b' d' = coneZ x (col h) a b d := fun h => by
    simp only [coneZ, coneP, pval xb, pval xd, pdet xa xb, pdet xa xd]
    rw [mul_assoc, mul_assoc, mul_div_mul_left _ _ hε0]
  have e : ∀ (x : A → Fin 2 → ℂ) (c : A → A → ℂ) (e : Fin 2 → ℂ) (L : A → ℂ) (a b d : A), coneTerm x c e L a b d =
    rog (coneZ x e a b d, coneA c L a b d, coneB c L a b d) + cls (pairSum c L a b d) := fun _ _ _ _ _ _ _ => rfl
  have e' : ∀ (x : A' → Fin 2 → ℂ) (c : A' → A' → ℂ) (e : Fin 2 → ℂ) (L : A' → ℂ) (a b d : A'), coneTerm x c e L a b d =
    rog (coneZ x e a b d, coneA c L a b d, coneB c L a b d) + cls (pairSum c L a b d) := fun _ _ _ _ _ _ _ => rfl
  rw [faceTerm, faceTerm, la, lb, h1, e, e', hz]
  simp only [coneA, coneB, pairSum, cab, cad, cbd, la, lb, ld]

end QOU.HyperbolicVolume.Neumann
