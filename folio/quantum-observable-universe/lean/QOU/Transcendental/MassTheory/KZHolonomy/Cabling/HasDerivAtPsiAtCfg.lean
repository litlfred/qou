import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.EventuallyChamber

/-!
# The flat section as a function of the size of the clusters

`ε ↦ psiAt (cfg ε) π` solves `F' = ω(cfg ε)(ζ) F`, whatever `π` is.

Archimedean step: T3 `hasDerivAt_psiAt_cfg`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {N n : ℕ} {b : Fin N → Fin n} {ζ : Fin N → ℝ}
  {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable {P : Equiv.Perm (Fin N) →* A} {Ω : Fin N → Fin N → A}

/-- All `psiAt (cfg ε) π` solve the same linear equation in `ε`. -/
theorem hasDerivAt_psiAt_cfg (hΩ : General.FourT Ω) (hP : General.Equivariant P Ω) (κ : ℂ)
    {e : ℝ} (he : Chamber (cfg b ζ e)) (π : Equiv.Perm (Fin N)) :
    HasDerivAt (fun e : ℝ => psiAt P Ω κ (cfg b ζ e) π)
      (kzFormOf Ω κ (cfg b ζ e) (fun x => (ζ x : ℂ)) * psiAt P Ω κ (cfg b ζ e) π) e := by
  have hflat := (kzFormOf_isFlatOn hΩ κ).mono (kzRegion_subset_injective N)
  have hcfg : HasDerivAt (fun e : ℝ => cfg b ζ e) (fun x => (ζ x : ℂ)) e := hasDerivAt_pi.2 fun x => by
    simpa [cfg] using ((Complex.ofRealCLM.hasDerivAt (x := e)).mul_const (ζ x : ℂ)).const_add
      ((b x : ℕ) : ℂ)
  have hreg : cfg b ζ e ∘ π ∈ kzRegion N :=
    slitRegion_of_strictMono he (fun x => (cfg b ζ e (π x)).im) π
  have hd : HasDerivAt (fun e : ℝ => cfg b ζ e ∘ π) ((fun x => (ζ x : ℂ)) ∘ π) e :=
    hasDerivAt_pi.2 fun x => hasDerivAt_pi.1 hcfg (π x)
  have h1 := (hasFDerivAt_radialTransport (isOpen_kzRegion N) hflat
    (fun s hs => seg_mem_of_starConvex (starConvex_kzRegion N) hreg hs)).comp_hasDerivAt
      e hd
  have hPP : P π * P π⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
  refine (h1.const_mul (P π)).congr_deriv ?_
  simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.flip_apply,
    ContinuousLinearMap.mul_apply']
  rw [kzFormOf_comp_perm hP, psiAt]
  simp only [← mul_assoc, hPP, one_mul]

end KZHolonomy.Cabling
