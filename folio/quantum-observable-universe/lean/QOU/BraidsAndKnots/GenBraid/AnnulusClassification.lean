/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.AnnulusLinks
import QOU.BraidsAndKnots.GenBraid.SkeinForward
import QOU.BraidsAndKnots.ConnectedSum.Unknot
import BraidKnotOctonion.Topology.PL.Seifert.OrientationIndex

set_option autoImplicit false

/-!
# The orientation-annulus index of closed braids on three strands

* `isSplit_trivial` : the closure of the trivial braid on two or more strands is split,
* `exists_twist_of_boundsAnnulus` : **a link with an unknotted component of which some orientation bounds an annulus is a torus link
  `T(2, 2 k)`, up to orientation,**
* `annulusIndex_torus` : the index of `T(2, 2 k)` is `0` for `|k| = 1` and `1` for `|k| ≥ 2`,
* `annulusIndex_iff` : the values of the index for a non-split link with two components of which one is unknotted,
* `annulusIndex_threeBraid` : **the index of a non-split closed braid on three
  strands with two components is `0` for the Hopf link, `1` for `T(2, 2 k)` with `|k| ≥ 2`, and `2` for all other links.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure PolygonalLink

/-! ### Words on two strands -/

/-- **A word in one letter and its inverse is a power in the free group.** -/
lemma mk_eq_twistWord (l : List (Fin 1 × Bool)) : ∃ n b, FreeGroup.mk l = FreeGroup.mk (twistWord n b) := by
  induction l with
  | nil => exact ⟨0, true, rfl⟩
  | cons x l ih =>
    obtain ⟨n, b, h⟩ := ih
    obtain ⟨i, c⟩ := x
    obtain rfl : i = 0 := Subsingleton.elim _ _
    have e : FreeGroup.mk ((0, c) :: l) = FreeGroup.mk ((0, c) :: twistWord n b) := by
      have : ∀ l : List (Fin 1 × Bool), FreeGroup.mk ((0, c) :: l) = FreeGroup.mk [(0, c)] * FreeGroup.mk l := fun l => by
        rw [FreeGroup.mul_mk]; rfl
      exact (this l).trans ((congrArg (FreeGroup.mk [(0, c)] * ·) h).trans (this _).symm)
    by_cases hc : c = b
    · subst hc; exact ⟨n + 1, c, e⟩
    · cases n with
      | zero => exact ⟨1, c, e⟩
      | succ n =>
        refine ⟨n, b, e.trans ?_⟩
        obtain rfl : b = !c := by revert hc; cases b <;> cases c <;> simp
        exact Quot.sound FreeGroup.Red.Step.cons_not

/-- The closure of an odd power of the generator is a knot. -/
lemma components_twistWord_odd (k : ℕ) (b : Bool) : components (toBraidWord (twistWord (2 * k + 1) b)) = 1 := by
  have h : closurePerm (toBraidWord (twistWord (2 * k + 1) b)) = Equiv.swap 0 1 := by
    change closurePerm (letter (0, b) :: toBraidWord (twistWord (2 * k) b)) = _
    rw [closurePerm_cons, closurePerm_twistWord, mul_one]; rfl
  rw [components_eq_numCycles, h]; decide

/-- The link of a word depends only on its class in the free group. -/
lemma reads_deltaEquiv {m : ℕ} {L : PolygonalLink ℝ (Fin 3 → ℝ)} {l l' : List (Fin m × Bool)} (h : PL.Reads L l) (e : FreeGroup.mk l = FreeGroup.mk l') :
    DeltaEquiv L (closureLink (toBraidWord l')) := by
  have h1 := h.class_eq h.isBraided
  rw [closureClass_close] at h1
  have h2 : (wordBraid l).2 = QuotientGroup.mk (FreeGroup.mk l') := congrArg _ e
  change _ = braidLink m (wordBraid l).2 at h1
  rw [h2, braidLink_mk] at h1
  exact Quotient.exact h1

/-- **A link with two components that reads a word with at most two strands is a torus link `T(2, 2 k)`.** -/
theorem exists_twist_of_reads {m : ℕ} (hm : m ≤ 1) {L : PolygonalLink ℝ (Fin 3 → ℝ)} {l : List (Fin m × Bool)} (h : PL.Reads L l) (hk : L.k = 2) :
    ∃ k b, DeltaEquiv L (closureLink (toBraidWord (twistWord (2 * k) b))) := by
  rcases (by omega : m = 0 ∨ m = 1) with rfl | rfl
  · obtain rfl : l = [] := by cases l with
      | nil => rfl
      | cons x _ => exact x.1.elim0
    have h1 := DeltaEquiv.card_eq (reads_deltaEquiv h rfl)
    rw [closureLink_k_eq_components, hk] at h1
    have h2 : components (toBraidWord ([] : List (Fin 0 × Bool))) = 1 := components_nil
    omega
  · obtain ⟨n, b, e⟩ := mk_eq_twistWord l
    have h1 := reads_deltaEquiv h e
    obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' n
    · exact ⟨k, b, h1⟩
    · have h2 := DeltaEquiv.card_eq h1
      rw [closureLink_k_eq_components, components_twistWord_odd, hk] at h2
      omega

/-- **A link with an unknotted component of which some orientation bounds an annulus is a torus link `T(2, 2 k)`, up to orientation.** -/
theorem exists_twist_of_boundsAnnulus {L M : PolygonalLink ℝ (Fin 3 → ℝ)} (t : Fin L.k → Prop) [DecidablePred t]
    (h : BoundsAnnulus (L.revComps t)) {i : Fin L.k} (hM : M.dedges = (L.comp i).dedges) (hu : DeltaEquiv unknot M) :
    ∃ (k : ℕ) (b : Bool) (s : Fin (closureLink (toBraidWord (twistWord (2 * k) b))).k → Prop) (_ : DecidablePred s),
      DeltaEquiv L ((closureLink (toBraidWord (twistWord (2 * k) b))).revComps s) := by
  have hk : L.k = 2 := h.1
  obtain ⟨B, L', s, _, m, l, hm, h1, h2, h3⟩ := h.exists_two_strand t hM hu
  have hk' : L'.k = 2 := (DeltaEquiv.card_eq h2).symm.trans ((DeltaEquiv.card_eq h1).symm.trans hk)
  obtain ⟨k, b, h4⟩ := exists_twist_of_reads hm h3 hk'
  -- the orientation of `L` itself
  obtain ⟨e, he⟩ := DeltaEquiv.exists_revComps h1
  have h5 := he t (fun j => t (e.symm j)) fun i => by change t (e.symm (e i)) ↔ t i; rw [e.symm_apply_apply]
  have h6 : DeltaEquiv L ((L.revComps t).revComps t) := deltaEquiv_of_dedges_eq (by
    rw [dedges_revComps_revComps t t (fun _ => False) fun i => by tauto]
    ext ⟨a, b⟩; rw [mem_dedges_revComps]
    simp only [false_and, false_or, not_false_eq_true, true_and]; exact edge_mem_comp)
  let u : Fin B.k → Prop := fun j => s j ↔ ¬ t (e.symm j)
  have h7 : DeltaEquiv ((B.revComps s).revComps fun j => t (e.symm j)) (B.revComps u) :=
    deltaEquiv_of_dedges_eq (dedges_revComps_revComps s _ u fun i => Iff.rfl)
  obtain ⟨e', he'⟩ := DeltaEquiv.exists_revComps (Relation.EqvGen.trans _ _ _ h2 h4)
  refine ⟨k, b, fun j => u (e'.symm j), inferInstance, ((h6.trans _ _ _ h5).trans _ _ _ h7).trans _ _ _ (he' u _ fun i => ?_)⟩
  change u (e'.symm (e' i)) ↔ u i
  rw [e'.symm_apply_apply]

/-! ### The trivial braid -/

/-- Three directions around the axis. -/
def dir₃ (k : ℕ) : ℝ × ℝ := if k = 0 then (1, 0) else if k = 1 then (-1, 1) else (0, -1)

/-- Circles of different sizes at different heights. -/
noncomputable def dat₃ {m : ℕ} (p : Fin (m + 1)) (_ : ℕ) : ℝ × ℝ := ((p.1 : ℝ) + 1, p.1)

lemma angData₃ (m : ℕ) : AngData 3 (1 : Equiv.Perm (Fin (m + 1))) dir₃ dat₃ := by
  have next : ∀ (p : Fin (m + 1)) k, angDataNext 3 (1 : Equiv.Perm (Fin (m + 1))) dat₃ p k = dat₃ p k := fun p k => by
    unfold angDataNext; split_ifs <;> rfl
  refine ⟨le_rfl, fun p k _ => by unfold dat₃; positivity, fun k hk => ?_, ?_, ?_⟩
  · interval_cases k <;> simp [dir₃, angDirNext, det2]
  · intro k k' hk hk' α β α' β' h1 h2 h3 h4 e
    interval_cases k <;> interval_cases k' <;> simp [dir₃, angDirNext, Prod.ext_iff] at e ⊢ <;> linarith [e.1, e.2]
  · intro k _ t _ p p' e
    rw [next, next, ← add_smul, ← add_smul, sub_add_cancel, one_smul, one_smul] at e
    have := (Prod.ext_iff.1 e).2
    exact Fin.ext (Nat.cast_injective this)

lemma next₃ {m : ℕ} (p : Fin (m + 1)) (k : ℕ) : angDataNext 3 (1 : Equiv.Perm (Fin (m + 1))) dat₃ p k = dat₃ p k := by
  unfold angDataNext; split_ifs <;> rfl

lemma reads₃ (m : ℕ) : PL.Reads (angData₃ m).link ([] : List (Fin m × Bool)) := by
  have ns : ∀ k p q, ¬ AngRead.Swaps 3 (1 : Equiv.Perm (Fin (m + 1))) dat₃ k p q := fun k p q h => by
    obtain ⟨h1, h2⟩ := h
    rw [next₃, next₃] at h2; exact lt_asymm h1 h2
  have A := angData₃ m
  refine ⟨3, le_rfl, 1, dir₃, dat₃, A.inj, A.pos, A.det, A.sec, ⟨fun k _ p q h => ?_, fun k _ p q p' q' h => (ns _ _ _ h).elim⟩, rfl, ?_⟩
  · have h : (p.1 : ℝ) + 1 = q.1 + 1 := h
    exact Fin.ext (Nat.cast_injective (add_right_cancel h))
  · unfold AngRead.word
    rw [List.filterMap_eq_nil_iff]
    intro k _
    unfold AngRead.letter
    rw [dif_neg]
    rintro ⟨p, q, h⟩; exact ns _ _ _ h

lemma height₃ {m : ℕ} (p : Fin (m + 1)) (k : ℕ) : angVert dir₃ dat₃ p k 2 = ((p.1 : ℝ) + 1)⁻¹ * p.1 := rfl

lemma low₃ {m : ℕ} (k : ℕ) : angVert dir₃ dat₃ (0 : Fin (m + 1)) k 2 < 1 / 4 := by
  rw [height₃]; simp

lemma high₃ {m : ℕ} {p : Fin (m + 1)} (k : ℕ) (hp : p ≠ 0) : 1 / 4 < angVert dir₃ dat₃ p k 2 := by
  have h1 : (1 : ℝ) ≤ p.1 := by exact_mod_cast Nat.one_le_iff_ne_zero.2 fun h => hp (Fin.ext h)
  rw [height₃, inv_mul_eq_div, lt_div_iff₀ (by linarith)]
  linarith

/-- **The closure of the trivial braid on two or more strands is split.** -/
theorem isSplit_trivial (m : ℕ) : IsSplit (closureLink ([] : BraidWord (m + 2))) := by
  have h1 := reads_deltaEquiv (reads₃ (m + 1)) rfl
  have e : toBraidWord ([] : List (Fin (m + 1) × Bool)) = [] := rfl
  rw [e] at h1
  have mem := (angData₃ (m + 1)).link_dedges
  have start : ∀ p : Fin (m + 2), (angVert dir₃ dat₃ p 0, passNext 3 1 (angVert dir₃ dat₃) p 0) ∈ (angData₃ (m + 1)).link.dedges := fun p => by
    rw [mem]; exact ⟨p, 0, by omega, rfl⟩
  have h0 : (1 : Fin (m + 2)) ≠ 0 := one_ne_zero
  refine ⟨(angData₃ (m + 1)).link, LinearMap.proj 2, 1 / 4, .symm _ _ h1, ?_, ⟨_, start 0, low₃ 0⟩, ⟨_, start 1, high₃ 0 h0⟩⟩
  rw [mem]
  rintro _ ⟨p, k, -, rfl⟩
  obtain ⟨k', h⟩ : ∃ k', passNext 3 (1 : Equiv.Perm (Fin (m + 2))) (angVert dir₃ dat₃) p k = angVert dir₃ dat₃ p k' := by
    unfold passNext; split_ifs
    exacts [⟨_, rfl⟩, ⟨0, rfl⟩]
  rw [h]
  by_cases hp : p = 0
  · subst hp; exact .inl ⟨low₃ _, low₃ _⟩
  · exact .inr ⟨high₃ _ hp, high₃ _ hp⟩

/-! ### The index -/

section index

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma annulusIndex_eq_zero (h : ∀ ε, BoundsAnnulus (orient L ε)) : annulusIndex L = 0 := by
  haveI : IsEmpty {ε : Bool // ¬ BoundsAnnulus (orient L ε)} := ⟨fun ε => ε.2 (h _)⟩
  exact Nat.card_of_isEmpty

lemma annulusIndex_eq_two (h : ∀ ε, ¬ BoundsAnnulus (orient L ε)) : annulusIndex L = 2 := by
  rw [annulusIndex, Nat.card_congr (Equiv.subtypeUnivEquiv h), Nat.card_eq_fintype_card]; rfl

lemma annulusIndex_eq_one (h : BoundsAnnulus (orient L true)) (h' : ¬ BoundsAnnulus (orient L false)) : annulusIndex L = 1 := by
  haveI : Unique {ε : Bool // ¬ BoundsAnnulus (orient L ε)} := ⟨⟨⟨false, h'⟩⟩, fun ⟨ε, hε⟩ => Subtype.ext (by
    cases ε with
    | false => rfl
    | true => exact (hε h).elim)⟩
  exact Nat.card_unique

end index

lemma boundsAnnulus_orient_true {k : ℕ} (hk : k ≠ 0) (b : Bool) : BoundsAnnulus (orient (closureLink (toBraidWord (twistWord (2 * k) b))) true) := by
  have h := boundsAnnulus_antiparallel hk b
  have h2 : (closureLink (toBraidWord (twistWord (2 * k) b))).k = 2 := h.1
  unfold antiparallelClosure at h
  rw [boundsAnnulus_revComps_iff h2] at h
  have h3 : repOf (toBraidWord (twistWord (2 * k) b)) ⟨0, by change 0 < (closureLink _).k; omega⟩ <
      repOf (toBraidWord (twistWord (2 * k) b)) ⟨1, by change 1 < (closureLink _).k; omega⟩ :=
    ((reps _).orderEmbOfFin rfl).strictMono (by rw [Fin.lt_def]; exact one_pos)
  have h4 : ∀ x y : Fin 2, x < y → (!decide (x = 1 ↔ y = 1)) = true := by decide
  rwa [h4 _ _ h3] at h

/-- **The index of the torus link `T(2, 2 k)`**, for `k ≠ 0`. -/
theorem annulusIndex_torus {k : ℕ} (hk : k ≠ 0) (b : Bool) :
    annulusIndex (closureLink (toBraidWord (twistWord (2 * k) b))) = if k = 1 then 0 else 1 := by
  have h1 := boundsAnnulus_orient_true hk b
  have h2 := boundsAnnulus_orient_false.trans (boundsAnnulus_parallel_iff hk b)
  split_ifs with h
  · exact annulusIndex_eq_zero fun ε => by cases ε; exacts [h2.2 h, h1]
  · exact annulusIndex_eq_one h1 fun h' => h (h2.1 h')

/-- `L` is the torus link `T(2, 2 k)`, or `T(2, - 2 k)`, up to the orientation of its components. -/
def IsTorusTwo (L : PolygonalLink ℝ (Fin 3 → ℝ)) (k : ℕ) : Prop :=
  ∃ (b : Bool) (s : Fin (closureLink (toBraidWord (twistWord (2 * k) b))).k → Prop) (_ : DecidablePred s),
    DeltaEquiv L ((closureLink (toBraidWord (twistWord (2 * k) b))).revComps s)

theorem IsTorusTwo.annulusIndex_eq {L : PolygonalLink ℝ (Fin 3 → ℝ)} {k : ℕ} (h : IsTorusTwo L k) (hL : L.k = 2) (hk : k ≠ 0) :
    annulusIndex L = if k = 1 then 0 else 1 := by
  obtain ⟨b, s, _, h⟩ := h
  rw [annulusIndex_eq_of_unoriented hL h, annulusIndex_torus hk b]

/-- **The classification for a link with an unknotted component**: the index is `2`, or the link is a torus link `T(2, 2 k)`. -/
theorem annulusIndex_cases {L M : PolygonalLink ℝ (Fin 3 → ℝ)} (hs : ¬ IsSplit L) {i : Fin L.k}
    (hM : M.dedges = (L.comp i).dedges) (hu : DeltaEquiv unknot M) : annulusIndex L = 2 ∨ ∃ k, k ≠ 0 ∧ IsTorusTwo L k := by
  by_cases h : ∃ ε, BoundsAnnulus (orient L ε)
  · obtain ⟨ε, h⟩ := h
    obtain ⟨k, b, s, i, h1⟩ := exists_twist_of_boundsAnnulus _ h hM hu
    refine .inr ⟨k, ?_, b, s, i, h1⟩
    rintro rfl
    exact hs ((isSplit_trivial 0).of_unoriented h1)
  · push_neg at h
    exact .inl (annulusIndex_eq_two h)

/-- The three values, in terms of the torus links. -/
theorem annulusIndex_iff {L M : PolygonalLink ℝ (Fin 3 → ℝ)} (hs : ¬ IsSplit L) (hk : L.k = 2) {i : Fin L.k}
    (hM : M.dedges = (L.comp i).dedges) (hu : DeltaEquiv unknot M) :
    (annulusIndex L = 0 ↔ IsTorusTwo L 1) ∧ (annulusIndex L = 1 ↔ ∃ k, 2 ≤ k ∧ IsTorusTwo L k) ∧
      (annulusIndex L = 2 ↔ ∀ k, k ≠ 0 → ¬ IsTorusTwo L k) := by
  have h1 := annulusIndex_cases hs hM hu
  have h0 : ∀ k, k ≠ 0 → IsTorusTwo L k → annulusIndex L = if k = 1 then 0 else 1 := fun k h h' => h'.annulusIndex_eq hk h
  refine ⟨⟨fun h => ?_, fun h => h0 1 one_ne_zero h⟩, ⟨fun h => ?_, fun ⟨k, h, h'⟩ => ?_⟩, ⟨fun h k h' h'' => ?_, fun h => ?_⟩⟩
  · obtain h2 | ⟨k, h2, h3⟩ := h1
    · omega
    · have h4 := h0 k h2 h3
      split_ifs at h4 with h5
      · exact h5 ▸ h3
      · omega
  · obtain h2 | ⟨k, h2, h3⟩ := h1
    · omega
    · have h4 := h0 k h2 h3
      split_ifs at h4 with h5
      · omega
      · exact ⟨k, by omega, h3⟩
  · rw [h0 k (by omega) h', if_neg (by omega)]
  · have h4 := h0 k h' h''
    split_ifs at h4 <;> omega
  · exact h1.resolve_right fun ⟨k, h2, h3⟩ => h k h2 h3

/-! ### Closed braids on three strands -/

/-- **A closed braid on three strands with two components has an unknotted component**, the closure of one strand. -/
theorem exists_unknot_comp (w : BraidWord 3) (hw : components w = 2) :
    ∃ (i : Fin (closureLink w).k) (M : PolygonalLink ℝ (Fin 3 → ℝ)), M.dedges = ((closureLink w).comp i).dedges ∧ DeltaEquiv unknot M := by
  obtain ⟨p, hp⟩ : ∃ p, endPerm w p = p := by
    rw [components_eq_numCycles] at hw
    have h : ∃ p, closurePerm w p = p := by
      revert hw; generalize closurePerm w = π; revert π; decide
    obtain ⟨p, hp⟩ := h
    exact ⟨p, by rw [endPerm_eq_inv, Equiv.Perm.inv_eq_iff_eq]; exact hp.symm⟩
  have h1 : p ∈ reps w := by
    simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and]
    exact fun s h => (h.eq_of_left hp).le
  obtain ⟨c, hc⟩ : p ∈ Set.range ((reps w).orderEmbOfFin rfl) := by rw [Finset.range_orderEmbOfFin]; exact h1
  have hc : repOf w c = p := hc
  refine ⟨c, _, ?_, .symm _ _ (closureLink_comp_deltaEquiv_unknot w c (by rw [hc]; exact hp))⟩
  ext e; exact ⟨fun ⟨_, h⟩ => h, fun h => ⟨(0 : Fin 1), h⟩⟩

/-- **The classification of closed braids on three strands by the orientation-annulus index.** Let the closure of `w` have two components
and be non-split. The index is `0` exactly for the Hopf link, `1` exactly for the torus links `T(2, 2 k)` with `|k| ≥ 2`, and `2` for all
other links. -/
theorem annulusIndex_threeBraid (w : BraidWord 3) (hw : components w = 2) (hs : ¬ IsSplit (closureLink w)) :
    (annulusIndex (closureLink w) = 0 ↔ IsTorusTwo (closureLink w) 1) ∧
      (annulusIndex (closureLink w) = 1 ↔ ∃ k, 2 ≤ k ∧ IsTorusTwo (closureLink w) k) ∧
      (annulusIndex (closureLink w) = 2 ↔ ∀ k, k ≠ 0 → ¬ IsTorusTwo (closureLink w) k) := by
  obtain ⟨i, M, h1, h2⟩ := exists_unknot_comp w hw
  exact annulusIndex_iff hs ((closureLink_k_eq_components w).trans hw) h1 h2

end QOU.MathlibExt.PL.GeomBraid
