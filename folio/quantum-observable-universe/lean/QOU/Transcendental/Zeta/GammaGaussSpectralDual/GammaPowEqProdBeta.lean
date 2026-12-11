import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.NumberTheory.JacobiSum.Basic
import MathlibExt.BetaSystem
import MathlibExt.HasseDavenportTwo
import QOU.Core.HasseDavenportProduct

/-!
# `gamma_pow_eq_prod_beta`

One link of `QOU.Transcendental.Zeta.GammaGaussSpectralDual`:
Rohrlich–Lang in spectral-dual form: `Γ` monomials against Gauss monomials.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 gamma_pow_eq_prod_beta
-/

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

/-- **Telescoping on the period side**, as an instance of the abstract Beta system:
`Γ(a)^n = (∏_{k=1}^{n-1} B(a, k a)) · Γ(n a)` for `Re a > 0`. -/
theorem gamma_pow_eq_prod_beta (a : ℂ) (ha : 0 < a.re) (n : ℕ) (hn : 1 ≤ n) :
    Gamma a ^ n = (∏ k ∈ Finset.Ico 1 n, betaIntegral a (k • a)) * Gamma (n • a) := by
  refine pow_eq_prod_mul Gamma a (fun k => betaIntegral a (k • a)) n hn (fun k hk _ => ?_)
  have hk' : 0 < (k • a).re := by
    rw [nsmul_eq_mul, mul_re]; simp only [natCast_re, natCast_im, zero_mul, sub_zero]
    exact mul_pos (by exact_mod_cast hk) ha
  rw [Gamma_mul_Gamma_eq_betaIntegral ha hk', succ_nsmul', mul_comm]

/-! ## Monomials and the two sides -/

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
