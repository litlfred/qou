/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.EdgeSystem

set_option autoImplicit false

/-!
# Edge systems by their closed edges, and the reverse of a link

A finite family of directed edges is an edge system when two different closed edges meet only
where one ends and the other starts (`EdgeSystem.of_closed`, `EdgeSystem.meet`). This form does not
see the direction of the edges, so reversing all edges of a system gives a system
(`EdgeSystem.swap`).

* `PolygonalLink.edgeSystem` : the directed edges of a link are an edge system.
* `Move.dedges` : what a move does to the directed edges.
* `PolygonalLink.exists_reverse`, `DeltaEquiv.reverse` : the reverse of a link, up to Δ-equivalence.

Scalars: as in `EdgeSystem`, any ordered commutative ring with a number strictly between `0`
and `1`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
  [DenselyOrdered 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [NoZeroSMulDivisors 𝕜 E]

/-! ## Closed edges -/

namespace EdgeSystem

variable {I : Type*} {s t : I → E}

/-- **An edge system from its closed edges.** -/
theorem of_closed (ne : ∀ i, s i ≠ t i)
    (meet : ∀ i j, i ≠ j → ∀ x ∈ segment 𝕜 (s i) (t i), x ∈ segment 𝕜 (s j) (t j) →
      (x = t i ∧ x = s j) ∨ (x = s i ∧ x = t j))
    (ends : ∀ i, ∃ j, s j = t i) (starts : ∀ i, ∃ j, t j = s i) : EdgeSystem 𝕜 s t where
  inj i j u v hu hv h := by
    have seg : ∀ (a b : E) {u : 𝕜}, u ∈ Ico (0 : 𝕜) 1 → (1 - u) • a + u • b ∈ segment 𝕜 a b :=
      fun a b u hu => ⟨1 - u, u, by linarith [hu.2], hu.1, by ring, rfl⟩
    have last : ∀ i {u : 𝕜}, u ∈ Ico (0 : 𝕜) 1 → (1 - u) • s i + u • t i ≠ t i := by
      intro i u hu h
      have h1 : (1 - u) • (s i - t i) = 0 := by rw [← sub_eq_zero.2 h]; module
      rcases eq_zero_or_eq_zero_of_smul_eq_zero h1 with h2 | h2
      · linarith [hu.2]
      · exact ne i (sub_eq_zero.1 h2)
    by_cases hij : i = j
    · subst hij
      refine ⟨rfl, ?_⟩
      have h1 : (u - v) • (t i - s i) = 0 := by rw [← sub_eq_zero.2 h]; module
      rcases eq_zero_or_eq_zero_of_smul_eq_zero h1 with h2 | h2
      · linarith
      · exact absurd (sub_eq_zero.1 h2).symm (ne i)
    · rcases meet i j hij _ (seg _ _ hu) (h ▸ seg _ _ hv) with ⟨h1, -⟩ | ⟨-, h1⟩
      · exact absurd h1 (last i hu)
      · exact absurd (h.symm.trans h1) (last j hv)
  ends := ends
  starts := starts

lemma end_injective (h : EdgeSystem 𝕜 s t) [Finite I] : Function.Injective t := by
  obtain ⟨σ, hσ⟩ := h.exists_perm
  intro i j e
  rw [hσ, hσ] at e
  exact σ.injective (h.start_injective e)

/-- A point of a closed edge is its end, or the edge starts there, or it is inside. -/
lemma mem_cases {a b x : E} (hx : x ∈ segment 𝕜 a b) :
    x = b ∨ ∃ u ∈ Ico (0 : 𝕜) 1, (1 - u) • a + u • b = x := by
  obtain ⟨p, q, hp, hq, hpq, rfl⟩ := hx
  obtain rfl : p = 1 - q := by linarith
  rcases eq_or_lt_of_le hp with h | h
  · left
    obtain rfl : q = 1 := by linarith
    simp
  · exact Or.inr ⟨q, ⟨hq, by linarith⟩, rfl⟩

/-- **Two closed edges of a system meet only where one ends and the other starts.** -/
theorem meet (h : EdgeSystem 𝕜 s t) [Finite I] {i j : I} (hij : i ≠ j) {x : E}
    (hx : x ∈ segment 𝕜 (s i) (t i)) (hx' : x ∈ segment 𝕜 (s j) (t j)) :
    (x = t i ∧ x = s j) ∨ (x = s i ∧ x = t j) := by
  have h01 : (0 : 𝕜) ∈ Ico (0 : 𝕜) 1 := ⟨le_rfl, one_pos⟩
  have key : ∀ {i j : I}, x = t i → i ≠ j → x ∈ segment 𝕜 (s j) (t j) → x = s j := by
    intro i j e hij hx'
    rcases mem_cases hx' with e' | ⟨u, hu, e'⟩
    · exact absurd (h.end_injective (e.symm.trans e')) hij
    · obtain ⟨k, hk⟩ := h.ends i
      obtain ⟨rfl, -⟩ := h.inj j k u 0 hu h01 (by rw [e', e, ← hk]; simp)
      exact e.trans hk.symm
  rcases mem_cases hx with e | ⟨u, hu, e⟩
  · exact Or.inl ⟨e, key e hij hx'⟩
  · rcases mem_cases hx' with e' | ⟨v, hv, e'⟩
    · exact Or.inr ⟨key e' hij.symm hx, e'⟩
    · exact absurd (h.inj i j u v hu hv (e.trans e'.symm)).1 hij

/-- **The reversed edges of a system are a system.** -/
theorem swap (h : EdgeSystem 𝕜 s t) [Finite I] : EdgeSystem 𝕜 t s :=
  of_closed (fun i => (h.ne i).symm)
    (fun i j hij x hx hx' => by
      rw [segment_symm] at hx hx'
      rcases h.meet hij hx hx' with h | h
      · exact Or.inr h
      · exact Or.inl h)
    h.starts h.ends

end EdgeSystem

/-! ## Links -/

namespace PolygonalLink

variable {L L' : PolygonalLink 𝕜 E}

/-- **The directed edges of a link are an edge system.** -/
theorem edgeSystem (L : PolygonalLink 𝕜 E) :
    EdgeSystem 𝕜 (fun e : L.dedges => e.1.1) (fun e : L.dedges => e.1.2) := by
  refine EdgeSystem.of_closed (fun e => dedges_ne (a := e.1.1) (b := e.1.2) e.2) ?_ ?_ ?_
  · rintro ⟨_, i, j, rfl⟩ ⟨_, i', j', rfl⟩ hne x hx hx'
    simp only at hx hx' ⊢
    by_cases hi : i = i'
    · subst hi
      have hj : j ≠ j' := fun e => hne (by subst e; rfl)
      have h := (L.simple i).2 j j' hj
      have hxx : x ∈ (L.comp i).edge j ∩ (L.comp i).edge j' := ⟨hx, hx'⟩
      rw [h] at hxx
      split_ifs at hxx with h1 h2
      · left; rw [mem_singleton_iff] at hxx; rw [← h1]; exact ⟨hxx, hxx⟩
      · right; rw [mem_singleton_iff] at hxx; rw [← h2]; exact ⟨hxx, hxx⟩
      · exact hxx.elim
    · exact absurd ((L.comp i').edge_subset_carrier j' hx')
        (Set.disjoint_left.1 (L.disjoint hi) ((L.comp i).edge_subset_carrier j hx))
  · rintro ⟨_, i, j, rfl⟩
    exact ⟨⟨_, i, (L.comp i).next j, rfl⟩, rfl⟩
  · rintro ⟨_, i, j, rfl⟩
    obtain ⟨j, rfl⟩ := (L.comp i).next_surjective j
    exact ⟨⟨_, i, j, rfl⟩, rfl⟩

lemma edgeSet_dedges (L : PolygonalLink 𝕜 E) :
    edgeSet (fun e : L.dedges => e.1.1) (fun e : L.dedges => e.1.2) = L.dedges := by
  ext e
  exact ⟨fun ⟨x, hx⟩ => hx ▸ x.2, fun h => ⟨⟨e, h⟩, rfl⟩⟩

instance (L : PolygonalLink 𝕜 E) : Finite L.dedges := L.dedges_finite

/-- Two different edges of a link meet only where one ends and the other starts. -/
theorem dedges_meet {e f : E × E} (he : e ∈ L.dedges) (hf : f ∈ L.dedges) (hef : e ≠ f) {x : E}
    (hx : x ∈ segment 𝕜 e.1 e.2) (hx' : x ∈ segment 𝕜 f.1 f.2) :
    (x = e.2 ∧ x = f.1) ∨ (x = e.1 ∧ x = f.2) :=
  L.edgeSystem.meet (i := ⟨e, he⟩) (j := ⟨f, hf⟩) (fun h => hef (congrArg Subtype.val h)) hx hx'

/-- Two edges with the same end are equal. -/
theorem dedges_snd_unique {a a' b : E} (h : (a, b) ∈ L.dedges) (h' : (a', b) ∈ L.dedges) :
    a = a' :=
  congrArg (fun x : L.dedges => x.1.1)
    (L.edgeSystem.end_injective (a₁ := ⟨_, h⟩) (a₂ := ⟨_, h'⟩) rfl)

/-- `L'` is `L` with the edge `(a, b)` replaced by `(a, c), (c, b)` across a triangle that meets
`L` only in `[a, b]`. -/
structure IsDelta (L L' : PolygonalLink 𝕜 E) (a b c : E) : Prop where
  mem : (a, b) ∈ L.dedges
  tri : ∀ e ∈ L.dedges, convexHull 𝕜 {a, b, c} ∩ segment 𝕜 e.1 e.2 ⊆ segment 𝕜 a b
  eq : L'.dedges = (L.dedges \ {(a, b)}) ∪ {(a, c), (c, b)}

namespace IsDelta

variable {a b c : E}

lemma ac (h : IsDelta L L' a b c) : (a, c) ∈ L'.dedges := by rw [h.eq]; simp

lemma cb (h : IsDelta L L' a b c) : (c, b) ∈ L'.dedges := by rw [h.eq]; simp

lemma ca (h : IsDelta L L' a b c) : c ≠ a := (dedges_ne h.ac).symm

lemma cb_ne (h : IsDelta L L' a b c) : c ≠ b := dedges_ne h.cb

lemma ab (h : IsDelta L L' a b c) : a ≠ b := dedges_ne h.mem

lemma seg (h : IsDelta L L' a b c) : segment 𝕜 a c ∩ segment 𝕜 c b ⊆ {c} := by
  rintro x ⟨hx, hx'⟩
  rcases dedges_meet h.ac h.cb (fun e => h.ca (congrArg Prod.fst e).symm) hx hx' with h1 | h1
  · exact h1.1
  · exact absurd (h1.1.symm.trans h1.2) h.ab

end IsDelta

/-- `exists_delta` with its data recorded. -/
theorem exists_isDelta (L : PolygonalLink 𝕜 E) {a b c : E} (hab : (a, b) ∈ L.dedges)
    (hca : c ≠ a) (hcb : c ≠ b) (hseg : segment 𝕜 a c ∩ segment 𝕜 c b ⊆ {c})
    (hT : ∀ e ∈ L.dedges, convexHull 𝕜 {a, b, c} ∩ segment 𝕜 e.1 e.2 ⊆ segment 𝕜 a b) :
    ∃ L', DeltaEquiv L L' ∧ IsDelta L L' a b c := by
  obtain ⟨L', h, e⟩ := L.exists_delta hab hca hcb hseg hT
  exact ⟨L', h, hab, hT, e⟩

/-- **The links of a Δ-replacement are Δ-equivalent.** -/
theorem IsDelta.deltaEquiv {a b c : E} (h : IsDelta L L' a b c) : DeltaEquiv L L' := by
  obtain ⟨M, hM, e⟩ := L.exists_delta h.mem h.ca h.cb_ne h.seg h.tri
  exact Relation.EqvGen.trans _ _ _ hM (deltaEquiv_of_dedges_eq (e.trans h.eq.symm))

end PolygonalLink

open PolygonalLink

/-- **What a move does to the directed edges**: nothing, or one Δ-replacement. -/
theorem Move.dedges {L L' : PolygonalLink 𝕜 E} (h : Move L L') :
    L'.dedges = L.dedges ∨ ∃ a b c, IsDelta L L' a b c := by
  cases h with
  | relabel e r h =>
    left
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
  | delta e m c hother hm htri =>
    right
    have hab : ((L.comp m).v (Fin.last _), (L.comp m).v 0) ∈ (L.comp m).dedges := by
      rw [Polygon.dedges_eq]; right; rfl
    refine ⟨_, _, c, ⟨m, hab⟩, fun e he x hx => ?_, ?_⟩
    · rw [← htri]
      exact ⟨hx.1, segment_subset_carrier (a := e.1) (b := e.2) he hx.2⟩
    · have h1 : ∀ x, x ∈ ((L.comp m).subdivideLast c).dedges ↔
          x ∈ (L.comp m).dedges \ {((L.comp m).v (Fin.last _), (L.comp m).v 0)} ∪
            {((L.comp m).v (Fin.last _), c), (c, (L.comp m).v 0)} := by
        intro x
        rw [Polygon.dedges_subdivideLast, Polygon.dedges_eq]
        simp only [mem_union, mem_diff, mem_singleton_iff]
        constructor
        · rintro (⟨k, hk⟩ | h)
          · refine Or.inl ⟨Or.inl ⟨k, hk⟩, fun h => ?_⟩
            exact Fin.castSucc_ne_last k ((L.simple m).1 (congrArg Prod.fst (hk.symm.trans h)))
          · exact Or.inr h
        · rintro (⟨h | h, h'⟩ | h)
          · exact Or.inl h
          · exact absurd h h'
          · exact Or.inr h
      ext x
      constructor
      · rintro ⟨i, hi⟩
        obtain ⟨i, rfl⟩ := e.surjective i
        change x ∈ (L'.comp (e i)).dedges at hi
        by_cases him : i = m
        · rw [him, hm] at hi
          rcases (h1 x).1 hi with ⟨h, h'⟩ | h
          · exact Or.inl ⟨⟨m, h⟩, h'⟩
          · exact Or.inr h
        · rw [hother i him] at hi
          refine Or.inl ⟨⟨i, hi⟩, fun hx => ?_⟩
          obtain ⟨j', e'⟩ := hi
          rw [hx] at e'
          exact him (congrArg Sigma.fst (vertex_unique (congrArg Prod.fst e'))).symm
      · rintro (⟨⟨i, hi⟩, h'⟩ | h)
        · refine ⟨e i, ?_⟩
          show x ∈ (L'.comp (e i)).dedges
          by_cases him : i = m
          · subst him; rw [hm]; exact (h1 x).2 (Or.inl ⟨hi, h'⟩)
          · rw [hother i him]; exact hi
        · refine ⟨e m, ?_⟩
          show x ∈ (L'.comp (e m)).dedges
          rw [hm]; exact (h1 x).2 (Or.inr h)

/-- `R` is `L` with every edge reversed. -/
def IsReverse (L R : PolygonalLink 𝕜 E) : Prop := ∀ a b, (a, b) ∈ R.dedges ↔ (b, a) ∈ L.dedges

lemma IsReverse.symm {L R : PolygonalLink 𝕜 E} (h : IsReverse L R) : IsReverse R L :=
  fun a b => (h b a).symm

/-- **Every link has a reverse.** -/
theorem PolygonalLink.exists_reverse (L : PolygonalLink 𝕜 E) : ∃ R, IsReverse L R := by
  obtain ⟨R, hR⟩ := L.edgeSystem.swap.exists_link
  refine ⟨R, fun a b => ?_⟩
  rw [hR]
  constructor
  · rintro ⟨x, hx⟩
    have h1 := congrArg Prod.fst hx
    have h2 := congrArg Prod.snd hx
    simp only at h1 h2
    rw [← h1, ← h2]; exact x.2
  · exact fun h => ⟨⟨_, h⟩, rfl⟩

/-- **Reversing respects Δ-equivalence.** -/
theorem DeltaEquiv.reverse {L L' : PolygonalLink 𝕜 E} (h : DeltaEquiv L L') :
    ∀ {R R'}, IsReverse L R → IsReverse L' R' → DeltaEquiv R R' := by
  have eq : ∀ {L L' R R' : PolygonalLink 𝕜 E}, L'.dedges = L.dedges → IsReverse L R →
      IsReverse L' R' → DeltaEquiv R R' := fun {L L' R R'} e h h' =>
    deltaEquiv_of_dedges_eq (by ext ⟨a, b⟩; rw [h, h', e])
  induction h with
  | rel L L' h =>
    intro R R' hR hR'
    rcases h.dedges with e | ⟨a, b, c, h⟩
    · exact eq e hR hR'
    · refine IsDelta.deltaEquiv (a := b) (b := a) (c := c) ⟨(hR _ _).2 h.mem, ?_, ?_⟩
      · rintro ⟨x, y⟩ he z ⟨hz, hz'⟩
        rw [segment_symm]
        refine h.tri _ ((hR _ _).1 he) ⟨?_, by rwa [segment_symm]⟩
        rwa [Set.insert_comm] at hz
      · ext ⟨x, y⟩
        rw [hR', h.eq]
        simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff, Prod.mk.injEq, hR x y]
        generalize ((y, x) ∈ L.dedges) = P
        clear * -
        tauto
  | refl L => exact eq rfl
  | symm L L' _ ih => exact fun h h' => Relation.EqvGen.symm _ _ (ih h' h)
  | trans L M L' _ _ ih ih' =>
    intro R R' h h'
    obtain ⟨S, hS⟩ := M.exists_reverse
    exact Relation.EqvGen.trans _ _ _ (ih h hS) (ih' hS h')

end QOU.MathlibExt.PL
