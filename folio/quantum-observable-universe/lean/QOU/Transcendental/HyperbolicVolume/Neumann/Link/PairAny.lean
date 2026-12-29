import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MoveCurves
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PairTheorem

/-!
# Two sections that turn around closed curves have the same complex volume modulo `π² i`

The curves of the two sections may meet. Move the curves of the first section off the curves of both, and compare twice.

Archimedean step: T3 TurnSection.exists_sub_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- **Two sections give the same value modulo `π² i`.** The sections agree up to constants outside the translates of a compact set. If one
density is integrable, then so is the other. -/
theorem TurnSection.exists_sub_eq {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (h : IsFundamentalDomain Γ D hypVolume) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (S S' : TurnSection Γ)
    {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace) {E : Set SL2C} (hE : E.Finite)
    (hout : ∀ p ∈ upperHalfSpace \ (S.link ∪ S'.link), (∀ γ : Γ, γ • p ∉ K) → ∃ e ∈ E, ∀ᶠ q in 𝓝 p, SameFrame ((S'.s q)⁻¹ * S.s q) e)
    {κ κ' : (Fin 3 → ℝ) → ℂ} (hκ : ∀ p ∈ upperHalfSpace \ S.link, ∀ β, IsLift S.s p β → κ p = density β p)
    (hκ' : ∀ p ∈ upperHalfSpace \ S'.link, ∀ β, IsLift S'.s p β → κ' p = density β p) (hi : IntegrableOn κ D) :
    IntegrableOn κ' D ∧ ∃ n : ℤ, (Complex.I * (∫ p in D, κ p) - Real.pi / 2 * S.torsion) -
      (Complex.I * (∫ p in D, κ' p) - Real.pi / 2 * S'.torsion) = n * (Real.pi ^ 2 * Complex.I) := by
  obtain ⟨S₁, d1, d2, K₁, hK₁U, hK₁, hs⟩ := S.exists_disjoint h hfree S'
  obtain ⟨κ₁, hκ₁⟩ := exists_of_lift (S := upperHalfSpace \ S₁.link) S₁.lift density density_of_lift
  have hev : ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ K₁) → ∀ᶠ q in 𝓝 p, S₁.s q = S.s q := fun p hp hpK => by
    filter_upwards [isOpen_upperHalfSpace.mem_nhds hp, eventually_smul_notMem h hK₁ hK₁U hp hpK] with q h1 h2 using hs q h1 h2
  obtain ⟨i1, n, hn⟩ := TurnSection.exists_sub_eq_of_disjoint hD h hfree S S₁ d1.symm hK₁ hK₁U (finite_singleton 1)
    (fun p hp hpK => ⟨1, rfl, (hev p hp.1 hpK).mono fun q hq => Or.inl (by rw [hq, inv_mul_cancel])⟩) hκ hκ₁ hi
  obtain ⟨i2, m, hm⟩ := TurnSection.exists_sub_eq_of_disjoint hD h hfree S₁ S' d2 ((hK.union hK₁).union S.isCompact_arcs)
    (union_subset (union_subset hKU hK₁U) S.arcs_subset) hE
    (fun p hp hpK => by
      have h1 : p ∉ S.link := fun h1 => by
        obtain ⟨γ, hγ⟩ := (S.mem_link_iff p).1 h1
        exact hpK γ (Or.inr hγ)
      obtain ⟨e, he, h2⟩ := hout p ⟨hp.1, fun h3 => h3.elim h1 fun h4 => hp.2 (Or.inr h4)⟩ fun γ hγ => hpK γ (Or.inl (Or.inl hγ))
      refine ⟨e, he, ?_⟩
      filter_upwards [h2, hev p hp.1 fun γ hγ => hpK γ (Or.inl (Or.inr hγ))] with q h5 h6
      rwa [h6]) hκ₁ hκ' i1
  refine ⟨i2, n + m, ?_⟩
  push_cast
  linear_combination hn + hm

end QOU.HyperbolicVolume.Neumann
