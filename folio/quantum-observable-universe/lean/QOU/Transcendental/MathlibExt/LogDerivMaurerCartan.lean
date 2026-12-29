import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-!
# The equation of Maurer and Cartan for the logarithmic derivative

Let `κ` be a map of class `C²` from a real normed space to a normed algebra, with the inverse `κ'`.
Its logarithmic derivative `ϑ(a) k = κ'(a) Dκ(a) k` satisfies
`dϑ(h, k) = -[ϑ h, ϑ k]` (`logDeriv_maurerCartan`).

Archimedean step: T3 `MathlibExt.logDeriv_maurerCartan`
-/

namespace MathlibExt

open Filter Topology

variable {W 𝔸 : Type*} [NormedAddCommGroup W] [NormedSpace ℝ W] [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸]

/-- The logarithmic derivative of `κ`, where `κ'` is the inverse of `κ`. -/
noncomputable def logDeriv (κ κ' : W → 𝔸) (a : W) : W →L[ℝ] 𝔸 :=
  (ContinuousLinearMap.mul ℝ 𝔸 (κ' a)).comp (fderiv ℝ κ a)

/-- **The equation of Maurer and Cartan for the logarithmic derivative.** -/
theorem logDeriv_maurerCartan {κ κ' : W → 𝔸} {a : W} (hκ : ContDiffAt ℝ 2 κ a)
    (hκ' : DifferentiableAt ℝ κ' a) (h1 : ∀ᶠ b in 𝓝 a, κ' b * κ b = 1) (h2 : κ a * κ' a = 1)
    (h k : W) : fderiv ℝ (logDeriv κ κ') a h k - fderiv ℝ (logDeriv κ κ') a k h =
      -(logDeriv κ κ' a h * logDeriv κ κ' a k - logDeriv κ κ' a k * logDeriv κ κ' a h) := by
  have d1 : HasFDerivAt κ (fderiv ℝ κ a) a := (hκ.differentiableAt two_ne_zero).hasFDerivAt
  have d2 : HasFDerivAt (fderiv ℝ κ) (fderiv ℝ (fderiv ℝ κ) a) a :=
    ((hκ.fderiv_right (m := 1) le_rfl).differentiableAt one_ne_zero).hasFDerivAt
  have e1 (h : W) : fderiv ℝ κ' a h = -(κ' a * fderiv ℝ κ a h * κ' a) := by
    have k1 := (hκ'.hasFDerivAt.mul' d1).unique
      ((hasFDerivAt_const (1 : 𝔸) a).congr_of_eventuallyEq h1)
    have k2 : κ' a * fderiv ℝ κ a h + fderiv ℝ κ' a h * κ a = 0 := by
      simpa using DFunLike.congr_fun k1 h
    have k3 := congrArg (· * κ' a) k2
    simp only [add_mul, mul_assoc, h2, mul_one, zero_mul] at k3
    rw [mul_assoc]
    exact eq_neg_of_add_eq_zero_right k3
  have e2 (h k : W) : fderiv ℝ (logDeriv κ κ') a h k =
      κ' a * fderiv ℝ (fderiv ℝ κ) a h k - logDeriv κ κ' a h * logDeriv κ κ' a k := by
    have k1 := ((ContinuousLinearMap.mul ℝ 𝔸).hasFDerivAt.comp a hκ'.hasFDerivAt).clm_comp d2
    have k2 : HasFDerivAt (logDeriv κ κ') _ a := k1
    rw [k2.fderiv]
    simp [logDeriv, e1, sub_eq_add_neg, mul_assoc]
  rw [e2, e2, (hκ.isSymmSndFDerivAt (by simp)).eq h k]
  abel

end MathlibExt
