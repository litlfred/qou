/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Subdivide
import BraidKnotOctonion.Topology.PL.Braiding.UnrollRefine
import BraidKnotOctonion.Topology.PL.Braiding.PassDedges

set_option autoImplicit false

/-!
# A closed braid is isotopic to an angular one

`PolygonalLink.IsBraided.exists_angular` says that a closed braid with a component is Δ-equivalent
to an angular closed braid. Here we record that this angular closed braid has the same points: its
edges subdivide those of the given one (`PolygonalLink.IsBraided.exists_angular_good`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink
open GenBraid (repOf)

variable {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}

/-- Reordering the components and changing their first vertices keeps the directed edges. -/
lemma dedges_relabel (e : Fin L.k ≃ Fin L'.k) (r : Fin L.k → ℕ)
    (h : ∀ i, L'.comp (e i) = (L.comp i).rotateBy (r i)) : L'.dedges = L.dedges := by
  ext x
  constructor
  · rintro ⟨i, hi⟩
    obtain ⟨i, rfl⟩ := e.surjective i
    change x ∈ (L'.comp (e i)).dedges at hi
    rw [h, Polygon.dedges_rotateBy] at hi
    exact ⟨i, hi⟩
  · rintro ⟨i, hi⟩
    refine ⟨e i, ?_⟩
    show x ∈ (L'.comp (e i)).dedges
    rw [h, Polygon.dedges_rotateBy]
    exact hi

open Unroll in
/-- **The link of the refined components refines the link.** -/
theorem subdividedBy_refined (hk : L.k = L'.k)
    (hc : ∀ i' : Fin L'.k, L'.comp i' = refComp L (Fin.cast hk.symm i')) : SubdividedBy L L' := by
  have hc2 : ∀ i, L'.comp (Fin.cast hk i) = refComp L i := fun i => by rw [hc]; simp
  have mem : ∀ i, ∀ e ∈ (refComp L i).dedges, e ∈ L'.dedges := fun i e he =>
    ⟨Fin.cast hk i, by rw [hc2]; exact he⟩
  constructor
  · rintro _ ⟨i, j, rfl⟩
    -- the time of the vertex is a sample time
    have ht : ((j : ℝ) / ((L.comp i).n + 1)) ∈ refTimes L i :=
      refTimes_vertex L i (Finset.mem_image.2 ⟨j, Finset.mem_univ _, rfl⟩)
    have hr : ((j : ℝ) / ((L.comp i).n + 1)) ∈ range ((refTimes L i).orderEmbOfFin rfl) := by
      rw [Finset.range_orderEmbOfFin]; exact ht
    obtain ⟨a, ha⟩ := hr
    have hn := refComp_n L i
    refine ⟨_, mem i _ ⟨⟨a.1, by rw [hn]; exact a.2⟩, Prod.ext ?_ rfl⟩⟩
    refine Eq.symm ((Polygon.sample_v (L.comp i) (refTimes L i) _ _).trans ?_)
    simp only [Fin.eta]
    rw [ha]
    exact (L.comp i).param_vtime j
  · rintro _ ⟨i', j', rfl⟩
    have : ((L'.comp i').v j', (L'.comp i').v ((L'.comp i').next j')) ∈
        (refComp L (Fin.cast hk.symm i')).dedges := by rw [← hc]; exact ⟨j', rfl⟩
    obtain ⟨j, hj⟩ := this
    simp only at hj ⊢
    obtain ⟨e, τ, τ', h0, h1, h2, h3, h4, -⟩ := refComp_edge L _ j
    refine ⟨_, _, ⟨_, e, rfl⟩, τ, τ', h0, h1, h2, ?_, ?_⟩
    · exact (congrArg Prod.fst hj).trans h3
    · exact (congrArg Prod.snd hj).trans h4

open Unroll in
/-- **A graded link with a component has the directed edges of an angular closed braid.** -/
theorem PolygonalLink.IsGraded.exists_angular_dedges (hL : L.IsGraded) (hk : 0 < L.k) :
    ∃ (n M : ℕ) (hM : 3 ≤ M) (σ : Equiv.Perm (Fin n)) (d : ℕ → ℝ × ℝ)
      (D : Fin n → ℕ → ℝ × ℝ) (h : PassInjective M σ (angVert d D)),
      (∀ p k, k < M → 0 < (D p k).1) ∧ (∀ k, k < M → 0 < det2 (d k) (angDirNext M d k)) ∧
      SectorsDisjoint M d ∧ (passClosure M σ (angVert d D) hM h).dedges = L.dedges := by
  have hinj : PassInjective (per hL hk) (sig hL hk) (angVert (dir hk) (dat hL hk)) := by
    rw [angVert_fun]; exact passInjective_pv hL hk
  refine ⟨nS hL hk, per hL hk, three_le_per hL hk, sig hL hk, dir hk, dat hL hk, hinj,
    fun p k _ => dat_pos hL hk p k, fun k hk' => dir_step hL hk hk', sectorsDisjoint_dir hL hk, ?_⟩
  refine dedges_relabel (Equiv.ofBijective _ (cycBlk_bijective hL hk)).symm
    (fun i => start hL hk i + pss hL hk
      (repOf (sig hL hk) ((Equiv.ofBijective _ (cycBlk_bijective hL hk)).symm i)) * per hL hk)
    fun i => ?_
  have hg : cycBlk hL hk ((Equiv.ofBijective _ (cycBlk_bijective hL hk)).symm i) = i :=
    Equiv.ofBijective_apply_symm_apply _ _ i
  have := passComp_eq hL hk ((Equiv.ofBijective _ (cycBlk_bijective hL hk)).symm i)
  rw [hg] at this
  exact this

/-- **A closed braid with a component is subdivided by an angular one**, so it is isotopic to it
through closed braids (`SubdividedBy.good`). -/
theorem PolygonalLink.IsBraided.exists_angular_good (hL : L.IsBraided) (hk : 0 < L.k) :
    ∃ (m M : ℕ) (hM : 3 ≤ M) (σ : Equiv.Perm (Fin (m + 1))) (d : ℕ → ℝ × ℝ)
      (D : Fin (m + 1) → ℕ → ℝ × ℝ) (h : PassInjective M σ (angVert d D)),
      (∀ p k, k < M → 0 < (D p k).1) ∧ (∀ k, k < M → 0 < det2 (d k) (angDirNext M d k)) ∧
      SectorsDisjoint M d ∧ SubdividedBy L (passClosure M σ (angVert d D) hM h) := by
  obtain ⟨L', -, hk', hc⟩ := L.exists_refined
  have h1 := subdividedBy_refined hk' hc
  have hg := hL.isGraded_refined hk' hc
  obtain ⟨n, M, hM, σ, d, D, h, h2, h3, h4, h5⟩ := hg.exists_angular_dedges (hk' ▸ hk)
  -- there is a strand
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := by
    have he : ((L'.comp ⟨0, hk' ▸ hk⟩).v 0, _) ∈ L'.dedges := ⟨⟨0, hk' ▸ hk⟩, 0, rfl⟩
    rw [← h5, passClosure_dedges] at he
    obtain ⟨p, -⟩ := he
    exact ⟨n - 1, by have := p.isLt; omega⟩
  exact ⟨m, M, hM, σ, d, D, h, h2, h3, h4, by constructor <;> rw [h5]; exacts [h1.vtx, h1.edge]⟩

end QOU.MathlibExt.PL
