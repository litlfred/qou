import QOU.Transcendental.BraidKnotOctonion.KohnoBCDLoopParameter
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDVectorMonodromy
import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.TendstoTangle
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDStandardGen

/-!
# The tangle generators of `so(N)` and `sp(N)` at zero coupling

The tangle generator of the KZ monodromy of a vector family tends to the contraction `K_{j,j+1}` of
the family at `s = 1`.

Archimedean step: T1 `tendsto_tangle_kzVec`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD.BMWTensor

open Filter Topology KZHolonomy KZHolonomy.General QOU.MathlibExt.Braid Equiv
open TensorProduct PairExtension RMatrixBraid HeckeTemperleyLieb.YangBaxterBraidAction

/-- **The limit of the tangle generators at zero coupling.** -/
theorem tendsto_tangle_kzVec {N : ℕ} {ε : ℤˣ} {d : ℂˣ → Fin N → ℂˣ} (h : IsVectorFamily ε d)
    (n : ℕ) (j : Fin (n + 1)) :
    Tendsto (fun κ => tangle (zPar κ) (rPar (sgn ℂ ε : ℂ) N κ) (kzVec h n κ (σ j) : Op N n))
      (𝓝[≠] 0) (𝓝 (opA N n (strand (capCup (cupT (d 1)) (capT (d 1))) n j))) := by
  have hB := h.isBrauer (opA N n)
  have hε : (sgn ℂ ε : ℂ) * (sgn ℂ ε : ℂ) = 1 := hB.εε
  have hr₀ : Tendsto (rPar (sgn ℂ ε : ℂ) N) (𝓝[≠] 0) (𝓝 (sgn ℂ ε : ℂ)) := by
    have : Continuous (rPar (sgn ℂ ε : ℂ) N) := by unfold rPar; fun_prop
    have e0 : rPar (sgn ℂ ε : ℂ) N 0 = (sgn ℂ ε : ℂ) := by simp [rPar]
    have a := this.tendsto 0
    rw [e0] at a
    exact a.mono_left nhdsWithin_le_nhds
  have key := tendsto_tangle (hB.brauerRes_fourT (2 : ℂ)⁻¹) (hB.brauerRes_equivariant _) j hr₀
    (Units.ne_zero _)
  have e1 : (sgn ℂ ε : ℂ)⁻¹ • (permIn (opA N n) (adjSwap j) - (2 : ℂ) • brauerRes
      (permIn (opA N n)) ((sgn ℂ ε : ℂ) • opA N n (strand (capCup (cupT (d 1)) (capT (d 1))) n 0))
      (2 : ℂ)⁻¹ j.castSucc j.succ) =
      opA N n (strand (capCup (cupT (d 1)) (capT (d 1))) n j) := by
    have a := ((h.isBMWRep_one n).map (opA N n)).pairOp_adj hε (permIn_adjSwap _) j
    refine (congrArg (fun x => (sgn ℂ ε : ℂ)⁻¹ • (permIn (opA N n) (adjSwap j) -
      (2 : ℂ) • (2 : ℂ)⁻¹ • (permIn (opA N n) (adjSwap j) - x))) a).trans ?_
    rw [smul_smul (2 : ℂ), mul_inv_cancel₀ two_ne_zero, one_smul, sub_sub_cancel, smul_smul,
      inv_mul_cancel₀ (Units.ne_zero _), one_smul]
  rw [e1] at key
  refine key.congr fun κ => ?_
  have hz : zPar κ = Complex.exp (Real.pi * Complex.I * κ) -
      (Complex.exp (Real.pi * Complex.I * κ))⁻¹ := by rw [zPar, qPar, mul_comm κ]
  unfold tangle kzVec
  rw [hz]

end QOU.KohnoBCD.BMWTensor
