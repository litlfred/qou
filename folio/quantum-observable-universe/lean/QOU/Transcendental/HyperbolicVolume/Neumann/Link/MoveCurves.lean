import QOU.Transcendental.HyperbolicVolume.Neumann.GeneralPosition
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.Motion
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MoveSection
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SeparatedBall

/-!
# Moving the curves of a section off given curves

A section that turns around closed curves can be changed over a compact set of `ℍ³/Γ` so that its curves become disjoint from the curves of
two given sections. The change is a finite sequence of small motions in balls.

Archimedean step: T3 TurnSection.exists_disjoint
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C}

/-- The curves of `S` as a countable family. -/
theorem exists_curves (S : TurnSection Γ) : ∃ c : Fin S.r × Γ → ℝ → Fin 3 → ℝ, (∀ i, ContDiff ℝ 1 (c i)) ∧ ∀ p, p ∈ S.link ↔ ∃ i x, p = c i x := by
  refine ⟨fun i x => ((i.2 : SL2C) * S.E i.1 x) • origin,
    fun i => contDiff_smul_origin (contDiff_mul_left _ fun a b => (S.smooth i.1 a b).of_le (by norm_num)), fun p => ?_⟩
  rw [S.mem_link]
  constructor
  · rintro ⟨j, x, γ, hγ, e⟩
    exact ⟨(j, ⟨γ, hγ⟩), x, e.trans (mul_smul _ _ _).symm⟩
  · rintro ⟨i, x, e⟩
    exact ⟨i.1, x, i.2, i.2.2, e.trans (mul_smul _ _ _)⟩

/-- **One small motion.** After it, no point of the curves in the translates of the smaller ball is in `Z`, and no new point in `Z` arises. -/
theorem exists_step [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) (S : TurnSection Γ) {κ : Type*} [Countable κ]
    {d : κ → ℝ → Fin 3 → ℝ} (hd : ∀ k, ContDiff ℝ 1 (d k)) {Z : Set (Fin 3 → ℝ)} (hZ : ∀ p, p ∈ Z ↔ ∃ k y, p = d k y)
    (hZΓ : ∀ γ : Γ, ∀ p ∈ Z, γ • p ∈ Z) {q : Fin 3 → ℝ} {r : ℝ} (hr : 0 < r) (hB : ball q r ⊆ upperHalfSpace)
    (hdis : ∀ γ : Γ, ∀ p ∈ ball q r, γ • p ∈ ball q r → γ = 1) :
    ∃ S₁ : TurnSection Γ, (∀ p ∈ S₁.link, p ∈ Z → p ∈ S.link ∧ ∀ γ : Γ, γ • p ∉ ball q (r / 2)) ∧
      ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ closedBall q (3 * r / 4)) → S₁.s p = S.s p := by
  let b : ContDiffBump q := ⟨r / 2, 3 * r / 4, half_pos hr, by linarith⟩
  have hsupp : ∀ x, b x ≠ 0 → x ∈ closedBall q (3 * r / 4) := fun x hx => by
    have : x ∈ Function.support b := hx
    rw [b.support_eq] at this
    exact ball_subset_closedBall this
  obtain ⟨ε, hε, H⟩ := exists_motion h hB hdis (show 3 * r / 4 < r by linarith) (b := b) b.contDiff hsupp
  obtain ⟨c, hc, hcS⟩ := S.exists_curves
  obtain ⟨v, hv, hgen⟩ := exists_general_position (b := b) b.contDiff hc hd hε
  obtain ⟨A, Φ, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ := H v hv
  obtain ⟨S₁, hl, hs⟩ := S.exists_move h1 h2 h3 h4 h5 h6 h7
  refine ⟨S₁, fun p hp hpZ => ?_, fun p hp hpK => ?_⟩
  · rw [hl] at hp
    obtain ⟨p', hp', rfl⟩ := hp
    have hU := S.link_subset hp'
    have hb0 : ∀ γ : Γ, γ • p' ∈ ball q r → b (γ • p') = 0 := fun γ hγ => by
      by_contra h0
      obtain ⟨i, x, e⟩ := (hcS _).1 ((S.smul_mem_link γ p').2 hp')
      obtain ⟨k, y, e'⟩ := (hZ _).1 (hZΓ γ _ hpZ)
      refine hgen i k x y (e ▸ h0) ?_
      rw [← e, ← h10 _ hγ, h9 γ p' hU, e']
    have hfix : Φ p' = p' := by
      by_cases h0 : ∃ γ : Γ, γ • p' ∈ closedBall q (3 * r / 4)
      · obtain ⟨γ, hγ⟩ := h0
        have hγ' : γ • p' ∈ ball q r := closedBall_subset_ball (by linarith) hγ
        have e := h10 _ hγ'
        rw [hb0 γ hγ', zero_smul, add_zero, h9 γ p' hU] at e
        exact smul_left_cancel γ e
      · push_neg at h0
        exact (h8 p' h0).2
    rw [hfix]
    refine ⟨hp', fun γ hγ => ?_⟩
    have e := hb0 γ (ball_subset_ball (by linarith) hγ)
    rw [b.one_of_mem_closedBall (ball_subset_closedBall hγ)] at e
    exact one_ne_zero e
  · obtain ⟨e1, e2⟩ := h8 p hpK
    have e3 := hs p hp
    rwa [e1, e2, one_mul] at e3

/-- **The curves of `S` can be moved off the curves of `S` and `S'`** by a change over a compact set. -/
theorem exists_disjoint [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (S S' : TurnSection Γ) :
    ∃ S₁ : TurnSection Γ, Disjoint S₁.link S.link ∧ Disjoint S₁.link S'.link ∧ ∃ K ⊆ upperHalfSpace, IsCompact K ∧
      ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ K) → S₁.s p = S.s p := by
  let Z := S.link ∪ S'.link
  obtain ⟨c, hc, hcS⟩ := S.exists_curves
  obtain ⟨c', hc', hcS'⟩ := S'.exists_curves
  have hZ : ∀ p, p ∈ Z ↔ ∃ k y, p = Sum.elim c c' k y := fun p => by
    rw [mem_union, hcS, hcS', Sum.exists]; rfl
  have hZs : ∀ k, ContDiff ℝ 1 (Sum.elim c c' k) := by rintro (k | k); exacts [hc k, hc' k]
  have hZΓ : ∀ γ : Γ, ∀ p ∈ Z, γ • p ∈ Z := fun γ p hp => hp.imp (S.smul_mem_link γ p).2 (S'.smul_mem_link γ p).2
  choose! r hr using fun q (hq : q ∈ upperHalfSpace) => ((eventually_ball_separated h hfree hq).and self_mem_nhdsWithin).exists
  have hr0 : ∀ q ∈ upperHalfSpace, 0 < r q := fun q hq => (hr q hq).2
  have key : ∀ t : Finset (Fin 3 → ℝ), (∀ q ∈ t, q ∈ upperHalfSpace) → ∃ S₁ : TurnSection Γ,
      (∀ p ∈ S₁.link, p ∈ Z → p ∈ S.link ∧ ∀ q ∈ t, ∀ γ : Γ, γ • p ∉ ball q (r q / 2)) ∧
      ∀ p ∈ upperHalfSpace, (∀ q ∈ t, ∀ γ : Γ, γ • p ∉ closedBall q (3 * r q / 4)) → S₁.s p = S.s p := fun t => by
    induction t using Finset.induction_on with
    | empty => exact fun _ => ⟨S, fun p hp _ => ⟨hp, fun q hq => absurd hq (Finset.notMem_empty q)⟩, fun p _ _ => rfl⟩
    | insert q t _ ih =>
      intro ht
      obtain ⟨S₁, a1, a2⟩ := ih fun q hq => ht q (Finset.mem_insert_of_mem hq)
      have hq := ht q (Finset.mem_insert_self q t)
      obtain ⟨S₂, b1, b2⟩ := S₁.exists_step h hZs hZ hZΓ (hr0 q hq) (hr q hq).1.1 (hr q hq).1.2
      refine ⟨S₂, fun p hp hpZ => ?_, fun p hp hpK => ?_⟩
      · obtain ⟨c1, c2⟩ := b1 p hp hpZ
        obtain ⟨c3, c4⟩ := a1 p c1 hpZ
        refine ⟨c3, fun q' hq' => ?_⟩
        rcases Finset.mem_insert.1 hq' with rfl | hq'
        exacts [c2, c4 q' hq']
      · rw [b2 p hp (hpK q (Finset.mem_insert_self q t)), a2 p hp fun q' hq' => hpK q' (Finset.mem_insert_of_mem hq')]
  obtain ⟨t, htK, ht⟩ := S.isCompact_arcs.elim_nhds_subcover (fun q => ball q (r q / 2)) fun q hq =>
    ball_mem_nhds q (half_pos (hr0 q (S.arcs_subset hq)))
  have htU : ∀ q ∈ t, q ∈ upperHalfSpace := fun q hq => S.arcs_subset (htK q hq)
  obtain ⟨S₁, a1, a2⟩ := key t htU
  have hno : ∀ p ∈ S₁.link, p ∉ Z := fun p hp hpZ => by
    obtain ⟨c1, c2⟩ := a1 p hp hpZ
    obtain ⟨γ, hγ⟩ := (S.mem_link_iff p).1 c1
    obtain ⟨q, hq, h1⟩ := mem_iUnion₂.1 (ht hγ)
    exact c2 q hq γ h1
  refine ⟨S₁, disjoint_left.2 fun p hp hp' => hno p hp (Or.inl hp'), disjoint_left.2 fun p hp hp' => hno p hp (Or.inr hp'),
    ⋃ q ∈ t, closedBall q (3 * r q / 4), iUnion₂_subset fun q hq => ?_, t.isCompact_biUnion fun q _ => isCompact_closedBall _ _, fun p hp hpK => ?_⟩
  · have hq := htU q hq
    exact (closedBall_subset_ball (by linarith [hr0 q hq])).trans (hr q hq).1.1
  · exact a2 p hp fun q hq γ hγ => hpK γ (mem_iUnion₂.2 ⟨q, hq, hγ⟩)

end TurnSection

end QOU.HyperbolicVolume.Neumann
