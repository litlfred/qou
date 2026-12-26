import QOU.Transcendental.MathlibExt.ScaledGroup.ActScalarUnitZpow

/-!
# A discrete group of units together with the powers of a homothety, step 7 of 8: `toFun_scaled`

The overview is in `QOU.Transcendental.MathlibExt.ScaledGroup`.

Archimedean step: T3 `HermitianSquares.HomogeneousFunction.toFun_scaled`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A] {Γ : Type} [Group Γ] (f : Γ →* Aˣ)

namespace HomogeneousFunction

variable {f} (N : HomogeneousFunction A) (hN : ∀ γ, N.toFun ((action A).act (f γ) 1) = 1)
include hN

theorem toFun_scaled (γ : Γ) (k : ℤ) {y : Herm A} (hy : y ∈ cone A) :
    N.toFun ((action A).act (f γ * scalarUnit 2 two_pos ^ k) y) = 2 ^ k * N.toFun y := by
  have h₁ := smul_mem_cone (zpow_pos (two_pos (α := ℝ)) k) hy
  rw [(action A).mul_act _ _ _ hy, act_scalarUnit_zpow two_pos k hy, N.act _ _ h₁, hN, one_mul,
    N.smul (zpow_pos two_pos k) hy]

end HomogeneousFunction

end MathlibExt.HermitianSquares
