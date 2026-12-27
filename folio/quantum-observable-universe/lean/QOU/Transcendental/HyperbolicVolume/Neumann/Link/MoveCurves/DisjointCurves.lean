import QOU.Transcendental.HyperbolicVolume.Neumann.GeneralPosition
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.Motion
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MoveSection
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SeparatedBall
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MoveCurves.TurnSectionExistsStep

/-!
# Moving the curves of a section off given curves

A section that turns around closed curves can be changed over a compact set of `ℍ³/Γ` so that its curves become disjoint from the curves of
a countable family of given curves. The change is a finite sequence of small motions in balls.

Archimedean step: T3 TurnSection.exists_disjoint_curves
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set Metric Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C}

/-- **The curves of `S` can be moved off themselves and off given curves**, a countable invariant family, by a change over a compact set. -/
theorem exists_disjoint_curves [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) (S : TurnSection Γ) {ι : Type*} [Countable ι]
    {c' : ι → ℝ → Fin 3 → ℝ} (hc' : ∀ k, ContDiff ℝ 1 (c' k)) {Z' : Set (Fin 3 → ℝ)} (hcS' : ∀ p, p ∈ Z' ↔ ∃ k y, p = c' k y)
    (hZ' : ∀ γ : Γ, ∀ p ∈ Z', γ • p ∈ Z') :
    ∃ S₁ : TurnSection Γ, Disjoint S₁.link S.link ∧ Disjoint S₁.link Z' ∧ ∃ K ⊆ upperHalfSpace, IsCompact K ∧
      ∀ p ∈ upperHalfSpace, (∀ γ : Γ, γ • p ∉ K) → S₁.s p = S.s p := by
  let Z := S.link ∪ Z'
  obtain ⟨c, hc, hcS⟩ := S.exists_curves
  have hZ : ∀ p, p ∈ Z ↔ ∃ k y, p = Sum.elim c c' k y := fun p => by
    rw [mem_union, hcS, hcS', Sum.exists]; rfl
  have hZs : ∀ k, ContDiff ℝ 1 (Sum.elim c c' k) := by rintro (k | k); exacts [hc k, hc' k]
  have hZΓ : ∀ γ : Γ, ∀ p ∈ Z, γ • p ∈ Z := fun γ p hp => hp.imp (S.smul_mem_link γ p).2 (hZ' γ p)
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
