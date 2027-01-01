/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLListPolygon
import BraidKnotOctonion.Topology.PL.PieceInjective

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# A polygonal link as a set of directed edges

A polygonal link lists its components and, in each, its vertices from a chosen first one. What
does not depend on these choices is the set of **directed edges** `(v, next v)`. This file shows
that nothing else matters, and how the set changes when a point is inserted on an edge.

## What is a DEFINITION here

* `PolygonalLink.dedges L` : the set of pairs (vertex, next vertex) of the link `L`.

## What is a THEOREM here

* `PolygonalLink.vertex_unique` : a vertex lies in one component, at one index.
* `PolygonalLink.deltaEquiv_of_dedges_eq` : **links with the same directed edges are
  Δ-equivalent**, by one relabelling.
* `PolygonalLink.exists_insert` : inserting a point of the open segment `(a, b)` on a directed
  edge `(a, b)` gives a Δ-equivalent link.
* `PolygonalLink.exists_refine` : the same for finitely many points on every edge at once.

Scalars: any ordered commutative ring `𝕜`, and any module without zero divisors. The order is
needed to speak of segments.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [NoZeroSMulDivisors 𝕜 E]

namespace Polygon

variable (P : Polygon 𝕜 E)

lemma next_val_eq_mod (i : Fin (P.n + 1)) : (P.next i).val = (i.val + 1) % (P.n + 1) := by
  rw [next_val]
  have := i.isLt
  split_ifs with h
  · rw [h, Nat.mod_self]
  · rw [Nat.mod_eq_of_lt (by omega)]

lemma iterate_next_val (s : ℕ) (i : Fin (P.n + 1)) :
    (P.next^[s] i).val = (i.val + s) % (P.n + 1) := by
  induction s with
  | zero => simp [Nat.mod_eq_of_lt i.isLt]
  | succ s ih => rw [Function.iterate_succ_apply', next_val_eq_mod, ih, Nat.mod_add_mod]; congr 1

lemma iterate_next_eq_self (s : ℕ) (i : Fin (P.n + 1)) :
    P.next^[s] i = i ↔ (P.n + 1) ∣ s := by
  rw [Fin.ext_iff, iterate_next_val]
  constructor
  · intro h
    have h1 : (i.val + s) ≡ i.val + 0 [MOD P.n + 1] := by
      show _ % _ = _ % _
      rw [h, add_zero, Nat.mod_eq_of_lt i.isLt]
    exact (Nat.modEq_zero_iff_dvd).1 (Nat.ModEq.add_left_cancel' _ h1)
  · rintro ⟨k, rfl⟩
    rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt i.isLt]

/-- The vertices of a re-indexed polygon. -/
lemma rotateBy_spec (r : ℕ) : ∃ h : (P.rotateBy r).n = P.n, ∀ i,
    (P.rotateBy r).v i = P.v (P.next^[r] (Fin.cast (by rw [h]) i)) := by
  induction r with
  | zero => exact ⟨rfl, fun i => rfl⟩
  | succ r ih =>
    obtain ⟨h, hv⟩ := ih
    refine ⟨h, fun i => ?_⟩
    show (P.rotateBy r).v ((P.rotateBy r).next i) = _
    rw [hv, Function.iterate_succ_apply]
    congr 2
    refine Fin.ext ?_
    rw [Fin.coe_cast, next_val_eq_mod, next_val_eq_mod]
    show (i.val + 1) % ((P.rotateBy r).n + 1) = (i.val + 1) % (P.n + 1)
    exact congrArg (fun k => (i.val + 1) % (k + 1)) h

/-- The directed edges of a polygon. -/
def dedges : Set (E × E) := {e | ∃ j, e = (P.v j, P.v (P.next j))}

lemma dedges_rotateBy (r : ℕ) : (P.rotateBy r).dedges = P.dedges := by
  induction r with
  | zero => rfl
  | succ r ih =>
    rw [← ih]
    ext e
    constructor
    · rintro ⟨j, rfl⟩; exact ⟨(P.rotateBy r).next j, rfl⟩
    · rintro ⟨j, rfl⟩
      obtain ⟨j, rfl⟩ := (P.rotateBy r).next_surjective j
      exact ⟨j, rfl⟩

lemma dedges_eq : P.dedges =
    {e | ∃ k : Fin P.n, e = (P.v k.castSucc, P.v k.succ)} ∪ {(P.v (Fin.last _), P.v 0)} := by
  ext e
  constructor
  · rintro ⟨j, rfl⟩
    induction j using Fin.lastCases with
    | last => right; rw [P.next_last]; rfl
    | cast k => left; exact ⟨k, by rw [P.next_castSucc_lt]⟩
  · rintro (⟨k, rfl⟩ | rfl)
    · exact ⟨k.castSucc, by rw [P.next_castSucc_lt]⟩
    · exact ⟨Fin.last _, by rw [P.next_last]⟩

lemma dedges_subdivideLast (c : E) : (P.subdivideLast c).dedges =
    {e | ∃ k : Fin P.n, e = (P.v k.castSucc, P.v k.succ)} ∪
      {(P.v (Fin.last _), c), (c, P.v 0)} := by
  set Q := P.subdivideLast c
  have vO : ∀ i : Fin (P.n + 1), Q.v i.castSucc = P.v i := fun i => by simp [Q, subdivideLast]
  have vL : Q.v (Fin.last (P.n + 1)) = c := by simp [Q, subdivideLast]
  rw [Q.dedges_eq]
  ext e
  constructor
  · rintro (⟨k, rfl⟩ | rfl)
    · change Fin (P.n + 1) at k
      induction k using Fin.lastCases with
      | last => right; left; rw [vO, Fin.succ_last]; exact Prod.ext rfl vL
      | cast k => left; exact ⟨k, by rw [vO, Fin.succ_castSucc, vO]⟩
    · right; right; exact Prod.ext vL (vO 0)
  · rintro (⟨k, rfl⟩ | rfl | rfl)
    · left
      refine ⟨(k.castSucc : Fin (P.n + 1)), ?_⟩
      rw [vO, Fin.succ_castSucc, vO]
    · left
      refine ⟨(Fin.last P.n : Fin (P.n + 1)), ?_⟩
      rw [vO, Fin.succ_last]; exact Prod.ext rfl vL.symm
    · right; exact Prod.ext vL.symm (vO 0).symm

end Polygon

namespace PolygonalLink

variable (L L' : PolygonalLink 𝕜 E)

/-- **The directed edges of a link**: the pairs (vertex, next vertex). -/
def dedges : Set (E × E) :=
  {e | ∃ i j, e = ((L.comp i).v j, (L.comp i).v ((L.comp i).next j))}

variable {L L'}

lemma mem_dedges {e : E × E} : e ∈ L.dedges ↔ ∃ i, e ∈ (L.comp i).dedges := Iff.rfl

/-- **A vertex lies in one component, at one index.** -/
theorem vertex_unique {i i' : Fin L.k} {j : Fin ((L.comp i).n + 1)}
    {j' : Fin ((L.comp i').n + 1)} (h : (L.comp i).v j = (L.comp i').v j') :
    (⟨i, j⟩ : Σ i, Fin ((L.comp i).n + 1)) = ⟨i', j'⟩ := by
  by_cases hi : i = i'
  · subst hi
    rw [(L.simple i).1 h]
  · exact absurd ((L.comp i').vertex_mem_carrier j')
      (h ▸ Set.disjoint_left.1 (L.disjoint hi) ((L.comp i).vertex_mem_carrier j))

/-- The first vertex of a directed edge determines the edge. -/
theorem dedges_fst_unique {a b b' : E} (h : (a, b) ∈ L.dedges) (h' : (a, b') ∈ L.dedges) :
    b = b' := by
  obtain ⟨i, j, e⟩ := h
  obtain ⟨i', j', e'⟩ := h'
  simp only [Prod.mk.injEq] at e e'
  have := vertex_unique (e.1.symm.trans e'.1)
  cases this
  rw [e.2, e'.2]

lemma dedges_ne {a b : E} (h : (a, b) ∈ L.dedges) : a ≠ b := by
  obtain ⟨i, j, e⟩ := h
  simp only [Prod.mk.injEq] at e
  rw [e.1, e.2]
  intro h
  exact (L.comp i).next_ne j ((L.simple i).1 h).symm

lemma segment_subset_carrier {a b : E} (h : (a, b) ∈ L.dedges) :
    segment 𝕜 a b ⊆ L.carrier := by
  obtain ⟨i, j, e⟩ := h
  simp only [Prod.mk.injEq] at e
  rw [e.1, e.2]
  exact ((L.comp i).edge_subset_carrier j).trans (L.comp_carrier_subset i)

/-- The points of a link are the points of its edges. -/
lemma mem_carrier {x : E} : x ∈ L.carrier ↔ ∃ e ∈ L.dedges, x ∈ segment 𝕜 e.1 e.2 := by
  constructor
  · intro hx
    simp only [carrier, Polygon.carrier, mem_iUnion] at hx
    obtain ⟨i, j, hx⟩ := hx
    exact ⟨_, ⟨i, j, rfl⟩, hx⟩
  · rintro ⟨e, he, hx⟩
    exact segment_subset_carrier (a := e.1) (b := e.2) he hx

/-- Following the directed edges from a common vertex gives the same vertices. -/
lemma exists_follow (h : L.dedges = L'.dedges) (i : Fin L.k) :
    ∃ (i' : Fin L'.k) (j' : Fin ((L'.comp i').n + 1)), ∀ s,
      (L.comp i).v ((L.comp i).next^[s] 0) = (L'.comp i').v ((L'.comp i').next^[s] j') := by
  have key : ∀ j, ∃ (i' : Fin L'.k) (j' : Fin ((L'.comp i').n + 1)),
      (L.comp i).v j = (L'.comp i').v j' ∧
      (L.comp i).v ((L.comp i).next j) = (L'.comp i').v ((L'.comp i').next j') := by
    intro j
    have : ((L.comp i).v j, (L.comp i).v ((L.comp i).next j)) ∈ L'.dedges := h ▸ ⟨i, j, rfl⟩
    obtain ⟨i', j', e⟩ := this
    exact ⟨i', j', congrArg Prod.fst e, congrArg Prod.snd e⟩
  obtain ⟨i', j', h0, -⟩ := key 0
  refine ⟨i', j', fun s => ?_⟩
  induction s with
  | zero => exact h0
  | succ s ih =>
    obtain ⟨i'', j'', h1, h2⟩ := key ((L.comp i).next^[s] 0)
    have := vertex_unique (h1.symm.trans ih)
    cases this
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', h2]

/-- Components of links with the same directed edges agree up to rotation. -/
lemma exists_rotateBy (h : L.dedges = L'.dedges) (i : Fin L.k) :
    ∃ (i' : Fin L'.k) (r : ℕ), L'.comp i' = (L.comp i).rotateBy r := by
  obtain ⟨i', j', hs⟩ := exists_follow h i
  have hn : (L'.comp i').n = (L.comp i).n := by
    have h1 : ∀ s, ((L.comp i).n + 1) ∣ s ↔ ((L'.comp i').n + 1) ∣ s := fun s => by
      rw [← (L.comp i).iterate_next_eq_self s 0, ← (L'.comp i').iterate_next_eq_self s j',
        ← (L.simple i).1.eq_iff, ← (L'.simple i').1.eq_iff, hs s]
      have := hs 0
      simp only [Function.iterate_zero, id] at this
      rw [this]
    have := Nat.dvd_antisymm ((h1 _).2 dvd_rfl) ((h1 _).1 dvd_rfl)
    omega
  refine ⟨i', (L.comp i).n + 1 - j'.val, ?_⟩
  obtain ⟨hr, hv⟩ := (L.comp i).rotateBy_spec ((L.comp i).n + 1 - j'.val)
  refine Polygon.ext' (hn.trans hr.symm) fun t => ?_
  rw [hv]
  have e : (L.comp i).next^[(L.comp i).n + 1 - j'.val]
      (Fin.cast (congrArg (· + 1) hr) (Fin.cast (congrArg (· + 1) (hn.trans hr.symm)) t)) =
      (L.comp i).next^[t.val + ((L.comp i).n + 1 - j'.val)] 0 := by
    refine Fin.ext ?_
    rw [Polygon.iterate_next_val, Polygon.iterate_next_val]
    simp
  rw [e, hs]
  congr 1
  refine Fin.ext ?_
  rw [Polygon.iterate_next_val]
  have h1 := j'.isLt
  have h2 := t.isLt
  rw [show j'.val + (t.val + ((L.comp i).n + 1 - j'.val)) = t.val + ((L'.comp i').n + 1) by omega,
    Nat.add_mod_right, Nat.mod_eq_of_lt h2]

/-- **Links with the same directed edges are Δ-equivalent**, by one relabelling. -/
theorem deltaEquiv_of_dedges_eq (h : L.dedges = L'.dedges) : DeltaEquiv L L' := by
  have inj : ∀ {L L' : PolygonalLink 𝕜 E} (f : Fin L.k → Fin L'.k) (r : Fin L.k → ℕ),
      (∀ i, L'.comp (f i) = (L.comp i).rotateBy (r i)) → Function.Injective f := by
    intro L L' f r hf i₁ i₂ hi
    by_contra hne
    have h1 := hf i₁
    rw [hi, hf i₂] at h1
    have h2 := congrArg Polygon.carrier h1
    rw [Polygon.carrier_rotateBy, Polygon.carrier_rotateBy] at h2
    exact Set.disjoint_left.1 (L.disjoint hne) ((L.comp i₁).vertex_mem_carrier 0)
      (h2 ▸ (L.comp i₁).vertex_mem_carrier 0)
  choose f r hf using exists_rotateBy h
  choose g r' hg using exists_rotateBy h.symm
  have hfi := inj f r hf
  have hgi := inj g r' hg
  have hcard : Fintype.card (Fin L.k) = Fintype.card (Fin L'.k) :=
    le_antisymm (Fintype.card_le_of_injective f hfi) (Fintype.card_le_of_injective g hgi)
  have hbij := (Fintype.bijective_iff_injective_and_card f).2 ⟨hfi, hcard⟩
  exact Relation.EqvGen.rel _ _ (Move.relabel L L' (Equiv.ofBijective f hbij) r hf)

/-! ## Inserting points on an edge -/

/-- The link `L` with component `m` started `r` vertices later. -/
def rotateOne (L : PolygonalLink 𝕜 E) (m : Fin L.k) (r : ℕ) : PolygonalLink 𝕜 E where
  k := L.k
  comp i := (L.comp i).rotateBy (if i = m then r else 0)
  simple i := (L.comp i).isSimple_rotateBy (L.simple i) _
  disjoint i j hij := by
    show Disjoint (Polygon.carrier _) (Polygon.carrier _)
    rw [Polygon.carrier_rotateBy, Polygon.carrier_rotateBy]
    exact L.disjoint hij

lemma dedges_rotateOne (L : PolygonalLink 𝕜 E) (m : Fin L.k) (r : ℕ) :
    (L.rotateOne m r).dedges = L.dedges := by
  ext e
  simp only [mem_dedges]
  exact exists_congr fun i => by
    show e ∈ ((L.comp i).rotateBy _).dedges ↔ _
    rw [Polygon.dedges_rotateBy]

lemma openSegment_facts {a b c : E} (hab : a ≠ b) (hc : c ∈ openSegment 𝕜 a b) :
    c ≠ a ∧ c ≠ b ∧ segment 𝕜 a c ∩ segment 𝕜 c b ⊆ {c} := by
  obtain ⟨p, q, hp, hq, hpq, rfl⟩ := hc
  have hd : b - a ≠ 0 := sub_ne_zero.2 hab.symm
  have hp' : p = 1 - q := by linarith
  subst hp'
  have key : ∀ x y : 𝕜, x • (b - a) = y • (b - a) → x = y := fun x y h => by
    have : (x - y) • (b - a) = 0 := by rw [sub_smul, h, sub_self]
    rcases eq_zero_or_eq_zero_of_smul_eq_zero this with h | h
    · linarith
    · exact absurd h hd
  refine ⟨fun h => ?_, fun h => ?_, ?_⟩
  · have := key q 0 (by
      have := sub_eq_zero.2 h
      rw [zero_smul, ← this]; module)
    linarith
  · have := key (1 - q) 0 (by
      have := sub_eq_zero.2 h.symm
      rw [zero_smul, ← this]; module)
    linarith
  · rintro x ⟨⟨s, s', hs, hs', hss, hx⟩, ⟨t, t', ht, ht', htt, hx'⟩⟩
    have e1 : s = 1 - s' := by linarith
    have e2 : t = 1 - t' := by linarith
    subst e1 e2
    have h1 := key (s' * q) ((1 - t') * q + t') (by
      have := sub_eq_zero.2 (hx.trans hx'.symm)
      rw [← sub_eq_zero, ← this]; module)
    have h3 : s' = 1 := by nlinarith
    rw [mem_singleton_iff, ← hx, h3]; module

/-- **The Δ-move on the directed edges**: the edge `(a, b)` is replaced by `(a, c), (c, b)` when the
triangle `a, b, c` meets the link only in `[a, b]`. -/
theorem exists_delta (L : PolygonalLink 𝕜 E) {a b c : E} (hab : (a, b) ∈ L.dedges)
    (hca : c ≠ a) (hcb : c ≠ b) (hseg : segment 𝕜 a c ∩ segment 𝕜 c b ⊆ {c})
    (hT : ∀ e ∈ L.dedges, convexHull 𝕜 {a, b, c} ∩ segment 𝕜 e.1 e.2 ⊆ segment 𝕜 a b) :
    ∃ L' : PolygonalLink 𝕜 E, DeltaEquiv L L' ∧
      L'.dedges = (L.dedges \ {(a, b)}) ∪ {(a, c), (c, b)} := by
  obtain ⟨m, j, e⟩ := id hab
  simp only [Prod.mk.injEq] at e
  -- start component `m` right after the edge
  set M := L.rotateOne m (j.val + 1)
  have hM : M.dedges = L.dedges := L.dedges_rotateOne m _
  have hdM : DeltaEquiv L M := deltaEquiv_of_dedges_eq hM.symm
  obtain ⟨hr, hv⟩ := (L.comp m).rotateBy_spec (j.val + 1)
  have hcm : M.comp m = (L.comp m).rotateBy (j.val + 1) := by
    show (L.comp m).rotateBy (if m = m then _ else _) = _
    rw [if_pos rfl]
  have hb : (M.comp m).v 0 = b := by
    rw [hcm, hv, e.2]
    congr 1
    refine Fin.ext ?_
    rw [Polygon.iterate_next_val, Polygon.next_val_eq_mod]; simp
  have ha : (M.comp m).v (Fin.last _) = a := by
    rw [hcm, hv, e.1]
    congr 1
    refine Fin.ext ?_
    rw [Polygon.iterate_next_val]
    have := j.isLt
    simp only [Fin.coe_cast, Fin.val_last, hr]
    rw [show (L.comp m).n + (j.val + 1) = j.val + ((L.comp m).n + 1) by omega, Nat.add_mod_right,
      Nat.mod_eq_of_lt this]
  have habM : (a, b) ∈ M.dedges := hM ▸ hab
  have htri : convexHull 𝕜 {(M.comp m).v (Fin.last _), (M.comp m).v 0, c} ∩ M.carrier =
      segment 𝕜 ((M.comp m).v (Fin.last _)) ((M.comp m).v 0) := by
    rw [ha, hb]
    refine Subset.antisymm ?_ fun x hx => ⟨?_, segment_subset_carrier habM hx⟩
    · rintro x ⟨hx, hx'⟩
      obtain ⟨e, he, hxe⟩ := mem_carrier.1 hx'
      exact hT e (hM ▸ he) ⟨hx, hxe⟩
    rw [← convexHull_pair] at hx
    exact convexHull_mono (by rintro x (rfl | rfl) <;> simp) hx
  refine ⟨M.deltaMove m c (by rw [ha]; exact hca) (by rw [hb]; exact hcb)
    (by rw [ha, hb]; exact hseg) htri,
    Relation.EqvGen.trans _ _ _ hdM (Relation.EqvGen.rel _ _ (M.move_deltaMove m c _ _ _ _)), ?_⟩
  rw [← hM]
  ext x
  have hupd : ∀ i, (M.deltaMove m c (by rw [ha]; exact hca) (by rw [hb]; exact hcb)
    (by rw [ha, hb]; exact hseg) htri).comp i =
      Function.update M.comp m ((M.comp m).subdivideLast c) i := fun _ => rfl
  have h1 : x ∈ ((M.comp m).subdivideLast c).dedges ↔
      x ∈ (M.comp m).dedges \ {(a, b)} ∪ {(a, c), (c, b)} := by
    rw [Polygon.dedges_subdivideLast, Polygon.dedges_eq, ha, hb]
    simp only [mem_union, mem_diff, mem_singleton_iff]
    constructor
    · rintro (⟨k, hk⟩ | h)
      · refine Or.inl ⟨Or.inl ⟨k, hk⟩, fun h => ?_⟩
        have := (M.simple m).1 ((congrArg Prod.fst (hk.symm.trans h)).trans ha.symm)
        exact Fin.castSucc_ne_last k this
      · exact Or.inr h
    · rintro (⟨h | h, h'⟩ | h)
      · exact Or.inl h
      · exact absurd h h'
      · exact Or.inr h
  constructor
  · rintro ⟨i, hi⟩
    change x ∈ Polygon.dedges _ at hi
    rw [hupd] at hi
    by_cases him : i = m
    · replace him := him.symm; subst him
      rw [Function.update_self] at hi
      rcases h1.1 hi with ⟨h, h'⟩ | h
      · exact Or.inl ⟨⟨m, h⟩, h'⟩
      · exact Or.inr h
    · rw [Function.update_of_ne him] at hi
      refine Or.inl ⟨⟨i, hi⟩, ?_⟩
      intro hx
      obtain ⟨j', e'⟩ := hi
      rw [hx] at e'
      have := vertex_unique (ha.trans (congrArg Prod.fst e'))
      exact him (congrArg Sigma.fst this).symm
  · have back : x ∈ (M.comp m).dedges \ {(a, b)} ∪ {(a, c), (c, b)} →
        x ∈ (M.deltaMove m c (by rw [ha]; exact hca) (by rw [hb]; exact hcb)
          (by rw [ha, hb]; exact hseg) htri).dedges := fun h =>
      mem_dedges.2 ⟨m, by rw [hupd, Function.update_self]; exact h1.2 h⟩
    rintro (⟨⟨i, hi⟩, h'⟩ | h)
    · by_cases him : i = m
      · replace him := him.symm; subst him; exact back (Or.inl ⟨hi, h'⟩)
      · exact mem_dedges.2 ⟨i, by rw [hupd, Function.update_of_ne him]; exact hi⟩
    · exact back (Or.inr h)

/-- **Inserting a point of an edge.** -/
theorem exists_insert (L : PolygonalLink 𝕜 E) {a b c : E} (hab : (a, b) ∈ L.dedges)
    (hc : c ∈ openSegment 𝕜 a b) : ∃ L' : PolygonalLink 𝕜 E, DeltaEquiv L L' ∧
      L'.dedges = (L.dedges \ {(a, b)}) ∪ {(a, c), (c, b)} := by
  obtain ⟨hca, hcb, hseg⟩ := openSegment_facts (dedges_ne hab) hc
  have hhull : convexHull 𝕜 {a, b, c} = segment 𝕜 a b := by
    apply Subset.antisymm
    · refine convexHull_min ?_ (convex_segment a b)
      rintro x (rfl | rfl | rfl)
      · exact left_mem_segment 𝕜 _ _
      · exact right_mem_segment 𝕜 _ _
      · exact openSegment_subset_segment 𝕜 _ _ hc
    · rw [← convexHull_pair]
      exact convexHull_mono (by rintro x (rfl | rfl) <;> simp)
  exact L.exists_delta hab hca hcb hseg (fun _ _ => by rw [hhull]; exact inter_subset_left)

/-- The directed edges `(c 0, c 1), …, (c d, c (d + 1))` of a chain of points. -/
def chainEdges (d : ℕ) (c : ℕ → E) : Set (E × E) := {e | ∃ i ≤ d, e = (c i, c (i + 1))}

/-- **Inserting `d` points on one edge**, listed from its start to its end. -/
theorem exists_insert_chain (L : PolygonalLink 𝕜 E) (d : ℕ) (c : ℕ → E)
    (hab : (c 0, c (d + 1)) ∈ L.dedges)
    (hc : ∀ i, 1 ≤ i → i ≤ d → c i ∈ openSegment 𝕜 (c 0) (c (i + 1))) :
    ∃ L' : PolygonalLink 𝕜 E, DeltaEquiv L L' ∧
      L'.dedges = (L.dedges \ {(c 0, c (d + 1))}) ∪ chainEdges d c := by
  induction d generalizing L with
  | zero =>
    refine ⟨L, Relation.EqvGen.refl _, ?_⟩
    ext x
    simp only [chainEdges, mem_union, mem_diff, mem_singleton_iff, mem_setOf_eq]
    constructor
    · intro h
      by_cases hx : x = (c 0, c (0 + 1))
      · exact Or.inr ⟨0, le_rfl, hx⟩
      · exact Or.inl ⟨h, hx⟩
    · rintro (h | ⟨i, hi, rfl⟩)
      · exact h.1
      · obtain rfl : i = 0 := by omega
        exact hab
  | succ d ih =>
    obtain ⟨L₁, h1, e1⟩ := L.exists_insert hab (hc (d + 1) (by omega) le_rfl)
    obtain ⟨L₂, h2, e2⟩ := ih L₁ (by rw [e1]; right; left; rfl)
      (fun i hi hi' => hc i hi (by omega))
    refine ⟨L₂, Relation.EqvGen.trans _ _ _ h1 h2, ?_⟩
    have hne : (c (d + 1), c (d + 1 + 1)) ≠ (c 0, c (d + 1)) := fun h =>
      (openSegment_facts (dedges_ne hab) (hc (d + 1) (by omega) le_rfl)).1 (congrArg Prod.fst h)
    have hnew : (c 0, c (d + 1)) ∉ L.dedges := fun h =>
      (openSegment_facts (dedges_ne hab) (hc (d + 1) (by omega) le_rfl)).2.1
        (dedges_fst_unique h hab)
    rw [e2, e1]
    ext x
    simp only [chainEdges, mem_union, mem_diff, mem_singleton_iff, mem_insert_iff, mem_setOf_eq]
    constructor
    · rintro (⟨h | h | h, h'⟩ | ⟨i, hi, h⟩)
      · exact Or.inl h
      · exact absurd h h'
      · exact Or.inr ⟨d + 1, le_rfl, h⟩
      · exact Or.inr ⟨i, by omega, h⟩
    · rintro (h | ⟨i, hi, h⟩)
      · exact Or.inl ⟨Or.inl h, fun h' => hnew (h' ▸ h.1)⟩
      · rcases Nat.lt_or_ge i (d + 1) with hlt | hge
        · exact Or.inr ⟨i, by omega, h⟩
        · obtain rfl : i = d + 1 := by omega
          exact Or.inl ⟨Or.inr (Or.inr h), fun h' => hne (h.symm.trans h')⟩

lemma dedges_finite (L : PolygonalLink 𝕜 E) : L.dedges.Finite := by
  have : L.dedges = Set.range fun x : Σ i, Fin ((L.comp i).n + 1) =>
      ((L.comp x.1).v x.2, (L.comp x.1).v ((L.comp x.1).next x.2)) := by
    ext e
    constructor
    · rintro ⟨i, j, rfl⟩; exact ⟨⟨i, j⟩, rfl⟩
    · rintro ⟨⟨i, j⟩, rfl⟩; exact ⟨i, j, rfl⟩
  rw [this]
  exact Set.finite_range _

/-- **Inserting points on every edge at once.** On the directed edge `e` the points
`c e 1, …, c e (d e)` are inserted, in this order. -/
theorem exists_refine (L : PolygonalLink 𝕜 E) (d : E × E → ℕ) (c : E × E → ℕ → E)
    (h0 : ∀ e ∈ L.dedges, c e 0 = e.1) (h1 : ∀ e ∈ L.dedges, c e (d e + 1) = e.2)
    (hc : ∀ e ∈ L.dedges, ∀ i, 1 ≤ i → i ≤ d e → c e i ∈ openSegment 𝕜 (c e 0) (c e (i + 1))) :
    ∃ L' : PolygonalLink 𝕜 E, DeltaEquiv L L' ∧
      L'.dedges = {x | ∃ e ∈ L.dedges, x ∈ chainEdges (d e) (c e)} := by
  have key : ∀ S : Set (E × E), S.Finite → S ⊆ L.dedges →
      ∃ L' : PolygonalLink 𝕜 E, DeltaEquiv L L' ∧
        L'.dedges = (L.dedges \ S) ∪ {x | ∃ e ∈ S, x ∈ chainEdges (d e) (c e)} := by
    intro S hSf
    induction S, hSf using Set.Finite.induction_on with
    | empty => exact fun _ => ⟨L, Relation.EqvGen.refl _, by simp⟩
    | @insert e S heS _ ih =>
      intro hS
      rw [insert_subset_iff] at hS
      obtain ⟨M, hd, hM⟩ := ih hS.2
      have he : (c e 0, c e (d e + 1)) = e := Prod.ext (h0 e hS.1) (h1 e hS.1)
      have heM : e ∈ M.dedges := by
        rw [hM]; exact Or.inl ⟨hS.1, heS⟩
      obtain ⟨M', hd', hM'⟩ := M.exists_insert_chain (d e) (c e) (by rw [he]; exact heM)
        (hc e hS.1)
      refine ⟨M', Relation.EqvGen.trans _ _ _ hd hd', ?_⟩
      -- `e` is not among the edges already inserted
      have hnot : ∀ e' ∈ S, e ∉ chainEdges (d e') (c e') := by
        rintro e' he' ⟨i, hi, hei⟩
        have he'D := hS.2 he'
        rcases Nat.eq_zero_or_pos i with rfl | hpos
        · -- same first vertex, so `e = e'`
          have h2 : e.1 = e'.1 := by rw [hei, ← h0 e' he'D]
          have h3 : e.2 = e'.2 := dedges_fst_unique (L := L) (a := e.1) hS.1
            (by rw [h2]; exact he'D)
          exact heS (Prod.ext h2 h3 ▸ he')
        · -- the first vertex of `e` lies inside the edge `e'`
          have hin : ∀ i, 1 ≤ i → i ≤ d e' → c e' i ∈ openSegment 𝕜 (e'.1) (e'.2) := by
            intro i hi1 hi2
            obtain ⟨k, hk⟩ : ∃ k, i + k = d e' := ⟨d e' - i, by omega⟩
            induction k generalizing i with
            | zero =>
              have := hc e' he'D i hi1 hi2
              obtain rfl : i = d e' := by omega
              rwa [h0 e' he'D, h1 e' he'D] at this
            | succ k ihk =>
              have h4 := ihk (i + 1) (by omega) (by omega) (by omega)
              have h5 := hc e' he'D i hi1 hi2
              rw [h0 e' he'D] at h5
              obtain ⟨p, q, hp, hq, hpq, hx⟩ := h4
              obtain ⟨p', q', hp', hq', hpq', hx'⟩ := h5
              refine ⟨p' + q' * p, q' * q, by positivity, by positivity, by nlinarith, ?_⟩
              rw [← hx', ← hx]; module
          have h6 := hin i hpos hi
          have h7 : e.1 ∈ openSegment 𝕜 e'.1 e'.2 := by rw [hei]; exact h6
          obtain ⟨a, j, ea⟩ := id hS.1
          obtain ⟨a', j', ea'⟩ := id he'D
          have v1 : e.1 = (L.comp a).v j := congrArg Prod.fst ea
          have v2 : e'.1 = (L.comp a').v j' := congrArg Prod.fst ea'
          have v3 : e'.2 = (L.comp a').v ((L.comp a').next j') := congrArg Prod.snd ea'
          have hf := openSegment_facts (dedges_ne (L := L) (a := e'.1) (b := e'.2) he'D) h7
          have hmem : (L.comp a).v j ∈ (L.comp a').edge j' := by
            rw [← v1, Polygon.edge, ← v2, ← v3]; exact openSegment_subset_segment 𝕜 _ _ h7
          by_cases haa : a = a'
          · subst haa
            by_cases hjj : j = j'
            · subst hjj; exact hf.1 (v1.trans v2.symm)
            · have h8 : (L.comp a).v j ∈ (L.comp a).edge j ∩ (L.comp a).edge j' :=
                ⟨left_mem_segment 𝕜 _ _, hmem⟩
              rw [(L.simple a).2 j j' hjj] at h8
              split_ifs at h8 with hA hB
              · exact hjj ((L.simple a).1 h8)
              · exact hf.2.1 (by rw [v1, v3, ← hB])
              · exact h8
          · exact Set.disjoint_left.1 (L.disjoint haa) ((L.comp a).vertex_mem_carrier j)
              ((L.comp a').edge_subset_carrier j' hmem)
      rw [hM', hM, he]
      ext x
      simp only [mem_union, mem_diff, mem_singleton_iff, mem_insert_iff, mem_setOf_eq]
      constructor
      · rintro (⟨h | ⟨e', he', h⟩, hx⟩ | h)
        · exact Or.inl ⟨h.1, fun h' => h'.elim hx h.2⟩
        · exact Or.inr ⟨e', Or.inr he', h⟩
        · exact Or.inr ⟨e, Or.inl rfl, h⟩
      · rintro (⟨h, h'⟩ | ⟨e', rfl | he', h⟩)
        · exact Or.inl ⟨Or.inl ⟨h, fun hx => h' (Or.inr hx)⟩, fun hx => h' (Or.inl hx)⟩
        · exact Or.inr h
        · refine Or.inl ⟨Or.inr ⟨e', he', h⟩, ?_⟩
          rintro rfl
          exact hnot e' he' h
  obtain ⟨L', hd, hL'⟩ := key L.dedges L.dedges_finite subset_rfl
  refine ⟨L', hd, ?_⟩
  rw [hL']
  simp

end PolygonalLink

end QOU.MathlibExt.PL
