import QOU.Transcendental.MathlibExt.StraightSimplex.ConeOpDZero

/-!
# Integration of forms over straight simplices, step 6 of 8: `simplexIntegral_d`

The overview is in `QOU.Transcendental.MathlibExt.StraightSimplex`.

Archimedean step: T3 `SmoothForms.simplexIntegral_d`
-/

namespace MathlibExt.SmoothForms

open Poincare ManifoldForms Set TopologicalSpace MeasureTheory
open scoped Topology ContDiff

variable {E E' F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup F] [NormedSpace ℝ F]
  [CompleteSpace F] {U : Opens E} {V : Opens E'} {n : ℕ}

/-- The value of a form of degree zero at a point. -/
def eval (p : U) : smoothForms F U 0 →ₗ[ℝ] F where
  toFun η := η.1 p ![]
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- The integral of a form over the straight simplex with the given vertices. -/
noncomputable def simplexIntegral (hU : Convex ℝ (U : Set E)) :
    ∀ n, (Fin (n + 1) → U) → smoothForms F U n →ₗ[ℝ] F
  | 0, p => eval (p 0)
  | n + 1, p => simplexIntegral hU n (Fin.tail p) ∘ₗ coneOp hU (p 0)

/-- Stokes' formula for a straight simplex. -/
theorem simplexIntegral_d (hU : Convex ℝ (U : Set E)) (n : ℕ) (p : Fin (n + 2) → U)
    (η : smoothForms F U n) :
    simplexIntegral hU (n + 1) p (d η) =
      ∑ i : Fin (n + 2), (-1 : ℤ) ^ (i : ℕ) • simplexIntegral hU n (i.removeNth p) η := by
  induction n with
  | zero =>
    rw [Fin.sum_univ_two]
    change (coneOp hU (p 0) (d η)).1 (p 1) ![] = _
    rw [coneOp_d_zero hU _ _ (p 1).2]
    simp [simplexIntegral, eval, Fin.removeNth, sub_eq_add_neg]
  | succ n ih =>
    rw [Fin.sum_univ_succ]
    have h : coneOp hU (p 0) (d η) = η - d (coneOp hU (p 0) η) :=
      eq_sub_of_add_eq' (d_coneOp_add hU (p 0) η)
    change simplexIntegral hU (n + 1) (Fin.tail p) (coneOp hU (p 0) (d η)) = _
    rw [h, map_sub, ih, sub_eq_add_neg, ← Finset.sum_neg_distrib]
    refine congrArg₂ (· + ·) (by simp [Fin.removeNth_zero]) (Finset.sum_congr rfl fun i _ => ?_)
    have h₁ : Fin.tail (i.succ.removeNth p) = i.removeNth (Fin.tail p) :=
      funext fun j => congrArg p (Fin.succ_succAbove_succ i j)
    have h₂ : (i.succ.removeNth p : Fin (n + 2) → U) 0 = p 0 := congrArg p (Fin.succ_succAbove_zero i)
    rw [Fin.val_succ, pow_succ, mul_neg_one, neg_smul, simplexIntegral, h₁, h₂]
    rfl

end MathlibExt.SmoothForms
