import QOU.Transcendental.HyperbolicVolume.Neumann.SmoothFrames
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDomain
import QOU.Transcendental.HyperbolicVolume.Neumann.FrameLift

/-!
# The Chern–Simons invariant does not depend on the frame field, if the frame fields have no singular curves

Let `V` and `V'` be the complex volumes that two special frame fields without singular curves give. Then `V - V'` is an integer times
`2π² i`. So the values of the Chern–Simons invariant agree modulo `2π²`, and in particular modulo `π²`.

-- Ref: [meyerhoff1986] Meyerhoff, *Density of the Chern–Simons invariant for hyperbolic 3-manifolds*, §3.

Archimedean step: T3 FrameField.exists_sub_eq_of_link_empty
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **Independence of the frame field.** -/
theorem FrameField.exists_sub_eq_of_link_empty {Γ : Subgroup SL2C} [Countable Γ]
    (hfree : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, mobiusSMul γ p = p → γ = 1) {S S' : FrameField Γ} (h0 : S.link = ∅) (h0' : S'.link = ∅)
    {κ κ' : (Fin 3 → ℝ) → ℂ} (hκ : S.IsDensity κ) (hκ' : S'.IsDensity κ') {D D' : Set (Fin 3 → ℝ)} (hD : D ⊆ upperHalfSpace)
    (hD' : D' ⊆ upperHalfSpace) (h : IsFundamentalDomain Γ D hypVolume) (h' : IsFundamentalDomain Γ D' hypVolume)
    (hvol : hypVolume D ≠ ⊤) (hi : IntegrableOn κ D) (hi' : IntegrableOn κ' D') :
    ∃ n : ℤ, (Complex.I * (∫ p in D, κ p) - Real.pi / 2 * ∑ j, (S.curve j).torsion) -
      (Complex.I * (∫ p in D', κ' p) - Real.pi / 2 * ∑ j, (S'.curve j).torsion) = n * (2 * Real.pi ^ 2 * Complex.I) := by
  have hr : ∀ R : FrameField Γ, R.link = ∅ → ∑ j, (R.curve j).torsion = 0 := fun R hR => Finset.sum_eq_zero fun j _ => by
    have : (R.curve j).point 0 ∈ R.link := (R.mem_link _).2 ⟨j, 0, 1, Γ.one_mem, (one_smul _ _).symm⟩
    rw [hR] at this
    exact this.elim
  have hm : ∀ R : FrameField Γ, R.link = ∅ → ∀ p ∈ upperHalfSpace, p ∈ upperHalfSpace \ R.link := fun R hR p hp => ⟨hp, by rw [hR]; exact id⟩
  have hl : ∀ R : FrameField Γ, R.link = ∅ → ∀ k, R.IsDensity k → ∀ p ∈ upperHalfSpace, ∀ β, IsLift R.s p β → k p = density β p :=
    fun R hR k hk p hp β hβ => by
      obtain ⟨β', h1, h2⟩ := R.exists_isLift (hm R hR p hp)
      exact (h2 k hk).trans (density_of_lift p β β' (hβ.eq_or_neg h1))
  obtain ⟨e1, e2⟩ := hκ'.setIntegral_eq hD hD' h h'
  have hc : ∀ g : SL2C, (∃ b : ℂ, b ≠ 0 ∧ ∃ γ ∈ Γ, γ = g * slMk 1 b 0 1 (by simp) * g⁻¹) → ∃ (T : ℝ) (e : SL2C),
      ∀ x y t : ℝ, 0 < t → T < t → SameFrame ((S'.s (g • ![x, y, t]))⁻¹ * S.s (g • ![x, y, t])) e := fun g ⟨b, hb, γ, hγ, e⟩ => by
    obtain ⟨T, u, hT⟩ := S.cusp g ⟨b, hb, γ, hγ, .inl e⟩
    obtain ⟨T', u', hT'⟩ := S'.cusp g ⟨b, hb, γ, hγ, .inl e⟩
    refine ⟨max T T', (rotation u')⁻¹ * rotation u, fun x y t ht hlt => ?_⟩
    have a := (hT x y t ht ((le_max_left _ _).trans_lt hlt)).2
    have a' := (hT' x y t ht ((le_max_right _ _).trans_lt hlt)).2
    have hn : ∀ g : SL2C, (-g)⁻¹ = -g⁻¹ := fun g => inv_eq_of_mul_eq_one_right (by rw [neg_mul_neg, mul_inv_cancel])
    have key : (g * linearFrame x y t ht * rotation u')⁻¹ * (g * linearFrame x y t ht * rotation u) = (rotation u')⁻¹ * rotation u := by group
    rcases a with e | e <;> rcases a' with e' | e' <;> rw [e, e']
    · exact .inl key
    · exact .inr (by rw [hn, neg_mul, key])
    · exact .inr (by rw [mul_neg, key])
    · exact .inl (by rw [hn, neg_mul_neg, key])
  obtain ⟨n, hn⟩ := exists_integral_sub_eq hD h hvol (fun γ p hp e => Subtype.ext (hfree γ γ.2 p hp e))
    (fun p hp => (S.exists_isLift (hm S h0 p hp)).imp fun β hβ => hβ.1) (fun p hp => (S'.exists_isLift (hm S' h0' p hp)).imp fun β hβ => hβ.1)
    S.base S'.base (fun γ hγ p hp => S.equivariant γ hγ p (hm S h0 p hp)) (fun γ hγ p hp => S'.equivariant γ hγ p (hm S' h0' p hp))
    hc (hl S h0 κ hκ) (hl S' h0' κ' hκ') hi (e2.2 hi')
  refine ⟨n, ?_⟩
  rw [hr S h0, hr S' h0', ← e1]
  push_cast at hn
  linear_combination Complex.I * hn

end QOU.HyperbolicVolume.Neumann
