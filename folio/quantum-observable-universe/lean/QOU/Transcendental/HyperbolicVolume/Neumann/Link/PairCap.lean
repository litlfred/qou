import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PathAlong
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleFieldSwap
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PairCap.TurnSectionEventuallyNearLink

/-!
# The part of the manifold where the difference of two sections is close to a regular value

Archimedean step: T2 TurnSection.exists_cap
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set MeasureTheory
open QOU.Core.SlTwoEntries QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}
variable (S S' : TurnSection Γ)
variable {S S'}

/-- **The cap.** -/
theorem TurnSection.exists_cap [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) (hd : Disjoint S.link S'.link)
    {K : Set (Fin 3 → ℝ)} (hK : IsCompact K) (hKU : K ⊆ upperHalfSpace) {E : Set SL2C} (hE : E.Finite)
    (hout : ∀ p ∈ upperHalfSpace \ (S.link ∪ S'.link), (∀ γ : Γ, γ • p ∉ K) → ∃ e ∈ E, ∀ᶠ q in 𝓝 p, SameFrame ((S'.s q)⁻¹ * S.s q) e)
    {G : Fin S.r → ℝ → SL2C} (hG : ∀ j, S.IsPath S' j (G j)) {G' : Fin S'.r → ℝ → SL2C} (hG' : ∀ j, S'.IsPath S j (G' j)) :
    ∃ (k : SL2C) (t₀ : ℝ) (K' : Set (Fin 3 → ℝ)), IsUnitary k ∧ 0 < t₀ ∧ t₀ < 1 ∧ IsCompact K' ∧ K' ⊆ upperHalfSpace \ (S.link ∪ S'.link) ∧
      (∀ p ∈ upperHalfSpace \ (S.link ∪ S'.link), SameFrame (k * ((S'.s p)⁻¹ * S.s p)) 1 →
        ∀ β, IsLift (fun q => k * ((S'.s q)⁻¹ * S.s q)) p β → density β p ≠ 0) ∧
      (∀ p ∈ upperHalfSpace \ (S.link ∪ S'.link), t₀ < |quat (k * ((S'.s p)⁻¹ * S.s p)) 0| → ∃ γ : Γ, γ • p ∈ K') ∧
      (∀ j x, (k * G j x) 0 1 ≠ 0 ∧ ‖(k * G j x) 0 0‖ ≤ t₀) ∧ ∀ j x, (k⁻¹ * G' j x) 0 1 ≠ 0 ∧ ‖(k⁻¹ * G' j x) 0 0‖ ≤ t₀ := by
  let Ω := upperHalfSpace \ (S.link ∪ S'.link)
  have hΩe : Ω = (upperHalfSpace \ S.link) ∩ (upperHalfSpace \ S'.link) := by
    ext p; simp only [Ω, mem_diff, mem_union, mem_inter_iff]; tauto
  have hΩ : IsOpen Ω := by rw [hΩe]; exact (S.isOpen_compl_link h).inter (S'.isOpen_compl_link h)
  let u : (Fin 3 → ℝ) → SL2C := fun q => (S'.s q)⁻¹ * S.s q
  have hΩ1 : ∀ p ∈ Ω, p ∉ S.link ∧ p ∉ S'.link := fun p hp => ⟨fun h => hp.2 (Or.inl h), fun h => hp.2 (Or.inr h)⟩
  have hu : ∀ p ∈ Ω, IsUnitary (u p) := fun p hp => TurnSection.unitary_diff hp.1
  obtain ⟨e₀, he, h1, h2, h3, h4⟩ := exists_regular_avoid hΩ (u := u) (fun p hp => by
    obtain ⟨β, hβ⟩ := S.lift p ⟨hp.1, (hΩ1 p hp).1⟩
    obtain ⟨β', hβ'⟩ := S'.lift p ⟨hp.1, (hΩ1 p hp).2⟩
    exact ⟨_, hβ.inv_mul hβ'⟩) hu (fun j => (hG j).smooth) (fun j => (hG j).unitary) (fun j => (hG' j).smooth) (fun j => (hG' j).unitary) hE.countable
  let k := e₀⁻¹
  have hk : IsUnitary k := he.inv
  have hkk : k⁻¹ = e₀ := inv_inv _
  -- the bound
  have b1 : ∀ᶠ t in 𝓝[<] (1 : ℝ), ∀ j x, ‖(k * G j x) 0 0‖ < t := eventually_all.2 fun j =>
    eventually_norm_lt (hG j).smooth (hG j).unitary (hG j).periodic hk (h2 j)
  have b2 : ∀ᶠ t in 𝓝[<] (1 : ℝ), ∀ j x, ‖(k⁻¹ * G' j x) 0 0‖ < t := eventually_all.2 fun j =>
    eventually_norm_lt (hG' j).smooth (hG' j).unitary (hG' j).periodic hk.inv (by rw [hkk]; exact h3 j)
  have b3 : ∀ᶠ t in 𝓝[<] (1 : ℝ), ∀ e ∈ E, IsUnitary e → |quat (k * e) 0| < t := (eventually_all_finite hE).2 fun e he' => by
    by_cases hue : IsUnitary e
    · have h5 : |quat (k * e) 0| < 1 := (hk.mul hue).abs_quat_lt fun h6 => h4 e he' (by
        have := h6.mul_left e₀
        rwa [mul_one, mul_inv_cancel_left] at this)
      filter_upwards [Ioo_mem_nhdsLT h5] with t ht _ using ht.1
    · exact Eventually.of_forall fun t h6 => (hue h6).elim
  obtain ⟨t, ⟨⟨c1, c2⟩, c3⟩, c4⟩ := (((b1.and b2).and b3).and (Ioo_mem_nhdsLT (one_pos (α := ℝ)) : ∀ᶠ t in 𝓝[<] (1 : ℝ), t ∈ Ioo (0 : ℝ) 1)).exists
  -- the compact part
  let N : Set (Fin 3 → ℝ) := {q | q ∈ Ω → |quat (k * u q) 0| < t}
  have hN : ∀ p, p ∈ S.link ∪ S'.link → p ∈ interior N := by
    rintro p (hp | hp)
    · refine mem_interior_iff_mem_nhds.2 ?_
      filter_upwards [TurnSection.eventually_near_link h hd k hG c1 hp] with q hq hqΩ using hq (hΩ1 q hqΩ).1
    · refine mem_interior_iff_mem_nhds.2 ?_
      filter_upwards [TurnSection.eventually_near_link h hd.symm k⁻¹ hG' c2 hp] with q hq hqΩ
      have h5 := hq (hΩ1 q hqΩ).2
      rwa [show (S.s q)⁻¹ * S'.s q = (u q)⁻¹ by simp only [u]; group, quat_inv_mul hk (hu q hqΩ)] at h5
  have hΩΓ : ∀ γ : Γ, ∀ p ∈ Ω, γ • p ∈ Ω := fun γ p hp => ⟨(smul_mem_upperHalfSpace γ).2 hp.1, fun h5 => hp.2
    (h5.imp (S.smul_mem_link γ p).1 (S'.smul_mem_link γ p).1)⟩
  refine ⟨k, t, K \ interior N, hk, c4.1, c4.2, hK.diff isOpen_interior, fun p hp => ⟨hKU hp.1, fun h5 => hp.2 (hN p h5)⟩, fun p hp h5 β hβ => ?_,
    fun p hp h5 => ?_, fun j x => ⟨h2 j x, (c1 j x).le⟩, fun j x => ⟨by rw [hkk]; exact h3 j x, (c2 j x).le⟩⟩
  · have h6 : IsLift u p fun q => e₀ * β q := by
      have := hβ.mul_left e₀
      simpa only [k, mul_inv_cancel_left] using this
    have h7 : SameFrame (u p) e₀ := by
      have := h5.mul_left e₀
      rwa [mul_one, mul_inv_cancel_left] at this
    rw [← density_mul_left e₀ hβ]
    exact h1 p hp h7 _ h6
  · by_cases h6 : ∀ γ : Γ, γ • p ∉ K
    · obtain ⟨e, he', h7⟩ := hout p hp h6
      have h8 := h7.self_of_nhds
      have h9 := c3 e he' ((hu p hp).of_sameFrame h8.symm)
      rw [← abs_quat_eq (h8.mul_left k)] at h9
      exact absurd h9 (not_lt.2 h5.le)
    · push_neg at h6
      obtain ⟨γ, hγ⟩ := h6
      refine ⟨γ, hγ, fun h7 => ?_⟩
      have h8 := interior_subset h7 (hΩΓ γ p hp)
      rw [abs_quat_eq ((TurnSection.diff_smul γ hp.1 (hΩ1 p hp).1 (hΩ1 p hp).2).mul_left k)] at h8
      exact absurd h8 (not_lt.2 h5.le)

end QOU.HyperbolicVolume.Neumann
