import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Normed.Ring.InfiniteSum
import Mathlib.Topology.Algebra.InfiniteSum.Constructions
import QOU.Transcendental.MassTheory.QWalkBesselAlgebra
import QOU.Core.QWalkKernelFactor

/-!
# `QWalkHeatKernel`, step 1 of 8: `hasSum_exp_mul_exp`

Split from `QOU.Transcendental.MassTheory.QWalkHeatKernel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QWalkHeatKernel.lean`.

Archimedean step: T2 hasSum_exp_mul_exp
-/

set_option autoImplicit false

open scoped Nat

namespace QOU.Transcendental.MassTheory.QWalkHeatKernel

/-! ## The Bessel series -/

/-- The modified Bessel function in the `2t` normalisation:
`I_n(2t) = Σ_k t^{2k+n} / (k! (k+n)!)`. -/
noncomputable def besselI (n : ℕ) (t : ℝ) : ℝ := ∑' k, besselTerm n t k

/-- The exact q-walk kernel `P_t(n) = e^{−[2]_q t} qⁿ I_{|n|}(2t)`. -/
noncomputable def qWalkKernel (q t : ℝ) (n : ℤ) : ℝ :=
  Real.exp (-(qTwo q * t)) * q ^ n * besselI n.natAbs t

/-- The flat kernel (`q = 1`): `P_t^{flat}(n) = e^{−2t} I_{|n|}(2t)`. -/
noncomputable def flatKernel (t : ℝ) (n : ℤ) : ℝ := qWalkKernel 1 t n

/-! ## Regrouping `ℕ × ℕ` along diagonals -/

/-- `(j, k) ↦ (j − k, min j k)`, with inverse `(n, m) ↦ (m + n⁺, m + n⁻)`. -/
def diagEquiv : ℕ × ℕ ≃ ℤ × ℕ where
  toFun p := ((p.1 : ℤ) - p.2, min p.1 p.2)
  invFun p := (p.2 + p.1.toNat, p.2 + (-p.1).toNat)
  left_inv p := by
    obtain ⟨j, k⟩ := p
    simp only [Prod.mk.injEq]
    constructor <;> omega
  right_inv p := by
    obtain ⟨n, m⟩ := p
    simp only [Prod.mk.injEq]
    constructor <;> omega

/-- The product of two exponential series. -/
theorem hasSum_exp_mul_exp (a b : ℝ) :
    HasSum (fun p : ℕ × ℕ => a ^ p.1 / (p.1 ! : ℝ) * (b ^ p.2 / (p.2 ! : ℝ)))
      (Real.exp a * Real.exp b) := by
  have hn : ∀ x : ℝ, Summable (fun n : ℕ => ‖x ^ n / (n ! : ℝ)‖) := fun x => by
    have := Real.summable_pow_div_factorial |x|
    refine this.congr fun n => ?_
    rw [Real.norm_eq_abs, abs_div, abs_pow, Nat.abs_cast]
  have hs := summable_mul_of_summable_norm (hn a) (hn b)
  have he : ∀ x : ℝ, Real.exp x = ∑' n : ℕ, x ^ n / (n ! : ℝ) := fun x => by
    rw [Real.exp_eq_exp_ℝ]
    exact (NormedSpace.expSeries_div_hasSum_exp ℝ x).tsum_eq.symm
  rw [he a, he b, tsum_mul_tsum_of_summable_norm (hn a) (hn b)]
  exact hs.hasSum

end QOU.Transcendental.MassTheory.QWalkHeatKernel
