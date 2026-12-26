/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.Descending
import BraidKnotOctonion.Topology.PL.BraidClosure

set_option autoImplicit false

/-!
# The vertices of a link, and links without crossings

* `PolygonalLink.Vtx`, `vert`, `succ`: the vertices of a link and the step to the next vertex. The cycles of `succ`
  are the components (`numCycles_succ`), and two different edges meet only in a common vertex (`seg_meet`).
* `Shadow.deltaEquiv_of_injOn`: a link that the projection maps injectively into the plane is a link of a diagram without crossings, so
  it has the type of every tower with the same number of components.
* `isTower_type`: in particular a tower with `n` components has the type of the closure of the braid on `n` strands without
  letters.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Equiv MathlibExt.LinkDiagram CombinatorialMapEuler

namespace PolygonalLink

variable (L : PolygonalLink ℝ (Fin 3 → ℝ))

/-- The vertices of a link. -/
abbrev Vtx : Type := Σ i, Fin ((L.comp i).n + 1)

/-- The place of a vertex. -/
def vert (p : L.Vtx) : Fin 3 → ℝ := (L.comp p.1).v p.2

/-- The step to the next vertex. -/
def succ : Perm L.Vtx := Equiv.sigmaCongrRight fun i => finRotate ((L.comp i).n + 1)

lemma succ_mk (i : Fin L.k) (j : Fin ((L.comp i).n + 1)) : L.succ ⟨i, j⟩ = ⟨i, (L.comp i).next j⟩ := rfl

variable {L}

lemma vert_injective : Function.Injective L.vert := fun ⟨_, _⟩ ⟨_, _⟩ h => vertex_unique h

lemma dedges_eq_edgeSet : L.dedges = edgeSet L.vert fun p => L.vert (L.succ p) := by
  ext e
  constructor
  · rintro ⟨i, j, rfl⟩; exact ⟨⟨i, j⟩, rfl⟩
  · rintro ⟨⟨i, j⟩, rfl⟩; exact ⟨i, j, rfl⟩

lemma mem_dedges_vert (p : L.Vtx) : (L.vert p, L.vert (L.succ p)) ∈ L.dedges := ⟨p.1, p.2, rfl⟩

lemma vert_ne (p : L.Vtx) : L.vert p ≠ L.vert (L.succ p) := dedges_ne (mem_dedges_vert p)

/-- Two different edges meet only in a common vertex. -/
lemma seg_meet {p q : L.Vtx} (hpq : p ≠ q) {z : Fin 3 → ℝ} (h1 : z ∈ segment ℝ (L.vert p) (L.vert (L.succ p)))
    (h2 : z ∈ segment ℝ (L.vert q) (L.vert (L.succ q))) :
    (q = L.succ p ∧ z = L.vert q) ∨ (p = L.succ q ∧ z = L.vert p) := by
  rcases dedges_meet (mem_dedges_vert p) (mem_dedges_vert q)
    (fun e => hpq (vert_injective (congrArg Prod.fst e))) h1 h2 with ⟨e1, e2⟩ | ⟨e1, e2⟩
  · exact Or.inl ⟨vert_injective (e2.symm.trans e1), e2⟩
  · exact Or.inr ⟨vert_injective (e1.symm.trans e2), e1⟩

lemma seg_subset (p : L.Vtx) : segment ℝ (L.vert p) (L.vert (L.succ p)) ⊆ L.carrier :=
  segment_subset_carrier (mem_dedges_vert p)

lemma succ_iterate (s : ℕ) (i : Fin L.k) (j : Fin ((L.comp i).n + 1)) :
    L.succ^[s] ⟨i, j⟩ = ⟨i, (L.comp i).next^[s] j⟩ := by
  induction s with
  | zero => rfl
  | succ s ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]; rfl

lemma sameCycle_succ (p q : L.Vtx) : L.succ.SameCycle p q ↔ p.1 = q.1 := by
  constructor
  · rintro h
    obtain ⟨s, hs⟩ := h.exists_nat_pow_eq
    obtain ⟨i, j⟩ := p
    rw [Perm.coe_pow, succ_iterate] at hs
    rw [← hs]
  · obtain ⟨i, j⟩ := p
    obtain ⟨i', j'⟩ := q
    rintro (rfl : i = i')
    refine ⟨((L.comp i).n + 1 - j.val + j'.val : ℕ), ?_⟩
    rw [zpow_natCast, Perm.coe_pow, succ_iterate]
    congr 1
    refine Fin.ext ?_
    rw [Polygon.iterate_next_val]
    have h1 := j.isLt
    have h2 := j'.isLt
    rw [show j.val + ((L.comp i).n + 1 - j.val + j'.val) = j'.val + ((L.comp i).n + 1) by omega,
      Nat.add_mod_right, Nat.mod_eq_of_lt h2]

/-- **The cycles of the step are the components.** -/
theorem numCycles_succ : numCycles L.succ = L.k := by
  have e : Quotient (Perm.SameCycle.setoid L.succ) ≃ Fin L.k :=
    { toFun := Quotient.lift Sigma.fst fun p q h => (sameCycle_succ p q).1 h
      invFun := fun i => Quotient.mk _ ⟨i, 0⟩
      left_inv := fun x => by
        induction x using Quotient.ind with
        | _ p => exact Quotient.sound ((sameCycle_succ _ _).2 rfl)
      right_inv := fun _ => rfl }
  rw [numCycles, Fintype.card_congr e, Fintype.card_fin]

end PolygonalLink

open PolygonalLink

lemma exists_pr {u v : Fin 3 → ℝ} {z : ℝ × ℝ} (h : z ∈ segment ℝ (pr u) (pr v)) : ∃ x ∈ segment ℝ u v, pr x = z := by
  obtain ⟨s, t, hs, ht, h, rfl⟩ := h
  exact ⟨s • u + t • v, ⟨s, t, hs, ht, h, rfl⟩, by rw [map_add, map_smul, map_smul]⟩

/-- The diagram of a link without crossings. -/
noncomputable def flatShadow (L : PolygonalLink ℝ (Fin 3 → ℝ)) (h : InjOn pr L.carrier) : Shadow L.Vtx Empty where
  r p := pr (L.vert p)
  σ := L.succ
  a := Empty.elim
  c := Empty.elim
  ne p e := vert_ne p (h (seg_subset p (left_mem_segment ℝ _ _)) (seg_subset p (right_mem_segment ℝ _ _)) e)
  cross x := x.elim
  meet p q hpq _ z h1 h2 := by
    obtain ⟨x, hx, rfl⟩ := exists_pr h1
    obtain ⟨y, hy, e⟩ := exists_pr h2
    obtain rfl := h (seg_subset q hy) (seg_subset p hx) e
    rcases seg_meet hpq hx hy with ⟨e1, e2⟩ | ⟨e1, e2⟩
    · exact Or.inl ⟨e1, by rw [e2]⟩
    · exact Or.inr ⟨e1, by rw [e2]⟩
  clean x := x.elim
  apart x := x.elim

/-- **A link without crossings has the type of every tower** with the same number of components. -/
theorem deltaEquiv_of_injOn {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : InjOn pr L.carrier) {s : ℝ} (hs : s = 1 ∨ s = -1)
    {n : ℕ} (hn : n = L.k) {k : Fin n → ℕ} {p : Fin n → ℕ → Fin 3 → ℝ} {T : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hT : IsTower (ht s) k p T) : DeltaEquiv T L := by
  set D := flatShadow L hL with hD
  have hnext : D.next ∅ = L.succ := by
    ext1 v; exact Shadow.next_other (D := D) fun x => x.elim
  have hc : numCycles (D.next ∅) = n := by rw [hnext, numCycles_succ, hn]
  have hf : ∀ (ε : Empty → Bool) h, D.Fits ∅ ε h := fun _ _ x => x.elim
  have hlift : D.IsLift ∅ (fun p => L.vert p 2) L := by
    have e : ∀ p, D.lift (fun p => L.vert p 2) p = L.vert p := fun p => above_pr _
    unfold Shadow.IsLift
    rw [hnext, dedges_eq_edgeSet]
    simp only [e]; congr 1; funext p; exact (e p).symm
  obtain ⟨ε, h, -, -, h1, h2⟩ := D.exists_descending ∅
  subst hc
  rcases hs with rfl | rfl
  · obtain ⟨L', hL'⟩ := Shadow.exists_isLift (hf ε h)
    obtain ⟨k', p', hT'⟩ := h1 L' hL'
    exact Relation.EqvGen.trans _ _ _ (hT.deltaEquiv (by norm_num) hT') (hL'.deltaEquiv hlift (hf ε _) (hf ε _))
  · obtain ⟨L', hL'⟩ := Shadow.exists_isLift (hf ε fun v => -h v)
    obtain ⟨k', p', hT'⟩ := h2 L' hL'
    exact Relation.EqvGen.trans _ _ _ (hT.deltaEquiv (by norm_num) hT') (hL'.deltaEquiv hlift (hf ε _) (hf ε _))

/-! ## The closure of the braid without letters -/

namespace GeomBraid

lemma closureLink_nil_height {n : ℕ} {x : Fin 3 → ℝ} (hx : x ∈ (closureLink (n := n) []).carrier) : x 2 = 0 := by
  have hv : ∀ (p : Fin n) (k : ℕ) (u : ℝ), pt (n := n) [] p k u 2 = 0 := fun p k u => by
    unfold pt; rw [if_neg (by simp)]; rfl
  obtain ⟨e, he, hx⟩ := mem_carrier.1 hx
  obtain ⟨i, j, rfl⟩ := he
  obtain ⟨u, v, -, -, -, rfl⟩ := hx
  have h1 : ∀ j, ((closureLink (n := n) []).comp i).v j 2 = 0 := fun j => by
    exact hv ((endPerm (n := n) [] ^ (j.val / passLen (n := n) [])) (repOf (n := n) [] i)) (j.val % passLen (n := n) []) 0
  change u * ((closureLink (n := n) []).comp i).v j 2 + v * ((closureLink (n := n) []).comp i).v (((closureLink (n := n) []).comp i).next j) 2 = 0
  rw [h1, h1, mul_zero, mul_zero, add_zero]

lemma closureLink_nil_injOn (n : ℕ) : InjOn pr (closureLink (n := n) []).carrier := fun x hx y hy h => by
  rw [← above_pr x, ← above_pr y, h, closureLink_nil_height hx, closureLink_nil_height hy]

lemma closureLink_nil_k (n : ℕ) : (closureLink (n := n) []).k = n := by
  have h : endPerm (n := n) [] = 1 := rfl
  rw [closureLink_k, reps, Finset.filter_true_of_mem, Finset.card_univ, Fintype.card_fin]
  intro r _ s hs
  rw [h, Perm.sameCycle_one] at hs
  exact hs.le

/-- **A tower with `n` components has the type of the closure of the braid on `n` strands without letters.** -/
theorem isTower_type {s : ℝ} (hs : s = 1 ∨ s = -1) {n : ℕ} {k : Fin n → ℕ} {p : Fin n → ℕ → Fin 3 → ℝ}
    {T : PolygonalLink ℝ (Fin 3 → ℝ)} (hT : IsTower (ht s) k p T) : DeltaEquiv T (closureLink (n := n) []) :=
  deltaEquiv_of_injOn (closureLink_nil_injOn n) hs (closureLink_nil_k n).symm hT

end GeomBraid

end QOU.MathlibExt.PL
