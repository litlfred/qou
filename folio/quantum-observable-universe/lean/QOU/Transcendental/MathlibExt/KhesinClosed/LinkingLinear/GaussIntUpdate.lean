import QOU.Transcendental.MathlibExt.KhesinClosed.LinkingLinear.GaussIntPath

/-!
# Gauss's linking integral under a linear map: `gaussInt_update`

One step towards `gaussInt_linear`; see `LinkingLinear.lean`.

Archimedean step: T2 gaussInt_linear linking integral under linear maps
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

section

variable {a b : ℝ} {γ η : ℝ → E3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η)
  (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t)
include hγ hη hd

/-- One image of a basis vector can be replaced, if the determinant keeps its sign. -/
lemma gaussInt_update (c : Fin 3 → E3) (i : Fin 3) (w : E3)
    (h0 : 0 < LinearMap.det (colMap c) * LinearMap.det (colMap (Function.update c i w))) :
    gaussInt a b (fun s => colMap c (γ s)) (fun s => colMap c (η s)) =
      gaussInt a b (fun s => colMap (Function.update c i w) (γ s))
        (fun s => colMap (Function.update c i w) (η s)) := by
  let A : ℝ → E3 →ₗ[ℝ] E3 := fun τ => colMap (Function.update c i ((1 - τ) • c i + τ • w))
  have h1 := gaussInt_path hγ hη hd (A := A) (by
    simp only [A, colMap_apply]
    have h2 : ∀ j, Continuous fun p : ℝ × E3 =>
        Function.update c i ((1 - p.1) • c i + p.1 • w) j := fun j => by
      rcases eq_or_ne j i with rfl | h
      · simp only [Function.update_self]; fun_prop
      · simp only [Function.update_of_ne h]; exact continuous_const
    have h3 := h2 0
    have h4 := h2 1
    have h5 := h2 2
    fun_prop) fun τ hτ h => by
    simp only [A, det_colMap, AlternatingMap.map_update_add, AlternatingMap.map_update_smul,
      Function.update_eq_self, smul_eq_mul] at h h0
    set x := (Pi.basisFun ℝ (Fin 3)).det c
    set y := (Pi.basisFun ℝ (Fin 3)).det (Function.update c i w)
    have hx : x ≠ 0 := left_ne_zero_of_mul h0.ne'
    have h2 : (1 - τ) * x ^ 2 + τ * (x * y) = 0 := by linear_combination x * h
    have h3 : 0 < x ^ 2 := by positivity
    rcases hτ.1.eq_or_lt with h5 | h5
    · rw [← h5] at h2; linarith
    · nlinarith [mul_pos h5 h0, mul_nonneg (sub_nonneg.2 hτ.2) h3.le]
  have e0 : A 0 = colMap c := by simp [A]
  have e1 : A 1 = colMap (Function.update c i w) := by simp [A]
  rwa [e0, e1] at h1

end

end MathlibExt.KhesinClosed
