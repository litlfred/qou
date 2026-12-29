import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.PatchPhase
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SmoothHalf
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnCoeff.SameFrameMulRotation

/-!
# The smooth frame in a tube around the singular curves

Archimedean step: T3 TurnSection.exists_tubeFrame
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology MeasureTheory
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- A smooth invariant frame in an open neighbourhood of the singular curves, from which the section differs by a rotation. -/
structure TurnSection.TubeFrame (S : TurnSection Γ) where
  /-- The neighbourhood of the curves. -/
  T : Set (Fin 3 → ℝ)
  /-- The frame. -/
  b : (Fin 3 → ℝ) → SL2C
  isOpen : IsOpen T
  subset : T ⊆ upperHalfSpace
  link_subset : S.link ⊆ T
  smul_mem : ∀ γ : Γ, ∀ p ∈ T, γ • p ∈ T
  lift : ∀ p ∈ T, ∃ β, IsLift b p β
  equivariant : ∀ γ : Γ, ∀ p ∈ T, SameFrame (b (γ • p)) (γ * b p)
  curve : ∀ p ∈ S.link, S.IsCurveFrame p (b p)
  turn : ∀ p ∈ T, p ∉ S.link → ∃ ζ : Circle, b p = S.s p * rotation ζ

/-- **There is a smooth invariant frame in a tube around the singular curves.** -/
theorem TurnSection.exists_tubeFrame [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (S : TurnSection Γ) : Nonempty S.TubeFrame := by
  have hlu : S.link ⊆ upperHalfSpace := fun p hp => by
    obtain ⟨j, x, γ, -, rfl⟩ := (S.mem_link p).1 hp
    exact (mobiusSMul_mem_iff γ _).2 (TurnSection.point_mem _)
  have hli : ∀ γ : Γ, ∀ p, p ∈ S.link → γ • p ∈ S.link := fun γ p hp => by
    obtain ⟨j, x, δ, hδ, rfl⟩ := (S.mem_link p).1 hp
    exact (S.mem_link _).2 ⟨j, x, _, mul_mem γ.2 hδ, by rw [mul_smul]; rfl⟩
  have hli' : ∀ γ : Γ, ∀ p, p ∉ S.link → γ • p ∉ S.link := fun γ p hp h1 => hp (by simpa using hli γ⁻¹ _ h1)
  have hsu : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p ∈ upperHalfSpace := fun γ p hp => (mobiusSMul_mem_iff (γ : SL2C) p).2 hp
  have hP0 : ∀ z : S.arcs, ∃ P : S.Patch, 0 < P.F z := fun ⟨z, hz⟩ => by
    obtain ⟨j, x, -, rfl⟩ := mem_iUnion.1 hz
    exact S.exists_patch h hfree j x
  choose P hP using hP0
  obtain ⟨t, ht⟩ := S.isCompact_arcs.elim_finite_subcover (fun z : S.arcs => {p ∈ upperHalfSpace | 0 < (P z).F p})
    (fun z => (P z).F_smooth.continuousOn.isOpen_inter_preimage isOpen_upperHalfSpace isOpen_Ioi)
    fun z hz => mem_iUnion.2 ⟨⟨z, hz⟩, S.arcs_subset hz, hP ⟨z, hz⟩⟩
  let Q : t → S.Patch := fun k => P k
  have hcov : ∀ p ∈ S.link, ∃ k : t, 0 < (Q k).F p := fun p hp => by
    obtain ⟨γ, hγ⟩ := (S.mem_link_iff p).1 hp
    obtain ⟨z, hz⟩ := mem_iUnion.1 (ht hγ)
    obtain ⟨hz1, -, hz2⟩ := mem_iUnion.1 hz
    exact ⟨⟨z, hz1⟩, by rw [← (Q ⟨z, hz1⟩).F_smul γ]; exact hz2⟩
  let Z : (Fin 3 → ℝ) → ℂ := fun p => TurnSection.patchSum Q (S.s p) p
  have hZ : ∀ p ∈ upperHalfSpace \ S.link, ContDiffAt ℝ 2 Z p := fun p hp => by
    obtain ⟨β, hβ⟩ := S.lift p hp
    refine (TurnSection.contDiffAt_patchSum Q hp.1 hβ.contDiffAt).congr_of_eventuallyEq ?_
    filter_upwards [hβ.same] with q hq using TurnSection.patchSum_congr Q hq q
  have hZi : ∀ γ : Γ, ∀ p ∈ upperHalfSpace \ S.link, Z (γ • p) = Z p := fun γ p hp =>
    (TurnSection.patchSum_congr Q (S.equivariant γ γ.2 p hp) _).trans (TurnSection.patchSum_smul Q γ (S.s p) hp.1)
  -- the smooth frame near a point of a curve
  have hloc : ∀ p ∈ S.link, ∃ k : t, ∃ v : (Fin 3 → ℝ) → Circle, p ∈ (Q k).V ∧ ContDiffAt ℝ 2 (fun q => (v q : ℂ)) p ∧
      ∀ᶠ q in 𝓝 p, q ∈ (Q k).V ∧ TurnSection.patchSum Q ((Q k).b q) q ≠ 0 ∧
        (v q : ℂ) ^ 2 * ‖TurnSection.patchSum Q ((Q k).b q) q‖ = TurnSection.patchSum Q ((Q k).b q) q := fun p hp => by
    obtain ⟨k, hk⟩ := hcov p hp
    have hV : p ∈ (Q k).V := by_contra fun h1 => hk.ne' ((Q k).F_zero p (hlu hp) h1).self_of_nhds
    have h1 := TurnSection.contDiffAt_patchSum Q (hlu hp) (β := (Q k).b) fun i j => (Q k).b_smooth i j p hV
    have h2 : TurnSection.patchSum Q ((Q k).b p) p ≠ 0 := by
      rw [TurnSection.patchSum_curve hfree Q hp ((Q k).curve p hV hp) (hlu hp)]
      exact Complex.ofReal_ne_zero.2 (Finset.sum_pos' (fun k _ => (Q k).F_nonneg p) ⟨k, Finset.mem_univ _, hk⟩).ne'
    obtain ⟨v, hv1, hv2⟩ := exists_smooth_half (n := 2) h1 h2
    exact ⟨k, v, hV, hv1, by filter_upwards [(Q k).isOpen.mem_nhds hV, h1.continuousAt.eventually_ne h2, hv2] with q a b c using ⟨a, b, c⟩⟩
  have hturn : ∀ k : t, ∀ q ∈ (Q k).V, q ∉ S.link → ∃ u : Circle, SameFrame (S.s q) ((Q k).b q * rotation u) ∧
      Z q = star (u : ℂ) ^ 2 * TurnSection.patchSum Q ((Q k).b q) q := fun k q hq hql => by
    obtain ⟨u, hu⟩ := (Q k).turn q hq hql
    exact ⟨u, hu, (TurnSection.patchSum_congr Q hu q).trans (TurnSection.patchSum_mul_rotation Q _ u q)⟩
  have hcurve : ∀ p : Fin 3 → ℝ, ∃ g, p ∈ S.link → S.IsCurveFrame p g := fun p => by
    by_cases hp : p ∈ S.link
    · obtain ⟨j, x, γ, hγ, e⟩ := (S.mem_link p).1 hp
      exact ⟨γ * S.E j x, fun _ => ⟨j, x, γ, hγ, e, Or.inl rfl⟩⟩
    · exact ⟨1, fun h => (hp h).elim⟩
  choose c hc using hcurve
  choose ζ hζ using fun p => exists_half (Z p)
  have hb : ∀ p : Fin 3 → ℝ, ∃ g : SL2C, (p ∈ S.link → g = c p) ∧ (p ∉ S.link → g = S.s p * rotation (ζ p)) := fun p => by
    by_cases hp : p ∈ S.link
    exacts [⟨c p, fun _ => rfl, fun h => (h hp).elim⟩, ⟨_, fun h => (hp h).elim, fun _ => rfl⟩]
  choose b hb1 hb2 using hb
  have hub : ∀ u : Circle, (u : ℂ) * star (u : ℂ) = 1 := fun u => by
    have := Complex.mul_conj (u : ℂ)
    simpa [Complex.normSq_eq_norm_sq] using this
  refine ⟨{ T := S.link ∪ {p ∈ upperHalfSpace \ S.link | Z p ≠ 0}, b := b, isOpen := isOpen_iff_mem_nhds.2 ?_, subset := ?_
            link_subset := subset_union_left, smul_mem := ?_, lift := ?_, equivariant := ?_, curve := ?_, turn := ?_ }⟩
  · rintro p (hp | ⟨hp, hp0⟩)
    · obtain ⟨k, v, -, -, hv⟩ := hloc p hp
      filter_upwards [hv] with q ⟨h1, h2, _⟩
      by_cases hq : q ∈ S.link
      · exact Or.inl hq
      · refine Or.inr ⟨⟨(Q k).subset h1, hq⟩, ?_⟩
        obtain ⟨u, -, hu⟩ := hturn k q h1 hq
        rw [hu]
        exact mul_ne_zero (pow_ne_zero 2 (star_ne_zero.2 u.coe_ne_zero)) h2
    · filter_upwards [(S.isOpen_compl_link h).mem_nhds hp, (hZ p hp).continuousAt.eventually_ne hp0] with q h1 h2 using Or.inr ⟨h1, h2⟩
  · rintro p (hp | ⟨hp, -⟩)
    exacts [hlu hp, hp.1]
  · rintro γ p (hp | ⟨hp, hp0⟩)
    · exact Or.inl (hli γ p hp)
    · exact Or.inr ⟨⟨hsu γ p hp.1, hli' γ p hp.2⟩, by rwa [hZi γ p hp]⟩
  · rintro p (hp | ⟨hp, hp0⟩)
    · obtain ⟨k, v, hV, hv1, hv⟩ := hloc p hp
      have h1 := (IsLift.of_contDiffAt fun i j => (Q k).b_smooth i j p hV).mul_rotation hv1
      refine ⟨_, h1.contDiffAt, ?_⟩
      filter_upwards [hv] with q ⟨h1, h2, h3⟩
      by_cases hq : q ∈ S.link
      · rw [hb1 q hq]
        refine ((hc q hq).sameFrame hfree ((Q k).curve q h1 hq)).trans ?_
        have h4 := TurnSection.patchSum_curve hfree Q hq ((Q k).curve q h1 hq) (hlu hq)
        have h5 : ((1 : Circle) : ℂ) ^ 2 * ‖TurnSection.patchSum Q ((Q k).b q) q‖ = TurnSection.patchSum Q ((Q k).b q) q := by
          rw [h4, Complex.norm_real, Real.norm_of_nonneg (Finset.sum_nonneg fun k _ => (Q k).F_nonneg q)]; simp
        have h6 := sameFrame_mul_rotation ((Q k).b q) h2 h5 h3
        have h7 : rotation 1 = 1 := by
          obtain ⟨a, b, c, d⟩ := rotation_entries 1
          refine sl_ext fun i j => ?_
          fin_cases i <;> fin_cases j <;> simp [a, b, c, d]
        rwa [h7, mul_one] at h6
      · rw [hb2 q hq]
        obtain ⟨u, hu, huZ⟩ := hturn k q h1 hq
        have h4 : rotation u * rotation (ζ q) = rotation (u * ζ q) := by
          obtain ⟨a, b, c, d⟩ := rotation_entries u
          obtain ⟨a', b', c', d'⟩ := rotation_entries (ζ q)
          obtain ⟨a'', b'', c'', d''⟩ := rotation_entries (u * ζ q)
          refine sl_ext fun i j => ?_
          rw [mul_entry]
          fin_cases i <;> fin_cases j <;> simp [a, b, c, d, a', b', c', d', a'', b'', c'', d'', mul_comm]
        refine (hu.mul_right _).trans ?_
        rw [mul_assoc, h4]
        refine sameFrame_mul_rotation _ h2 ?_ h3
        have h5 := hζ q
        have h6 : ‖Z q‖ = ‖TurnSection.patchSum Q ((Q k).b q) q‖ := by rw [huZ]; simp
        rw [h6, huZ] at h5
        rw [Circle.coe_mul]
        linear_combination (u : ℂ) ^ 2 * h5 + TurnSection.patchSum Q ((Q k).b q) q * ((u : ℂ) * star (u : ℂ) + 1) * hub u
    · obtain ⟨β, hβ⟩ := S.lift p hp
      obtain ⟨v, hv1, hv2⟩ := exists_smooth_half (n := 2) (hZ p hp) hp0
      refine ⟨_, (hβ.mul_rotation hv1).contDiffAt, ?_⟩
      filter_upwards [(hβ.mul_rotation hv1).same, hv2, (S.isOpen_compl_link h).mem_nhds hp, (hZ p hp).continuousAt.eventually_ne hp0] with q h1 h2 h3 h4
      rw [hb2 q h3.2]
      exact (sameFrame_mul_rotation _ h4 (hζ q) h2).trans h1
  · rintro γ p (hp | ⟨hp, hp0⟩)
    · rw [hb1 p hp, hb1 _ (hli γ p hp)]
      obtain ⟨j, x, δ, hδ, e1, e2⟩ := hc p hp
      refine (hc _ (hli γ p hp)).sameFrame hfree ⟨j, x, _, mul_mem γ.2 hδ, ?_, ?_⟩
      · rw [mul_smul, ← e1]; rfl
      · rw [mul_assoc]; exact e2.mul_left _
    · rw [hb2 p hp.2, hb2 _ (hli' γ p hp.2), ← mul_assoc]
      refine ((S.equivariant γ γ.2 p hp).mul_right _).trans (sameFrame_mul_rotation _ hp0 ?_ (hζ p))
      have h5 := hζ (γ • p)
      rwa [hZi γ p hp] at h5
  · intro p hp
    rw [hb1 p hp]; exact hc p hp
  · intro p _ hp
    exact ⟨ζ p, hb2 p hp⟩

end QOU.HyperbolicVolume.Neumann
