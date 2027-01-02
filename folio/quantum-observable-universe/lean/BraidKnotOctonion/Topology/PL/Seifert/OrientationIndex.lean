/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.TwoStrandForm
import BraidKnotOctonion.Topology.PL.Seifert.AnnulusSurface

set_option autoImplicit false

/-!
# The orientation-annulus index of a link with two components

* `SeifertSurface.reverse` : the surface with the opposite orientation bounds the link with all components reversed,
* `boundsAnnulus_revComps_not` : reversing all components does not change whether a link bounds an annulus,
* `annulusIndex` : the number of relative orientations of a link with two components that do not bound an annulus,
* `annulusIndex_eq_of_unoriented` : **the index depends only on the unoriented link,**
* `IsSplit` : a plane separates the link into two non-empty parts, up to isotopy,
* `BoundsAnnulus.exists_two_strand` : **a link with an unknotted component of which some orientation bounds an annulus is the closure of a word
  on two strands, up to orientation.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

variable {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}

/-! ### The opposite orientation of a surface -/

/-- **The surface with the opposite orientation.** -/
def SeifertSurface.reverse (S : SeifertSurface L) (h : L'.dedges = Prod.swap '' L.dedges) : SeifertSurface L' where
  V := S.V
  T := S.T
  pos := S.pos
  tri := Shelling.rev S.tri
  tri_injective i := fun a b e => neg_injective (S.tri_injective i e)
  meets i j := by
    have im : ∀ i, Finset.univ.image (Shelling.rev S.tri i) = Finset.univ.image (S.tri i) := fun i => by
      ext v; simp only [Finset.mem_image, Finset.mem_univ, true_and]; exact Shelling.rev_at
    rw [im, im]; exact S.meets i j
  coherent := by
    rintro ⟨i, k⟩ ⟨j, l⟩ e
    obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e
    have h2 : ∀ k : Fin 3, -(k + 1) + 1 = -k := by decide
    have := @S.coherent (i, -(k + 1)) (j, -(l + 1)) (Prod.ext e2 (by
      change S.tri i (-(k + 1) + 1) = S.tri j (-(l + 1) + 1)
      rw [h2, h2]; exact e1))
    obtain ⟨rfl, h3⟩ := Prod.ext_iff.1 this
    exact Prod.ext rfl (add_right_cancel (neg_injective h3))
  used v := by obtain ⟨i, h⟩ := S.used v; exact ⟨i, Shelling.rev_at.2 h⟩
  fan v i j hi hj := by
    refine Relation.ReflTransGen.mono ?_ _ _ (S.fan v i j (Shelling.rev_at.1 hi) (Shelling.rev_at.1 hj))
    rintro a b ⟨w, h1, h2, h3, h4, h5⟩
    exact ⟨w, h1, Shelling.rev_at.2 h2, Shelling.rev_at.2 h3, Shelling.rev_at.2 h4, Shelling.rev_at.2 h5⟩
  boundary := by
    have h2 : ∀ k : Fin 3, -(k + 1) + 1 = -k := by decide
    have h3 : ∀ k : Fin 3, -(-(k + 1)) = k + 1 := by decide
    have h4 : ∀ k : Fin 3, -(-(k + 1) + 1) = k := by decide
    rw [h, S.boundary]
    ext ⟨x, y⟩
    constructor
    · rintro ⟨_, ⟨i, k, rfl, h'⟩, e⟩
      refine ⟨i, -(k + 1), ?_, fun j l e' => h' j (-(l + 1)) ?_⟩
      · rw [← e]; unfold Shelling.rev; rw [h3, h4]; rfl
      · obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e'
        simp only [Shelling.rev, h3, h4] at e1 e2
        rw [h2]; exact Prod.ext e2 e1
    · rintro ⟨i, k, e, h'⟩
      refine ⟨_, ⟨i, -(k + 1), rfl, fun j l e' => h' j (-(l + 1)) ?_⟩, ?_⟩
      · obtain ⟨e1, e2⟩ := Prod.ext_iff.1 e'
        simp only [h2] at e1 e2
        simp only [Shelling.rev, h3, h4]; exact Prod.ext e2 e1
      · rw [e, h2]; rfl

lemma SeifertSurface.reverse_hasGenus {S : SeifertSurface L} (h : L'.dedges = Prod.swap '' L.dedges) (hk : L'.k = L.k) {g : ℕ}
    (hS : S.HasGenus g) : (S.reverse h).HasGenus g := by
  have hd : (S.reverse h).dir = S.dir.image Prod.swap := by
    have : (S.reverse h).dir = Finset.univ.image fun x : S.T × Fin 3 => (Shelling.rev S.tri x.1 x.2, Shelling.rev S.tri x.1 (x.2 + 1)) := rfl
    have h2 : ∀ k : Fin 3, -(k + 1) + 1 = -k := by decide
    have h3 : ∀ k : Fin 3, -(-(k + 1)) = k + 1 := by decide
    have h4 : ∀ k : Fin 3, -(-(k + 1) + 1) = k := by decide
    rw [this]; ext ⟨a, b⟩
    simp only [SeifertSurface.dir, Finset.mem_image, Finset.mem_univ, true_and, Prod.exists, Prod.mk.injEq, Prod.swap_prod_mk]
    constructor
    · rintro ⟨i, k, rfl, rfl⟩
      exact ⟨_, _, ⟨i, -(k + 1), rfl, rfl⟩, by unfold Shelling.rev; rw [h2], rfl⟩
    · rintro ⟨x, y, ⟨i, k, rfl, rfl⟩, rfl, rfl⟩
      exact ⟨i, -(k + 1), by unfold Shelling.rev; rw [h3], by unfold Shelling.rev; rw [h4]⟩
  have he : (S.reverse h).edges = S.edges := by
    have : (S.reverse h).edges = (S.reverse h).dir.image fun e => s(e.1, e.2) := rfl
    rw [this, hd]
    change (S.dir.image Prod.swap).image (fun e : S.V × S.V => s(e.1, e.2)) = S.dir.image fun e => s(e.1, e.2)
    rw [Finset.image_image]
    exact Finset.image_congr fun e _ => Sym2.eq_swap
  refine ⟨⟨hS.1.1, fun i j => Relation.ReflTransGen.mono ?_ _ _ (hS.1.2 i j)⟩, ?_⟩
  · rintro a b ⟨k, l, e⟩
    exact ⟨-k, -l, by change S.tri a (- -k) = S.tri b (- -l); rwa [neg_neg, neg_neg]⟩
  · have : (S.reverse h).euler = S.euler := by
      unfold SeifertSurface.euler; rw [he]; rfl
    rw [this, hk]; exact hS.2

/-! ### Reversing components -/

lemma dedges_revComps_not (s t : Fin L.k → Prop) [DecidablePred s] [DecidablePred t] (h : ∀ i, t i ↔ ¬ s i) :
    (L.revComps t).dedges = Prod.swap '' (L.revComps s).dedges := by
  ext ⟨a, b⟩
  rw [mem_dedges_revComps]
  constructor
  · rintro ⟨i, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
    · exact ⟨(b, a), (mem_dedges_revComps _ _).2 ⟨i, .inr ⟨(h i).1 h1, h2⟩⟩, rfl⟩
    · exact ⟨(b, a), (mem_dedges_revComps _ _).2 ⟨i, .inl ⟨not_not.1 fun h' => h1 ((h i).2 h'), h2⟩⟩, rfl⟩
  · rintro ⟨⟨x, y⟩, h1, e⟩
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
    obtain ⟨i, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ := (mem_dedges_revComps _ _).1 h1
    · exact ⟨i, .inr ⟨fun h' => (h i).1 h' h1, h2⟩⟩
    · exact ⟨i, .inl ⟨(h i).2 h1, h2⟩⟩

/-- Two reversals, one after the other. -/
lemma dedges_revComps_revComps (s : Fin L.k → Prop) [DecidablePred s] (t : Fin (L.revComps s).k → Prop) [DecidablePred t]
    (u : Fin L.k → Prop) [DecidablePred u] (h : ∀ i, u i ↔ (s i ↔ ¬ t i)) : ((L.revComps s).revComps t).dedges = (L.revComps u).dedges := by
  have key : ∀ (i : Fin L.k) (a b : Fin 3 → ℝ), (a, b) ∈ ((L.revComps s).comp i).dedges ↔
      (s i ∧ (b, a) ∈ (L.comp i).dedges) ∨ (¬ s i ∧ (a, b) ∈ (L.comp i).dedges) := fun i a b => by
    change (a, b) ∈ (if s i then (L.comp i).rev else L.comp i).dedges ↔ _
    by_cases h : s i <;> simp [h, Polygon.mem_dedges_rev]
  ext ⟨a, b⟩
  rw [mem_dedges_revComps, mem_dedges_revComps]
  refine exists_congr fun i => ?_
  rw [key i a b, key i b a, h i]
  by_cases h1 : s i <;> by_cases h2 : t i <;> simp [h1, h2]

lemma BoundsAnnulus.of_deltaEquiv (h : DeltaEquiv L L') (hL : BoundsAnnulus L) : BoundsAnnulus L' := by
  obtain ⟨h1, N, S, h2, h3⟩ := hL
  exact ⟨(DeltaEquiv.card_eq h).symm.trans h1, N, S, .trans _ _ _ (.symm _ _ h) h2, h3⟩

lemma boundsAnnulus_congr (h : DeltaEquiv L L') : BoundsAnnulus L ↔ BoundsAnnulus L' :=
  ⟨.of_deltaEquiv h, .of_deltaEquiv (.symm _ _ h)⟩

/-- **Reversing all components does not change whether a link bounds an annulus.** -/
theorem boundsAnnulus_revComps_not (s t : Fin L.k → Prop) [DecidablePred s] [DecidablePred t] (h : ∀ i, t i ↔ ¬ s i) :
    BoundsAnnulus (L.revComps t) ↔ BoundsAnnulus (L.revComps s) := by
  have key : ∀ (s t : Fin L.k → Prop) [DecidablePred s] [DecidablePred t], (∀ i, t i ↔ ¬ s i) →
      BoundsAnnulus (L.revComps s) → BoundsAnnulus (L.revComps t) := by
    rintro s t _ _ h ⟨h1, N, S, h2, h3⟩
    obtain ⟨e, he⟩ := DeltaEquiv.exists_revComps h2
    have h4 := he (fun _ => True) (fun _ => True) fun _ => Iff.rfl
    have h5 : DeltaEquiv (L.revComps t) ((L.revComps s).revComps fun _ => True) := deltaEquiv_of_dedges_eq
      (dedges_revComps_revComps s _ t fun i => by rw [h i]; simp).symm
    have h6 : (N.revComps fun _ => True).dedges = Prod.swap '' N.dedges := by
      rw [dedges_revComps_not (fun _ => False) (fun _ => True) fun _ => by simp]
      refine congrArg _ ?_; ext ⟨a, b⟩
      rw [mem_dedges_revComps]
      simp only [false_and, false_or, not_false_eq_true, true_and]
      exact edge_mem_comp.symm
    exact ⟨h1, _, S.reverse h6, h5.trans _ _ _ h4, S.reverse_hasGenus h6 rfl h3⟩
  exact ⟨key t s fun i => by rw [h i, not_not], key s t h⟩

/-! ### The index -/

/-- The link with the second component reversed if `ε` is true. -/
noncomputable def orient (L : PolygonalLink ℝ (Fin 3 → ℝ)) (ε : Bool) : PolygonalLink ℝ (Fin 3 → ℝ) := L.revComps fun i => i.1 = 1 ∧ ε = true

/-- **The orientation-annulus index** of a link with two components: the number of relative orientations that do not bound an annulus. -/
noncomputable def annulusIndex (L : PolygonalLink ℝ (Fin 3 → ℝ)) : ℕ := Nat.card {ε : Bool // ¬ BoundsAnnulus (orient L ε)}

lemma boundsAnnulus_orient_false : BoundsAnnulus (orient L false) ↔ BoundsAnnulus L := by
  refine boundsAnnulus_congr (deltaEquiv_of_dedges_eq ?_)
  ext ⟨a, b⟩
  rw [orient, mem_dedges_revComps]
  simp only [Bool.false_eq_true, and_false, false_and, false_or, not_false_eq_true, true_and]
  exact edge_mem_comp.symm

/-- An orientation bounds an annulus according to whether it reverses one component or not. -/
lemma boundsAnnulus_revComps_iff (hk : L.k = 2) (s : Fin L.k → Prop) [DecidablePred s] :
    BoundsAnnulus (L.revComps s) ↔ BoundsAnnulus (orient L !(decide (s ⟨0, by omega⟩ ↔ s ⟨1, by omega⟩))) := by
  have two : ∀ {p : Fin L.k → Prop}, p ⟨0, by omega⟩ → p ⟨1, by omega⟩ → ∀ i, p i := by
    rintro p h0 h1 ⟨i, hi⟩
    rcases (by omega : i = 0 ∨ i = 1) with rfl | rfl
    exacts [h0, h1]
  have same : ∀ (u t : Fin L.k → Prop) [DecidablePred u] [DecidablePred t], (∀ i, u i ↔ t i) → (BoundsAnnulus (L.revComps u) ↔ BoundsAnnulus (L.revComps t)) :=
    fun u t _ _ h => boundsAnnulus_congr (deltaEquiv_of_dedges_eq (by
      ext ⟨a, b⟩; rw [mem_dedges_revComps, mem_dedges_revComps]; simp only [h]))
  unfold orient
  by_cases h0 : s ⟨0, by omega⟩ <;> by_cases h1 : s ⟨1, by omega⟩
  · exact boundsAnnulus_revComps_not _ _ (two (by simp [h0, h1]) (by simp [h0, h1]))
  · exact boundsAnnulus_revComps_not _ _ (two (by simp [h0, h1]) (by simp [h0, h1]))
  · exact same _ _ (two (by simp [h0, h1]) (by simp [h0, h1]))
  · exact same _ _ (two (by simp [h0, h1]) (by simp [h0, h1]))

/-- **The index depends only on the unoriented link.** -/
theorem annulusIndex_eq_of_unoriented (hk : L.k = 2) {s : Fin L'.k → Prop} [DecidablePred s] (h : DeltaEquiv L (L'.revComps s)) :
    annulusIndex L = annulusIndex L' := by
  have hk' : L'.k = 2 := (DeltaEquiv.card_eq h).symm.trans hk
  obtain ⟨e, he⟩ := DeltaEquiv.exists_revComps h
  -- the effect of a reversal on the relative orientation
  have key : ∃ c : Bool, ∀ ε, BoundsAnnulus (orient L ε) ↔ BoundsAnnulus (orient L' (xor ε c)) := by
    let i₁ : Fin L.k := ⟨1, by omega⟩
    refine ⟨!(decide (s ⟨0, by omega⟩ ↔ s ⟨1, by omega⟩)), fun ε => ?_⟩
    let t : Fin L'.k → Prop := fun j => j = e i₁ ∧ ε = true
    haveI : DecidablePred (α := Fin (L'.revComps s).k) t := fun j =>
      @instDecidableAnd _ _ (instDecidableEqFin L'.k j (e i₁)) inferInstance
    haveI : DecidablePred t := this
    have h1 : DeltaEquiv (orient L ε) ((L'.revComps s).revComps t) := he _ t fun i => by
      change (e i = e i₁ ∧ _) ↔ _
      rw [e.apply_eq_iff_eq, Fin.ext_iff]
    let u : Fin L'.k → Prop := fun i => s i ↔ ¬ t i
    haveI : DecidablePred u := fun i => inferInstanceAs (Decidable (s i ↔ ¬ t i))
    rw [boundsAnnulus_congr h1, boundsAnnulus_congr (deltaEquiv_of_dedges_eq (dedges_revComps_revComps s t u fun i => Iff.rfl)),
      boundsAnnulus_revComps_iff hk']
    have h2 : (decide (u ⟨0, by omega⟩ ↔ u ⟨1, by omega⟩)) = xor ε (decide (s ⟨0, by omega⟩ ↔ s ⟨1, by omega⟩)) := by
      have h3 : ((⟨0, by omega⟩ : Fin L'.k) = e i₁ ↔ ¬ (⟨1, by omega⟩ : Fin L'.k) = e i₁) := by
        have := (e i₁).2
        change (e i₁).1 < L'.k at this
        refine (Fin.ext_iff (n := L'.k)).trans (Iff.trans ?_ (not_congr (Fin.ext_iff (n := L'.k))).symm)
        change 0 = (e i₁).1 ↔ ¬ 1 = (e i₁).1
        omega
      simp only [u, t]
      by_cases hb : (⟨1, by omega⟩ : Fin L'.k) = e i₁
      · have ha : ¬ (⟨0, by omega⟩ : Fin L'.k) = e i₁ := fun h' => h3.1 h' hb
        cases ε <;> by_cases h4 : s ⟨0, by omega⟩ <;> by_cases h5 : s ⟨1, by omega⟩ <;> simp [hb.symm, h4, h5]
      · have ha : (⟨0, by omega⟩ : Fin L'.k) = e i₁ := h3.2 hb
        cases ε <;> by_cases h4 : s ⟨0, by omega⟩ <;> by_cases h5 : s ⟨1, by omega⟩ <;> simp [ha.symm, h4, h5]
    rw [h2]; cases ε <;> simp
  obtain ⟨c, hc⟩ := key
  refine Nat.card_congr ⟨fun ε => ⟨xor ε.1 c, fun h => ε.2 ((hc _).2 h)⟩, fun ε => ⟨xor ε.1 c, fun h => ε.2 ?_⟩, fun ε => ?_, fun ε => ?_⟩
  · have := (hc _).1 h
    rwa [Bool.xor_assoc, Bool.xor_self, Bool.xor_false] at this
  all_goals exact Subtype.ext (by simp)

/-! ### Split links -/

/-- **A split link**: up to isotopy a plane is disjoint from it, with components on both sides. -/
def IsSplit (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  ∃ (N : PolygonalLink ℝ (Fin 3 → ℝ)) (φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) (c : ℝ), DeltaEquiv L N ∧
    (∀ e ∈ N.dedges, (φ e.1 < c ∧ φ e.2 < c) ∨ (c < φ e.1 ∧ c < φ e.2)) ∧ (∃ e ∈ N.dedges, φ e.1 < c) ∧ ∃ e ∈ N.dedges, c < φ e.1

/-- Being split does not depend on the orientation. -/
theorem IsSplit.of_unoriented {s : Fin L'.k → Prop} [DecidablePred s] (h : DeltaEquiv L (L'.revComps s)) (hs : IsSplit L') : IsSplit L := by
  obtain ⟨N, φ, c, h1, h2, ⟨⟨a, b⟩, h3, h3'⟩, ⟨⟨a', b'⟩, h4, h4'⟩⟩ := hs
  obtain ⟨e, he⟩ := DeltaEquiv.exists_revComps h1
  have h5 := he s (fun j => s (e.symm j)) fun i => by change s (e.symm (e i)) ↔ s i; rw [e.symm_apply_apply]
  have mem : ∀ {a b}, (a, b) ∈ N.dedges → (a, b) ∈ (N.revComps fun j => s (e.symm j)).dedges ∨
      (b, a) ∈ (N.revComps fun j => s (e.symm j)).dedges := by
    rintro a b ⟨i, hi⟩
    by_cases hs : s (e.symm i)
    · exact .inr ((mem_dedges_revComps _ _).2 ⟨i, .inl ⟨hs, hi⟩⟩)
    · exact .inl ((mem_dedges_revComps _ _).2 ⟨i, .inr ⟨hs, hi⟩⟩)
  refine ⟨_, φ, c, h.trans _ _ _ h5, ?_, ?_, ?_⟩
  · rintro ⟨a, b⟩ h
    obtain ⟨i, ⟨-, h⟩ | ⟨-, h⟩⟩ := (mem_dedges_revComps _ _).1 h
    · exact (h2 _ ⟨i, h⟩).imp And.symm And.symm
    · exact h2 _ ⟨i, h⟩
  · rcases mem h3 with h | h
    · exact ⟨_, h, h3'⟩
    · exact ⟨_, h, ((h2 _ h3).resolve_right fun h' => absurd h'.1 (not_lt.2 h3'.le)).2⟩
  · rcases mem h4 with h | h
    · exact ⟨_, h, h4'⟩
    · exact ⟨_, h, ((h2 _ h4).resolve_left fun h' => absurd h'.1 (not_lt.2 h4'.le)).2⟩

/-! ### Links with an unknotted component -/

/-- **An isotopy of links carries each component to a component of the same type.** -/
theorem DeltaEquiv.exists_part {M : PolygonalLink ℝ (Fin 3 → ℝ)} (h : DeltaEquiv L L') {i : Fin L.k} (hM : M.dedges = (L.comp i).dedges) :
    ∃ (j : Fin L'.k) (M' : PolygonalLink ℝ (Fin 3 → ℝ)), M'.dedges = (L'.comp j).dedges ∧ DeltaEquiv M M' := by
  let C : ∀ (L : PolygonalLink ℝ (Fin 3 → ℝ)), Fin L.k → PolygonalLink ℝ (Fin 3 → ℝ) := fun L i =>
    ⟨1, fun _ => L.comp i, fun _ => L.simple i, fun a b hab => (hab (Subsingleton.elim _ _)).elim⟩
  have hC : ∀ L i, (C L i).dedges = (L.comp i).dedges := fun L i => by
    ext e; exact ⟨fun ⟨_, h⟩ => h, fun h => ⟨(0 : Fin 1), h⟩⟩
  have key : ∃ e : Fin L.k ≃ Fin L'.k, ∀ i, DeltaEquiv (C L i) (C L' (e i)) := by
    clear hM
    clear i
    induction h with
    | rel L L' h =>
      cases h with
      | relabel e r h => exact ⟨e, fun i => .rel _ _ (.relabel _ _ (.refl _) (fun _ => r i) fun _ => h i)⟩
      | delta e m c hother hm htri =>
        refine ⟨e, fun i => ?_⟩
        by_cases hi : i = m
        · subst hi
          refine .rel _ _ (.delta _ _ (.refl _) (0 : Fin 1) c (fun j hj => (hj (Subsingleton.elim _ _)).elim) hm ?_)
          have hc : (C L i).carrier = (L.comp i).carrier := by
            ext x; simp only [PolygonalLink.carrier, Set.mem_iUnion]
            exact ⟨fun ⟨_, h⟩ => h, fun h => ⟨(0 : Fin 1), h⟩⟩
          rw [hc]
          refine Set.Subset.antisymm (fun x hx => htri ▸ ⟨hx.1, comp_carrier_subset L i hx.2⟩) fun x hx => ⟨(htri.symm ▸ hx :).1, ?_⟩
          have hl := (L.comp i).edge_subset_carrier (Fin.last _)
          have : (L.comp i).next (Fin.last _) = 0 := finRotate_last
          unfold Polygon.edge at hl
          rw [this] at hl
          exact hl hx
        · exact deltaEquiv_of_dedges_eq (by rw [hC, hC, hother i hi])
    | refl L => exact ⟨.refl _, fun i => .refl _⟩
    | symm L L' _ ih =>
      obtain ⟨e, he⟩ := ih
      exact ⟨e.symm, fun i => .symm _ _ (by have := he (e.symm i); rwa [e.apply_symm_apply] at this)⟩
    | trans L L' L'' _ _ ih ih' =>
      obtain ⟨e, he⟩ := ih
      obtain ⟨e', he'⟩ := ih'
      exact ⟨e.trans e', fun i => .trans _ _ _ (he i) (he' _)⟩
  obtain ⟨e, he⟩ := key
  exact ⟨e i, C L' (e i), hC _ _, .trans _ _ _ (deltaEquiv_of_dedges_eq (hM.trans (hC _ _).symm)) (he i)⟩

lemma dedges_revComps_true (N : PolygonalLink ℝ (Fin 3 → ℝ)) : (N.revComps fun _ => True).dedges = Prod.swap '' N.dedges := by
  ext ⟨a, b⟩
  rw [mem_dedges_revComps]
  constructor
  · rintro ⟨i, ⟨-, h⟩ | ⟨h, -⟩⟩
    exacts [⟨_, ⟨i, h⟩, rfl⟩, (h trivial).elim]
  · rintro ⟨⟨x, y⟩, ⟨i, h⟩, e⟩
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e
    exact ⟨i, .inl ⟨trivial, h⟩⟩

/-- The unknot with the opposite direction is the unknot. -/
lemma deltaEquiv_unknot_rev {M M' : PolygonalLink ℝ (Fin 3 → ℝ)} (h : DeltaEquiv unknot M) (e : M'.dedges = Prod.swap '' M.dedges) (hk : M'.k = 1) :
    DeltaEquiv unknot M' := by
  obtain ⟨-, N, S, h2, h3⟩ : unknot.k = 1 ∧ ∃ (N : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface N), DeltaEquiv M N ∧ S.HasGenus 0 :=
    ⟨rfl, unknot, unknotDisc, .symm _ _ h, unknotDisc_hasGenus⟩
  obtain ⟨_, he⟩ := DeltaEquiv.exists_revComps h2
  have h4 : DeltaEquiv M' (N.revComps fun _ => True) := .trans _ _ _ (deltaEquiv_of_dedges_eq (e.trans (dedges_revComps_true M).symm))
    (he (fun _ => True) (fun _ => True) fun _ => Iff.rfl)
  exact deltaEquiv_unknot_of_hasGenus_zero hk h4 (S := S.reverse (dedges_revComps_true N)) (S.reverse_hasGenus (dedges_revComps_true N) rfl h3)

/-- **If an orientation of a link with a trivial component bounds an annulus, the link reads a word with at most two strands**, up to
orientation. -/
theorem BoundsAnnulus.exists_two_strand (t : Fin L.k → Prop) [DecidablePred t] (h : BoundsAnnulus (L.revComps t)) {i : Fin L.k}
    {M : PolygonalLink ℝ (Fin 3 → ℝ)} (hM : M.dedges = (L.comp i).dedges) (hu : DeltaEquiv unknot M) :
    ∃ (B L' : PolygonalLink ℝ (Fin 3 → ℝ)) (s : Fin B.k → Prop) (_ : DecidablePred s) (m : ℕ) (l : List (Fin m × Bool)),
      m ≤ 1 ∧ DeltaEquiv (L.revComps t) (B.revComps s) ∧ DeltaEquiv B L' ∧ Reads L' l := by
  obtain ⟨hk, N, S, l1, hS⟩ := h
  have hk' : N.k = 2 := (DeltaEquiv.card_eq l1).symm.trans hk
  -- the trivial component in the chosen orientation
  obtain ⟨M', hM', hu'⟩ : ∃ M' : PolygonalLink ℝ (Fin 3 → ℝ), M'.dedges = ((L.revComps t).comp i).dedges ∧ DeltaEquiv unknot M' := by
    have hc : (L.revComps t).comp i = if t i then (L.comp i).rev else L.comp i := rfl
    by_cases ht : t i
    · refine ⟨M.revComps fun _ => True, ?_, deltaEquiv_unknot_rev hu (dedges_revComps_true M) (DeltaEquiv.card_eq hu).symm⟩
      rw [dedges_revComps_true, hM, hc, if_pos ht]
      ext ⟨a, b⟩
      rw [Polygon.mem_dedges_rev]
      constructor
      · rintro ⟨⟨x, y⟩, h, e⟩
        obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 e; exact h
      · exact fun h => ⟨_, h, rfl⟩
    · exact ⟨M, by rw [hM, hc, if_neg ht], hu⟩
  obtain ⟨j, M₁, h1, h2⟩ := DeltaEquiv.exists_part l1 hM'
  obtain ⟨B, L₁, s, _, m, l, hm, h3, h4, h5⟩ := S.exists_two_strand_form hk' hS.1 (by rw [hS.2, hk']; norm_num)
    (h1.trans_subset fun e he => ⟨j, he⟩) (hu'.trans _ _ _ h2)
  exact ⟨B, L₁, s, inferInstance, m, l, hm, l1.trans _ _ _ h3, h4, h5⟩

end QOU.MathlibExt.PL
