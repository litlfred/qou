import QOU.Transcendental.HyperbolicVolume.ThickThin.ExistsCusps
import QOU.Transcendental.HyperbolicVolume.ThickThin.Loxodromic
import QOU.Transcendental.HyperbolicVolume.ThickThin.ThickCompact

/-!
# A discrete group of finite covolume has a system of cusps

Let `Γ` act on `H³` through a homomorphism to `SL₂(ℂ)`, freely and discretely, and let a set of finite volume meet
every orbit. Then there are disjoint horoballs, permuted by `Γ`, such that the points outside all of them lie in the
translates of one compact set. This is the decomposition into a thick part and a thin part, for finite covolume.

Archimedean step: T3 Kleinian.exists_cuspSystem
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Finite covolume gives a system of cusps.** -/
theorem Kleinian.exists_cuspSystem {Γ : Type} [Group Γ] [MulAction Γ H3] {φ : Γ →* SL2} (h : Kleinian φ)
    (act : ∀ γ y, smulH (φ γ) y = γ • y) {F : Set H3} (hF : MeasurableSet F) (hFt : H3.vol F ≠ ⊤)
    (hcov : ∀ y, ∃ γ : Γ, γ • y ∈ F) :
    ∃ (S : Type) (_ : MulAction Γ S) (pt : S → Option ℂ) (κ : S → ℝ), CuspSystem φ pt κ := by
  obtain ⟨S, i, pt, κ, hpos, hequi, hdisj, hpar⟩ := h.exists_cusps
  obtain ⟨A, hA, hthick⟩ := h.exists_isCompact_thick hF hFt
    (fun y => by obtain ⟨γ, hγ⟩ := hcov y; exact ⟨γ, by rwa [act]⟩) (δ := 1 / 100) (by norm_num)
  obtain ⟨D, hD⟩ := h.exists_thick_near hA.isBounded le_rfl hthick
  refine ⟨S, i, pt, κ, act, hpos, hequi, hdisj, Metric.cthickening D A, hA.cthickening, fun y hy => ?_⟩
  obtain ⟨y', hd, hy'⟩ := hD y fun γ htr h1 => (by norm_num : (1 : ℝ) / 100 ≤ 1).trans (hpar y hy γ htr h1)
  obtain ⟨γ, hγ⟩ := hthick y' hy'
  refine ⟨γ, Metric.mem_cthickening_of_dist_le _ _ _ _ hγ ?_⟩
  rwa [← act, dist_smulH]

end QOU.HyperbolicVolume
