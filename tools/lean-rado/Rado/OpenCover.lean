/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Rado.RSCover
import Mathlib.Topology.Compactness.Paracompact
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Logic.Denumerable
import Mathlib.Topology.MetricSpace.ProperSpace.Lemmas

/-!
# A locally finite good cover of a non-compact Riemann surface

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, the non-compact case.

`exists_lfCover` gives, on a second-countable connected non-compact Riemann surface, a family of
chart discs whose closed discs cover the surface and form a locally finite family, whose
boundary circles pairwise meet in finitely many points, and with no boundary circle inside a
different closed disc.

The construction:

1. Small chart balls form a neighbourhood basis at every point. A locally compact, σ-compact
   Hausdorff space has a locally finite cover by basis sets
   (`refinement_of_locallyCompact_sigmaCompact_of_nhds_basis`). Shrink it to an open cover
   whose closures lie in the balls (the shrinking lemma); each closure then lies in a strictly
   smaller closed ball.
2. The family is countable (local finiteness in a σ-compact space) and infinite (the surface is
   not compact), so it can be listed as a sequence. Choose the radii one at a time between the
   shrunk radius and the ball's radius, each generic for the finitely many earlier circles
   (`exists_generic_chartCircle`).
3. Keep the discs whose closed disc is maximal for inclusion, breaking ties by the index. On a
   non-compact surface a boundary circle inside a closed disc puts the whole closed disc inside
   it (`ChartDisc.E_subset_of_γ_subset`), so no kept circle lies inside another kept disc.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric Topology Manifold Filter

/-- Strong recursion for a real sequence: each term from all the earlier ones. -/
noncomputable def seqRec (step : (n : ℕ) → (Fin n → ℝ) → ℝ) : ℕ → ℝ
  | n => step n fun k => seqRec step k
decreasing_by exact k.isLt

theorem seqRec_eq (step : (n : ℕ) → (Fin n → ℝ) → ℝ) (n : ℕ) :
    seqRec step n = step n fun k => seqRec step k := by
  rw [seqRec]

/-- A sequence chosen term by term: if every admissible start can be continued, some sequence is
admissible at every step. -/
theorem exists_seq_of_step {P : ℕ → ℝ → Prop} {Q : (n : ℕ) → (Fin n → ℝ) → ℝ → Prop}
    (h : ∀ n (prev : Fin n → ℝ), (∀ k : Fin n, P k (prev k)) → ∃ y, P n y ∧ Q n prev y) :
    ∃ ρ : ℕ → ℝ, ∀ n, P n (ρ n) ∧ Q n (fun k => ρ k) (ρ n) := by
  classical
  let step : (n : ℕ) → (Fin n → ℝ) → ℝ := fun n prev =>
    if hh : ∀ k : Fin n, P k (prev k) then (h n prev hh).choose else 0
  have hP : ∀ n, P n (seqRec step n) := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      have hh : ∀ k : Fin n, P k (seqRec step k) := fun k => ih k k.isLt
      rw [seqRec_eq]
      simp only [step, dif_pos hh]
      exact (h n _ hh).choose_spec.1
  refine ⟨seqRec step, fun n => ⟨hP n, ?_⟩⟩
  have hh : ∀ k : Fin n, P k (seqRec step k) := fun k => hP k
  rw [seqRec_eq]
  simp only [step, dif_pos hh]
  exact (h n _ hh).choose_spec.2

variable {X : Type} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- **A circle inside a closed disc, non-compact case.** On a connected non-compact Hausdorff
surface, if the boundary circle of `d'` lies in the closed disc of `d`, so does the closed disc
of `d'`. -/
theorem ChartDisc.E_subset_of_γ_subset [T2Space X] [ConnectedSpace X] [NoncompactSpace X]
    (d d' : ChartDisc X) (h : d'.γ ⊆ d.E) : d'.E ⊆ d.E := by
  intro p hp
  by_contra hpE
  have hpD : p ∈ d'.D := by
    rw [ChartDisc.E_eq_D_union_γ] at hp
    rcases hp with hp | hp
    · exact hp
    · exact absurd (h hp) hpE
  obtain ⟨q, hq⟩ : (d'.E ∪ d.E)ᶜ.Nonempty := by
    rw [nonempty_compl]; exact (d'.isCompact_E.union d.isCompact_E).ne_univ
  exact ChartDisc.not_γ_subset_E d d' hpD hpE (fun h' => hq (Or.inl h'))
    (fun h' => hq (Or.inr h')) h

/-- Chart images of small balls form a neighbourhood basis. -/
theorem chart_nhds_basis (x : X) :
    (𝓝 x).HasBasis (fun r : ℝ => 0 < r ∧ closedBall (chartAt ℂ x x) r ⊆ (chartAt ℂ x).target)
      (fun r => (chartAt ℂ x).symm '' ball (chartAt ℂ x x) r) := by
  set φ := chartAt ℂ x
  have hb : (𝓝 (φ x)).HasBasis (fun r : ℝ => 0 < r ∧ closedBall (φ x) r ⊆ φ.target)
      (ball (φ x)) := by
    obtain ⟨ε, hε, hball⟩ := isOpen_iff.1 φ.open_target _ (mem_chart_target ℂ x)
    refine Metric.nhds_basis_ball.restrict fun r hr =>
      ⟨min r (ε / 2), lt_min hr (by linarith), ?_, ball_subset_ball (min_le_left _ _)⟩
    exact (closedBall_subset_ball (lt_of_le_of_lt (min_le_right _ _) (by linarith))).trans hball
  have := hb.map φ.symm
  rwa [φ.symm_map_nhds_eq (mem_chart_source ℂ x)] at this

/-- **A locally finite good cover of a non-compact Riemann surface.** -/
theorem exists_lfCover [T2Space X] [IsManifold 𝓘(ℂ) 1 X] [SecondCountableTopology X]
    [ConnectedSpace X] [NoncompactSpace X] :
    ∃ (ι : Type) (d : ι → ChartDisc X), (⋃ i, (d i).E = univ) ∧
      LocallyFinite (fun i => (d i).E) ∧
      (∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) ∧
      (∀ i j, i ≠ j → ¬ (d i).γ ⊆ (d j).E) := by
  classical
  haveI : LocallyCompactSpace X := ChartedSpace.locallyCompactSpace ℂ X
  -- 1. a locally finite cover by chart balls, and a shrinking of it
  obtain ⟨α, c, r, hpr, hcovB, hlfB⟩ :=
    refinement_of_locallyCompact_sigmaCompact_of_nhds_basis (fun x => chart_nhds_basis (X := X) x)
  set φ : α → OpenPartialHomeomorph X ℂ := fun a => chartAt ℂ (c a)
  set B : α → Set X := fun a => (φ a).symm '' ball (φ a (c a)) (r a)
  have hBsub : ∀ a, ball (φ a (c a)) (r a) ⊆ (φ a).target := fun a =>
    ball_subset_closedBall.trans (hpr a).2
  have hBopen : ∀ a, IsOpen (B a) := by
    intro a
    rw [show B a = (φ a).source ∩ φ a ⁻¹' ball (φ a (c a)) (r a) from
      (φ a).symm_image_eq_source_inter_preimage (hBsub a)]
    exact (φ a).isOpen_inter_preimage isOpen_ball
  have hBne : ∀ a, (B a).Nonempty := fun a =>
    ⟨c a, φ a (c a), mem_ball_self (hpr a).1, (φ a).left_inv (mem_chart_source ℂ (c a))⟩
  obtain ⟨v, hvcov, -, hvB⟩ := exists_subset_iUnion_closure_subset isClosed_univ hBopen
    (fun x _ => hlfB.point_finite x) (by rw [hcovB])
  have hBcpt : ∀ a, B a ⊆ (φ a).symm '' closedBall (φ a (c a)) (r a) := fun a =>
    image_mono ball_subset_closedBall
  have hvcpt : ∀ a, IsCompact (closure (v a)) := fun a =>
    ((isCompact_closedBall _ _).image_of_continuousOn
      ((φ a).continuousOn_symm.mono (hpr a).2)).of_isClosed_subset isClosed_closure
      ((hvB a).trans (hBcpt a))
  -- each closure sits in a strictly smaller ball
  have hlo : ∀ a, ∃ lo, 0 ≤ lo ∧ lo < r a ∧
      ∀ y ∈ closure (v a), y ∈ (φ a).source ∧ φ a y ∈ ball (φ a (c a)) lo := by
    intro a
    have hsrc : closure (v a) ⊆ (φ a).source := fun y hy => by
      obtain ⟨z, hz, rfl⟩ := hvB a hy
      exact (φ a).map_target (hBsub a hz)
    have hK : IsCompact (φ a '' closure (v a)) :=
      (hvcpt a).image_of_continuousOn ((φ a).continuousOn.mono hsrc)
    have hKb : φ a '' closure (v a) ⊆ ball (φ a (c a)) (r a) := by
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨z, hz, rfl⟩ := hvB a hy
      rwa [(φ a).right_inv (hBsub a hz)]
    obtain ⟨s, hs, hsK⟩ := exists_lt_subset_ball hK.isClosed hKb
    refine ⟨max s 0, le_max_right _ _, max_lt hs (hpr a).1, fun y hy => ⟨hsrc hy, ?_⟩⟩
    exact ball_subset_ball (le_max_left _ _) (hsK ⟨y, hy, rfl⟩)
  choose lo hlo0 hlor hlov using hlo
  -- 2. the family is countable and infinite: list it
  haveI : Countable α := countable_univ_iff.1 (hlfB.countable_univ hBne)
  haveI : Infinite α := by
    by_contra hfin
    rw [not_infinite_iff_finite] at hfin
    have hc : IsCompact (⋃ a, closure (v a)) := isCompact_iUnion hvcpt
    refine hc.ne_univ (eq_univ_of_forall fun y => ?_)
    obtain ⟨a, ha⟩ := mem_iUnion.1 (hvcov (mem_univ y))
    exact mem_iUnion.2 ⟨a, subset_closure ha⟩
  obtain ⟨hden⟩ := nonempty_denumerable α
  set e : ℕ ≃ α := (Denumerable.eqv α).symm
  set xs : ℕ → X := fun n => c (e n)
  set cc : ℕ → ℂ := fun n => chartAt ℂ (xs n) (xs n)
  -- generic radii, one at a time
  obtain ⟨ρ, hρ⟩ := exists_seq_of_step
    (P := fun n y => y ∈ Ioo (lo (e n)) (r (e n)))
    (Q := fun n prev y => ∀ k : Fin n,
      (chartCircle (xs n) (cc n) y ∩ chartCircle (xs k) (cc k) (prev k)).Finite)
    (fun n prev hprev => by
      have hσ : ∀ k : Fin n, 0 ≤ prev k := fun k => (hlo0 _).trans (hprev k).1.le
      have hy : ∀ k : Fin n, sphere (cc k) (prev k) ⊆ (chartAt ℂ (xs k)).target := fun k =>
        sphere_subset_closedBall.trans
          ((closedBall_subset_closedBall (hprev k).2.le).trans (hpr (e k)).2)
      obtain ⟨y, hy1, hy2⟩ := exists_generic_chartCircle (fun k : Fin n => xs k)
        (fun k => cc k) prev hσ hy (xs n) (cc n) (hlo0 (e n)) (hlor (e n)) (hpr (e n)).2
      exact ⟨y, hy1, hy2⟩)
  let d : ℕ → ChartDisc X := fun n =>
    { x := xs n, c := cc n, ρ := ρ n, b := r (e n)
      ρ_pos := lt_of_le_of_lt (hlo0 _) (hρ n).1.1
      ρ_lt_b := (hρ n).1.2
      closedBall_subset := (hpr (e n)).2 }
  have hEB : ∀ n, (d n).E ⊆ B (e n) := fun n => image_mono (closedBall_subset_ball (hρ n).1.2)
  have hlfE : LocallyFinite fun n => (d n).E :=
    (hlfB.comp_injective e.injective).subset hEB
  have hcovE : ∀ y, ∃ n, y ∈ (d n).E := by
    intro y
    obtain ⟨a, ha⟩ := mem_iUnion.1 (hvcov (mem_univ y))
    obtain ⟨hys, hyb⟩ := hlov a y (subset_closure ha)
    refine ⟨e.symm a, φ a y, ?_, ?_⟩
    · show φ a y ∈ closedBall (cc (e.symm a)) (ρ (e.symm a))
      have h1 := (hρ (e.symm a)).1.1
      simp only [cc, xs, Equiv.apply_symm_apply] at h1 ⊢
      exact ball_subset_closedBall (ball_subset_ball h1.le hyb)
    · show (chartAt ℂ (xs (e.symm a))).symm (φ a y) = y
      simp only [xs, Equiv.apply_symm_apply]
      exact (φ a).left_inv hys
  have hfinE : ∀ n m, n ≠ m → ((d n).γ ∩ (d m).γ).Finite := by
    intro n m hnm
    rcases lt_or_gt_of_ne hnm with h | h
    · rw [inter_comm]; exact (hρ m).2 ⟨n, h⟩
    · exact (hρ n).2 ⟨m, h⟩
  -- 3. keep the maximal discs
  let keep : ℕ → Prop := fun n => ∀ m, m ≠ n → (d n).E ⊆ (d m).E → (d m).E ⊆ (d n).E ∧ n < m
  refine ⟨{n // keep n}, fun i => d i.1, ?_, hlfE.comp_injective Subtype.val_injective,
    fun i j hij => hfinE i.1 j.1 fun h => hij (Subtype.ext h), ?_⟩
  · refine eq_univ_of_forall fun y => ?_
    set S : Set ℕ := {n | y ∈ (d n).E}
    have hSf : S.Finite := hlfE.point_finite y
    obtain ⟨n₀, hn₀⟩ := hcovE y
    obtain ⟨a, haS, hamax⟩ := hSf.exists_maximalFor (fun n => (d n).E) S ⟨n₀, hn₀⟩
    have hT : ∃ n, n ∈ S ∧ (d n).E = (d a).E := ⟨a, haS, rfl⟩
    set k := Nat.find hT
    obtain ⟨hkS, hka⟩ := Nat.find_spec hT
    have hkeep : keep k := by
      intro m hmk hsub
      have hmS : m ∈ S := hsub hkS
      have hma : (d m).E ⊆ (d a).E := hamax hmS (hka.symm.subset.trans hsub)
      refine ⟨hma.trans hka.symm.subset, lt_of_le_of_ne ?_ (Ne.symm hmk)⟩
      exact Nat.find_min' hT ⟨hmS, le_antisymm hma (hka.symm.subset.trans hsub)⟩
    exact mem_iUnion.2 ⟨⟨k, hkeep⟩, hkS⟩
  · intro i j hij hγ
    have hij' : i.1 ≠ j.1 := fun h => hij (Subtype.ext h)
    have hE := ChartDisc.E_subset_of_γ_subset (d j.1) (d i.1) hγ
    obtain ⟨hji, hlt⟩ := i.2 j.1 (Ne.symm hij') hE
    have hγ' : (d j.1).γ ⊆ (d i.1).E := (d j.1).γ_subset_E.trans hji
    obtain ⟨-, hlt'⟩ := j.2 i.1 hij' (ChartDisc.E_subset_of_γ_subset (d i.1) (d j.1) hγ')
    omega

end MathlibExt.Rado
