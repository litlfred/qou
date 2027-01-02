import QOU.Transcendental.MathlibExt.StokesLie.Germ.HoloAtTransport

/-!
# Germs of solutions extend to the full preimage of the horizon: `Solves.exists_extension`

A step of `Germ`.

Archimedean step: T2 Solves.exists_extension
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- **A germ of a solution on the sector `U` extends to the full preimage of its horizon.** -/
theorem Solves.exists_extension {q : ℂˣ} {U : Set ℂˣ} (hU : Inv q U) (hUo : IsOpen U) {d : ℤ}
    {B : E ≃L[ℂ] E} {X : ℂˣ → E} (hX : HoloOn U X) (h : Solves q U d B.toLinearEquiv X) :
    ∃ g : ℂˣ → E, Solves q (sat q U) d B.toLinearEquiv g ∧ HoloOn (sat q U) g ∧ Set.EqOn g X U ∧
      ∀ z m, back q m z ∈ U → g z = transport q d B.toLinearEquiv X m z := by
  have h0 : ∀ z, ∃ e : E, ∀ m, back q m z ∈ U → e = transport q d B.toLinearEquiv X m z := by
    intro z
    by_cases hz : ∃ m, back q m z ∈ U
    · obtain ⟨m, hm⟩ := hz
      refine ⟨transport q d B.toLinearEquiv X m z, fun k hk => ?_⟩
      rw [← (h.transport_eq hU hm (le_max_left m k)).2, (h.transport_eq hU hk (le_max_right m k)).2]
    · exact ⟨0, fun m hm => (hz ⟨m, hm⟩).elim⟩
  choose g hg using h0
  refine ⟨g, ?_, ?_, ?_, hg⟩
  · rintro z ⟨m, hm⟩ -
    rw [hg z m hm, hg (q * z) (m + 1) (by rwa [back_succ_mul]), transport_succ_mul]
  · rintro z ⟨m, hm⟩
    obtain ⟨Y, h1, h2⟩ := holoAt_transport q d B hX m hm
    refine ⟨Y, h1, ?_⟩
    filter_upwards [h2, (continuous_back q m).continuousAt.eventually (hUo.mem_nhds hm)]
      with w hw hwU
    rw [hg w m hwU, hw]
  · intro z hz
    rw [hg z 0 (by rwa [back_zero])]
    simp only [transport, spiralUnit, back_zero, Finset.range_zero, Finset.prod_empty, one_zpow,
      Units.val_one, one_smul, pow_zero]
    rfl

end MathlibExt.StokesLie
