import QOU.Transcendental.HyperbolicVolume.Cusped.VolumeDegree

/-!
# The volume of a signed ideal triangulation does not depend on the triangulation

Let `M = Γ\H³` be a hyperbolic 3-manifold with cusps, and let `z` be a cycle modulo `Γ` of tetrahedra with vertices at
the cusps, of any orientation and possibly flat or overlapping. If the translates of `z` cover some set of positive
volume once, counted with orientation, then the signed volumes of the tetrahedra of `z` sum to `Vol(M)`. So two such
cycles have the same sum.

Archimedean step: T3 CuspSystem.sum_iVol_eq_volume
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set Filter MeasureTheory QOU.FluidDynamics MathlibExt.OrbitChains

/-- **The signed volumes of an ideal triangulation sum to the volume of the manifold.** -/
theorem CuspSystem.sum_iVol_eq_volume {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3]
    {φ : Γ → SL2} {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hd : ∀ r : ℝ, {γ : Γ | dist basePt (γ • basePt) ≤ r}.Finite)
    {F : Set H3} (hF : IsFundamentalDomain Γ F H3.vol) {z : C ℝ S 4} (hz : d ℝ S 3 z ∈ rel ℝ Γ S 3)
    (h1 : ∃ᶠ y in ae H3.vol, (z.sum fun s a => a * (signedCount Γ pt s y : ℝ)) = 1) :
    (z.sum fun s a => a * iVol (pt ∘ s)) = (H3.vol F).toReal := by
  obtain ⟨c, h2, h3⟩ := h.exists_volume_eq_degree_mul hd hF hz
  obtain ⟨y, h4, h5⟩ := (h1.and_eventually h2).exists
  rw [h3, ← h5, h4, one_mul]

end QOU.HyperbolicVolume
