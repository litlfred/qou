import QOU.Core.HyperbolicVolume.BorromeanHolonomy
import QOU.Core.HyperbolicVolume.GaussianPoint
import QOU.Transcendental.HyperbolicVolume.Generators.PoincareExtSmulH
import QOU.Transcendental.MassTheory.KnotComplementPoincare.BorromeanFaithful

/-!
# The Borromean block acts freely on `ℍ³`

The representation of the Borromean group from the colouring of the strands is conjugate, by a matrix
of determinant `2`, to the holonomy of the two ideal octahedra (`exists_intertwine`). The second acts
freely on `ℍ³` by Poincaré's theorem (`borromeanHolonomyOver_injective_free`), so the first does.

Archimedean step: T3 borromean_free
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LinkVolume

open MathlibExt.LinkVolumeClass QOU.HyperbolicVolume QOU.FluidDynamics QOU.Core.BorromeanGluing
open QOU.Core.QuaternionPoincare QOU.Archimedean.KnotComplementPoincare Mat2 SLtwo

/-- **The Borromean block acts freely on `ℍ³`**, by the representation of its colouring. -/
theorem borromean_free {ρ : LinkGroup 2 borWord →* SLtwo GaussianInt}
    (hx : ∀ k, ρ (x 2 borWord k) = par (borVec k)) (γ : LinkGroup 2 borWord) (y : H3)
    (hy : smulH (toSL (ρ γ)) y = y) : γ = 1 := by
  obtain ⟨φ, hs, h⟩ := exists_intertwine borHol_of hx
  obtain ⟨b, rfl⟩ := hs γ
  let c : ℂ := ((Real.sqrt 2 : ℝ) : ℂ)⁻¹
  have hc : c * c * 2 = 1 := by
    have h2 : ((Real.sqrt 2 : ℝ) : ℂ) * ((Real.sqrt 2 : ℝ) : ℂ) = 2 := by
      rw [← Complex.ofReal_mul, Real.mul_self_sqrt (by norm_num)]; norm_num
    rw [← mul_inv, h2]; norm_num
  let τ := GaussianInt.toComplex
  let g : SL2 := mkSL (c * τ (e00 octMat)) (c * τ (e01 octMat)) (c * τ (e10 octMat))
      (c * τ (e11 octMat)) (by
    have h1 : τ (e00 octMat) * τ (e11 octMat) - τ (e01 octMat) * τ (e10 octMat) = 2 := by
      rw [← map_mul, ← map_mul, ← map_sub,
        show e00 octMat * e11 octMat - e01 octMat * e10 octMat = 2 by decide, map_ofNat]
    linear_combination c * c * h1 + hc)
  have hg : toSL (borHol b) * g = g * toSL (ρ (φ b)) := by
    have h1 := h b
    have c1 := congrArg (fun m => τ (e00 m)) h1
    have c2 := congrArg (fun m => τ (e01 m)) h1
    have c3 := congrArg (fun m => τ (e10 m)) h1
    have c4 := congrArg (fun m => τ (e11 m)) h1
    simp only [e00_mul, e01_mul, e10_mul, e11_mul, map_add, map_mul] at c1 c2 c3 c4
    refine SL_ext ?_ ?_ ?_ ?_ <;>
      simp only [ent_mul, e00_mul, e01_mul, e10_mul, e11_mul, g, ent_mkSL, e00_ofE, e01_ofE,
        e10_ofE, e11_ofE, toSL, mapSL, MonoidHom.coe_mk, OneHom.coe_mk]
    · linear_combination c * c1
    · linear_combination c * c2
    · linear_combination c * c3
    · linear_combination c * c4
  have h1 : smulH (toSL (borHol b)) (smulH g y) = smulH g y := by
    rw [← smulH_mul, hg, smulH_mul, hy]
  have h2 := poincareExt_smulH (toSL (borHol b)) (smulH g y)
  rw [h1] at h2
  have e : toSL2C (toSL (borHol b)) = borromeanHolonomyOver GaussianInt.toComplex b := by
    refine Subtype.ext (funext fun i => funext fun j => ?_)
    fin_cases i <;> fin_cases j <;> rfl
  rw [e] at h2
  have hb : b = 1 := by
    by_contra hne
    exact (dist_pos.1 (borromeanHolonomyOver_injective_free.2.2 b hne _
      (vecHomeo (smulH g y)).2)) h2
  rw [hb, map_one]

end MathlibExt.LinkVolume
