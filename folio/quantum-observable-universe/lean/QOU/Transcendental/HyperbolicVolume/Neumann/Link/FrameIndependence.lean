import QOU.Transcendental.HyperbolicVolume.Neumann.CuspConst
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameCusp
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDomain
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.FrameSection
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PairAny

/-!
# The complex volume does not depend on the frame field

Two special singular frame fields on a hyperbolic manifold `ℍ³/Γ` of finite volume give the same complex volume modulo `π² i`. If the
integral of one of them converges, so does that of the other.

Archimedean step: T3 FrameField.exists_sub_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **Independence of the frame field and of the fundamental domain.** -/
theorem FrameField.exists_sub_eq {Γ : Subgroup SL2C} [Countable Γ] (hfree : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, mobiusSMul γ p = p → γ = 1)
    {S S' : FrameField Γ} {κ κ' : (Fin 3 → ℝ) → ℂ} (hκ : S.IsDensity κ) (hκ' : S'.IsDensity κ') {D D' : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (hD' : D' ⊆ upperHalfSpace) (h : IsFundamentalDomain Γ D hypVolume) (h' : IsFundamentalDomain Γ D' hypVolume) (hvol : hypVolume D ≠ ⊤)
    (hi : IntegrableOn κ D) : IntegrableOn κ' D' ∧ ∃ n : ℤ, (Complex.I * (∫ p in D, κ p) - Real.pi / 2 * ∑ j, (S.curve j).torsion) -
      (Complex.I * (∫ p in D', κ' p) - Real.pi / 2 * ∑ j, (S'.curve j).torsion) = n * (Real.pi ^ 2 * Complex.I) := by
  have hfree' : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1 := fun γ p hp e => Subtype.ext (hfree γ γ.2 p hp e)
  obtain ⟨R, r1, r2, r3⟩ := S.exists_turnSection
  obtain ⟨R', r1', r2', r3'⟩ := S'.exists_turnSection
  have hl : ∀ (S : FrameField Γ) (R : TurnSection Γ), R.s = S.s → R.link = S.link → ∀ k, S.IsDensity k → ∀ p ∈ upperHalfSpace \ R.link,
      ∀ β, IsLift R.s p β → k p = density β p := fun S R e e' k hk p hp β hβ => by
    rw [e'] at hp
    rw [e] at hβ
    obtain ⟨β', h1, h2⟩ := S.exists_isLift hp
    exact (h2 k hk).trans (density_of_lift p β β' (hβ.eq_or_neg h1))
  have hΩe : upperHalfSpace \ (R.link ∪ R'.link) = (upperHalfSpace \ R.link) ∩ (upperHalfSpace \ R'.link) := by
    ext p; simp only [mem_diff, mem_union, mem_inter_iff]; tauto
  have hΩ : IsOpen (upperHalfSpace \ (R.link ∪ R'.link)) := by
    rw [hΩe]; exact (R.isOpen_compl_link h).inter (R'.isOpen_compl_link h)
  obtain ⟨K, hK, hKU, E, hE, hout⟩ := exists_compact_const h hvol hfree' hΩ (fun p hp => hp.1) (u := fun q => (R'.s q)⁻¹ * R.s q)
    (fun γ hγ p hp => TurnSection.diff_smul (⟨γ, hγ⟩ : Γ) hp.1 (fun h1 => hp.2 (Or.inl h1)) fun h1 => hp.2 (Or.inr h1))
    (by rw [r1, r1']; exact S.exists_cusp_const S')
  obtain ⟨e1, e2⟩ := hκ'.setIntegral_eq hD hD' h h'
  obtain ⟨i1, n, hn⟩ := R.exists_sub_eq hD h hfree' R' hK hKU hE hout (hl S R r1 r2 κ hκ) (hl S' R' r1' r2' κ' hκ') hi
  refine ⟨e2.1 i1, n, ?_⟩
  rw [← e1, ← r3, ← r3']
  exact hn

end QOU.HyperbolicVolume.Neumann
