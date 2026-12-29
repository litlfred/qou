import QOU.Transcendental.MathlibExt.QAlien.StokesLog.StokesTensor

/-!
# Stokes operators and their logarithms

For two directions `c₀` and `d` the Stokes operator is `S_{c₀}(a)⁻¹ S_d(a)`. It is a unipotent block
triangular operator, so its logarithm is a finite sum.

Archimedean step: T1 stokesLog_mero
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

/-- The logarithm of a Stokes operator is meromorphic in the second direction, and analytic where
the summation is. -/
theorem stokesLog_mero (F : A.E →L[ℂ] A.E) {S : ℂ → A.E →L[ℂ] A.E} {c : ℂ} :
    (MeromorphicAt S c → MeromorphicAt (fun d => A.logOp (stokes F (S d))) c) ∧
      (AnalyticAt ℂ S c → AnalyticAt ℂ (fun d => A.logOp (stokes F (S d))) c) :=
  ⟨fun h => meromorphicAt_logU (meromorphicAt_mul (MeromorphicAt.const _ _) h) _,
    fun h => analyticAt_logU (analyticAt_const.mul h) _⟩

end QModule

end MathlibExt.QAlien
