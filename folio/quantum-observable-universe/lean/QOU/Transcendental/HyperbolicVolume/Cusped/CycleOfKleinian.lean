import QOU.Transcendental.HyperbolicVolume.Cusped.ExistsIntegralCycle
import QOU.Transcendental.HyperbolicVolume.Cusped.QuotientOfKleinian
import QOU.Transcendental.HyperbolicVolume.Cusped.VolNeZero
import QOU.Transcendental.HyperbolicVolume.ThickThin.ExistsCuspSystem

/-!
# A cycle of ideal tetrahedra for every group of finite covolume that is not cocompact

Let a discrete group act freely on `ℍ³` with a fundamental domain of finite volume, and let no compact set meet every orbit. Then the group has cusps, and
an integral cycle of ideal tetrahedra at the cusps whose signed volume is the volume of the fundamental domain. This
volume is positive.

Archimedean step: T3 Kleinian.exists_integral_cycle
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

open MeasureTheory Set Finsupp MathlibExt.StraightDegree MathlibExt.OrbitChains QOU.FluidDynamics

/-- **The cusps and a cycle of ideal tetrahedra** of a hyperbolic manifold of finite volume that is not compact. -/
theorem Kleinian.exists_integral_cycle {Γ : Type} [Group Γ] [Countable Γ] [MulAction Γ H3] {φ : Γ →* SL2} (hK : Kleinian φ)
    (act : ∀ γ y, smulH (φ γ) y = γ • y) {F : Set H3} (hF : IsFundamentalDomain Γ F H3.vol) (hvol : H3.vol F ≠ ⊤)
    (hnc : ∀ A : Set H3, IsCompact A → ∃ y, ∀ γ : Γ, γ • y ∉ A) :
    H3.vol F ≠ 0 ∧ ∃ (S : Type) (_ : MulAction Γ S) (pt : S → Option ℂ) (κ : S → ℝ), CuspSystem φ pt κ ∧ ∃ z : C ℤ S 4, d ℤ S 3 z ∈ rel ℤ Γ S 3 ∧
      linearCombination ℤ (fun s : Fin 4 → S => iVol (pt ∘ s)) z = (H3.vol F).toReal := by
  have hfree' : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1 := fun γ y e => hK.free γ y ((act γ y).trans e)
  obtain ⟨M, i1, i2, i3, i4, p, μ, T, hc, hs, hp, hμ, ⟨hT, hTD, hTu⟩, hB⟩ := hK.exists_quotient act hF
  have hμD : μ univ = H3.vol F := by
    have := (hB univ MeasurableSet.univ fun _ _ => Iff.rfl).2.2
    rwa [image_univ, hs.range_eq, inter_univ] at this
  -- the cusps
  obtain ⟨S, i, pt, κ, h⟩ := hK.exists_cuspSystem act hT (hTD ▸ hvol) hTu
  haveI : Nonempty S := by
    by_contra hne
    obtain ⟨A, hA, hy⟩ := h.thick
    obtain ⟨y, hyA⟩ := hnc A hA
    obtain ⟨γ, hγ⟩ := hy y fun c => (hne ⟨c⟩).elim
    exact hyA γ hγ
  obtain ⟨z, hz, hzv, -⟩ := h.exists_integral_cycle hfree' hc hs hp hμ
  refine ⟨fun h1 => ?_, S, i, pt, κ, h, z, hz, by rw [hzv, hμD]⟩
  have h2 : H3.vol univ = 0 := measure_mono_null (t := ⋃ γ : Γ, {y | γ • y ∈ T}) (fun y _ => mem_iUnion.2 (hTu y)) (measure_iUnion_null fun γ => by
    rw [← h1, ← hTD, ← (Hyperbolic.sym (φ γ)).1.measure_preimage hT.nullMeasurableSet]
    exact congrArg _ (Set.ext fun y => by
      show γ • y ∈ T ↔ smulH (φ γ) y ∈ T
      rw [act]))
  exact vol_ne_zero (Measure.measure_univ_eq_zero.1 h2)

end QOU.HyperbolicVolume
