import QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic.BigFInv

/-!
# `Holomorphic`, step 7 of 10: `continuousAt_omega`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Holomorphic.lean`.

Archimedean step: T1 continuousAt_omega
-/

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)
namespace QOU.Archimedean.BlochRigidity

variable {φ : ℂ → ℝ}
theorem continuousAt_omega (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ) {z : ℂ} (h0 : z ≠ 0)
    (h1 : z ≠ 1) : ContinuousAt (omega φ) z :=
  (differentiableAt_omega hφ h0 h1).continuousAt

end QOU.Archimedean.BlochRigidity
