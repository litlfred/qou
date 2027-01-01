import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.DeepHoroball
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.IdealHoroball
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.TubeFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.Cutoff

/-!
# The neighbourhoods of finitely many ideal points, away from the tube of the singular curves

Archimedean step: T1 TurnSection.exists_ideal_nbhds
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.Core.SlTwoEntries QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **The neighbourhoods.** For a section that is good at finitely many ideal points there is a tube around its singular curves, and each of the
ideal points has a neighbourhood, a tube around the axis or a horoball, that is disjoint from the tube of the curves and on which the
section has a smooth sign, a logarithm of the linear form and bounded forms. -/
theorem TurnSection.exists_ideal_nbhds {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (S : TurnSection Γ) {J : Type*} {H : J → SL2} {x : J → Fin 2 → ℂ}
    (hJ : ∀ j, IsAxisCoord Γ (toSL2C (H j)) ∨ IsCuspCoord Γ (toSL2C (H j))) (hx : ∀ j, x j ≠ 0)
    (hxH : ∀ j, x j 0 * (toSL2C (H j))⁻¹ 0 0 + x j 1 * (toSL2C (H j))⁻¹ 1 0 = 0)
    {A : Set (Fin 3 → ℝ)} (hA : IsCompact A) (hA1 : ∀ p ∈ A, ∃ j, IsAxisCoord Γ (toSL2C (H j)) ∧ ∃ t : ℝ, 0 < t ∧ p = (toSL2C (H j))⁻¹ • ![0, 0, t])
    (hA2 : ∀ j, IsAxisCoord Γ (toSL2C (H j)) → ∀ t : ℝ, 0 < t → ∃ γ : Γ, γ • (toSL2C (H j))⁻¹ • ![0, 0, t] ∈ A)
    (hax : ∀ j, IsAxisCoord Γ (toSL2C (H j)) → ∀ t : ℝ, 0 < t → (toSL2C (H j))⁻¹ • ![0, 0, t] ∉ S.link ∧
        x j 0 * S.s ((toSL2C (H j))⁻¹ • ![0, 0, t]) 0 1 + x j 1 * S.s ((toSL2C (H j))⁻¹ • ![0, 0, t]) 1 1 ≠ 0)
    (hcu : ∀ j, IsCuspCoord Γ (toSL2C (H j)) → ∃ T : ℝ, 0 < T ∧ ∃ ρ : Circle, ∀ (a b t : ℝ) (ht : 0 < t), T < t →
        (toSL2C (H j))⁻¹ • ![a, b, t] ∉ S.link ∧
        SameFrame (S.s ((toSL2C (H j))⁻¹ • ![a, b, t])) ((toSL2C (H j))⁻¹ * linearFrame a b t ht * rotation ρ)) :
    ∃ F : S.TubeFrame, ∀ j, ∃ κ s : ℝ, 0 ≤ κ ∧ 0 ≤ s ∧ (IsAxisCoord Γ (toSL2C (H j)) ∧ s = 0 ∨ IsCuspCoord Γ (toSL2C (H j)) ∧ κ = 0) ∧
      (∀ p ∈ idealNbhd (H j) (horoTube κ s), p ∉ F.T) ∧ ∃ β l K, IsIdealChart S.s (x j) (idealNbhd (H j) (horoTube κ s)) β l K := by
  have hsu : ∀ g : SL2C, ∀ p ∈ upperHalfSpace, g • p ∈ upperHalfSpace := fun g p hp => (mobiusSMul_mem_iff g p).2 hp
  have hAu : A ⊆ upperHalfSpace := fun p hp => by
    obtain ⟨j, -, t, ht, rfl⟩ := hA1 p hp
    exact hsu _ _ ht
  -- the set of the points without a translate in a compact set is open
  have hopen : ∀ {K : Set (Fin 3 → ℝ)}, IsCompact K → K ⊆ upperHalfSpace → IsOpen {p | p ∈ upperHalfSpace ∧ ∀ γ : Γ, γ • p ∉ K} := fun {K} hK hKU =>
    isOpen_iff_mem_nhds.2 fun p hp => (isOpen_upperHalfSpace.eventually_mem hp.1).and (eventually_smul_notMem h hK hKU hp.1 hp.2)
  have hinv : ∀ {K : Set (Fin 3 → ℝ)}, ∀ γ : Γ, ∀ p ∈ {p | p ∈ upperHalfSpace ∧ ∀ γ : Γ, γ • p ∉ K}, γ • p ∈ {p | p ∈ upperHalfSpace ∧ ∀ γ : Γ, γ • p ∉ K} :=
    fun {K} γ p hp => ⟨hsu _ _ hp.1, fun δ => by rw [← mul_smul]; exact hp.2 _⟩
  -- a cut-off function around the curves
  obtain ⟨η, hη, hηΓ, hη1, -, K, hK, hAK, hKO, hηK⟩ := exists_invariant_cutoff h hfree S.isCompact_arcs (O := {p | p ∈ upperHalfSpace ∧ ∀ γ : Γ, γ • p ∉ A})
    (fun p hp => ⟨S.arcs_subset hp, fun γ hγ => by
      obtain ⟨j, hj, t, ht, e⟩ := hA1 _ hγ
      refine (hax j hj t ht).1 ?_
      rw [← e]
      exact (S.smul_mem_link γ p).2 ((S.mem_link_iff p).2 ⟨1, by rwa [one_smul]⟩)⟩)
    (hopen hA hAu) (fun p hp => hp.1) hinv
  have hKU : K ⊆ upperHalfSpace := fun p hp => (hKO hp).1
  obtain ⟨F₀⟩ := S.exists_tubeFrame h hfree
  have hηo : IsOpen {p | p ∈ upperHalfSpace ∧ η p ≠ 0} := hη.continuousOn.isOpen_inter_preimage isOpen_upperHalfSpace isOpen_compl_singleton
  let F : S.TubeFrame :=
    { T := F₀.T ∩ {p | p ∈ upperHalfSpace ∧ η p ≠ 0}
      b := F₀.b
      isOpen := F₀.isOpen.inter hηo
      subset := fun p hp => F₀.subset hp.1
      link_subset := fun p hp => ⟨F₀.link_subset hp, F₀.subset (F₀.link_subset hp), by
        obtain ⟨γ, hγ⟩ := (S.mem_link_iff p).1 hp
        rw [← hηΓ γ, (hη1 _ hγ).self_of_nhds]; exact one_ne_zero⟩
      smul_mem := fun γ p hp => ⟨F₀.smul_mem γ p hp.1, hsu _ _ hp.2.1, by rw [hηΓ]; exact hp.2.2⟩
      lift := fun p hp => F₀.lift p hp.1
      equivariant := fun γ p hp => F₀.equivariant γ p hp.1
      curve := F₀.curve
      turn := fun p hp hl => F₀.turn p hp.1 hl }
  have hFT : ∀ p, (∀ γ : Γ, γ • p ∉ K) → p ∉ F.T := fun p hp h1 => by
    obtain ⟨γ, hγ⟩ := hηK p h1.2.2
    exact hp γ hγ
  have hlink : ∀ p, (∀ γ : Γ, γ • p ∉ K) → p ∉ S.link := fun p hp h1 => by
    obtain ⟨γ, hγ⟩ := (S.mem_link_iff p).1 h1
    exact hp γ (hAK hγ)
  refine ⟨F, fun j => ?_⟩
  rcases hJ j with hj | hj
  · obtain ⟨γ, hγ, a, b, c⟩ := hj.lox
    have hK' : ∀ t : ℝ, 0 < t → ∀ γ : Γ, γ • (toSL2C (H j))⁻¹ • ![0, 0, t] ∉ K := fun t ht γ hγ => by
      obtain ⟨δ, hδ⟩ := hA2 j hj t ht
      refine (hKO hγ).2 (δ * γ⁻¹) ?_
      rwa [mul_smul, inv_smul_smul]
    obtain ⟨κ, hκ, hO, hch⟩ := exists_ideal_tube (Γ := Γ) (u := S.s) (hopen hK hKU) (fun p hp => S.lift p ⟨hp.1, hlink p hp.2⟩) hinv
      (fun γ p hp => S.equivariant γ γ.2 p ⟨hp.1, hlink p hp.2⟩) hγ a b c (hxH j) fun t ht => ⟨⟨hsu _ _ ht, hK' t ht⟩, (hax j hj t ht).2⟩
    exact ⟨κ, 0, hκ.le, le_rfl, .inl ⟨hj, rfl⟩, fun p hp => hFT p (hO hp).2, hch⟩
  · obtain ⟨T, hT, ρ, hTρ⟩ := hcu j hj
    obtain ⟨T', hT', hT''⟩ := exists_deep_horoball h hK hKU hj.par
    have hle : ∀ t : ℝ, 0 < t → (max T T') ^ 2 < t ^ 2 → max T T' < t := fun t ht h2 => lt_of_pow_lt_pow_left₀ 2 ht.le h2
    have hs : 0 ≤ (max T T') ^ 2 := sq_nonneg _
    refine ⟨0, _, le_rfl, hs, .inr ⟨hj, rfl⟩, fun p hp => ?_, exists_ideal_horoball hs (fun a b t ht hlt => ((hTρ a b t ht) ?_).2) (hx j) (hxH j)⟩
    · obtain ⟨h1, h2⟩ := ((idealNbhd_space le_rfl hs (H j)).1 p).1 hp
      rw [zero_mul, zero_add] at h2
      exact hFT p (hT'' p h1 ((le_max_right _ _).trans_lt (hle _ (hsu _ _ h1) h2)))
    · exact (le_max_left _ _).trans_lt (hle t ht hlt)

end QOU.HyperbolicVolume.Neumann
