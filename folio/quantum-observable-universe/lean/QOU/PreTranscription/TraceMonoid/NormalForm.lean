import QOU.PreTranscription.TraceMonoid.Dependence
import Mathlib.Data.Finset.NoncommProd

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Cartier–Foata normal form of a trace

A *step* is a finite set of pairwise independent letters, read as the product of its letters.

* `existsUnique_foata`: every trace is the product of exactly one list of nonempty steps in which
  every letter of a step depends on some letter of the step before it.
* `eq_of_braid`: `a * b * a = b * a * b` forces `a = b` in a trace monoid.

-- Ref: [cartier-foata1969]; [diekert1990].
-/

set_option autoImplicit false

namespace QOU.PreTranscription.TraceMonoid

open QOU.PreTranscription.T0TraceProjection

universe u

variable {E : Type u} {I : E → E → Prop} [DecidableEq E] [Std.Symm I] [Std.Irrefl I]

namespace Trace

/-- Elements of a trace monoid that satisfy the braid relation are equal. -/
theorem eq_of_braid {a b : Trace I} (h : a * b * a = b * a * b) : a = b := by
  refine ext_pr fun s t hst => ?_
  have h1 := congrArg (pr hst) h
  simp only [pr_mul, List.append_assoc] at h1
  have h2 := congrArg List.length h1
  simp only [List.length_append] at h2
  exact (List.append_inj h1 (by omega)).1

/-! ## Letters of a trace -/

/-- The letter `a` occurs in the trace `u`. -/
def Occurs (a : E) (u : Trace I) : Prop := a ∈ pr (irrefl_of I a) u

theorem mem_pr_iff {s t a : E} (h : ¬ I s t) (ha : a = s ∨ a = t) (u : Trace I) :
    a ∈ pr h u ↔ Occurs a u := by
  induction u using ind with
  | h l => exact (mem_pr h ha l).trans (mem_pr (irrefl_of I a) (.inl rfl) l).symm

omit [Std.Irrefl I] in
theorem eq_or_eq_of_mem_pr {s t a : E} (h : ¬ I s t) {u : Trace I} (ha : a ∈ pr h u) :
    a = s ∨ a = t := by
  induction u using ind with
  | h l => simpa using (List.mem_filter.1 ha).2

theorem occurs_mul {a : E} {u v : Trace I} : Occurs a (u * v) ↔ Occurs a u ∨ Occurs a v := by
  unfold Occurs; rw [pr_mul, List.mem_append]

theorem occurs_letter {a b : E} : Occurs a (mk [b] : Trace I) ↔ a = b := by
  unfold Occurs; rw [mem_pr _ (.inl rfl), List.mem_singleton]

theorem not_occurs_one (a : E) : ¬ Occurs a (1 : Trace I) := List.not_mem_nil

theorem occurs_mono {a : E} {u w : Trace I} (h : u ≤ w) (ha : Occurs a u) : Occurs a w := by
  obtain ⟨v, rfl⟩ := h; exact occurs_mul.2 (.inl ha)

omit [DecidableEq E] [Std.Symm I] [Std.Irrefl I] in
theorem commute_letter {a b : E} (h : I a b) : Commute (mk [a] : Trace I) (mk [b]) := mk_swap h

/-- Two commuting prefixes of `w` without a common letter have their product as a prefix. -/
theorem mul_le_of_commute {x y w : Trace I} (hx : x ≤ w) (hy : y ≤ w) (hc : Commute x y)
    (h : ∀ a, Occurs a x → ¬ Occurs a y) : x * y ≤ w := by
  refine le_iff.2 fun s t hst => ?_
  have h1 := congrArg (pr hst) hc.eq
  rw [pr_mul, pr_mul] at h1
  rw [pr_mul]
  rcases ex : pr hst x with _ | ⟨a, p⟩
  · exact le_iff.1 hy s t hst
  · rcases ey : pr hst y with _ | ⟨b, q⟩
    · rw [List.append_nil, ← ex]; exact le_iff.1 hx s t hst
    · rw [ex, ey] at h1
      have hab : a = b := (List.cons.inj h1).1
      have ha : a ∈ pr hst x := by rw [ex]; exact List.mem_cons_self
      have hb : a ∈ pr hst y := by rw [ey, hab]; exact List.mem_cons_self
      have hst' := eq_or_eq_of_mem_pr hst ha
      exact absurd ((mem_pr_iff hst hst' y).1 hb) (h a ((mem_pr_iff hst hst' x).1 ha))

/-- If a letter `a` that does not occur in `u` can come first in `u * v`, then it is independent of
every letter of `u` and can come first in `v`. -/
theorem letter_le_mul {a : E} {u v : Trace I} (h : mk [a] ≤ u * v) (ha : ¬ Occurs a u) :
    (∀ b, Occurs b u → I a b) ∧ mk [a] ≤ v := by
  -- a pair of dependent letters that contains `a` sees no letter of `u`
  have key : ∀ s t (hst : ¬ I s t), a = s ∨ a = t → pr hst u = [] := by
    intro s t hst has
    have h1 := le_iff.1 h s t hst
    rw [pr_letter hst has, pr_mul] at h1
    rcases eu : pr hst u with _ | ⟨c, r⟩
    · rfl
    · rw [eu, List.cons_append, List.cons_prefix_cons] at h1
      exact absurd ((mem_pr_iff hst has u).1 (by rw [eu, h1.1]; exact List.mem_cons_self)) ha
  refine ⟨fun b hb => ?_, le_iff.2 fun s t hst => ?_⟩
  · by_contra hd
    have h1 := (mem_pr_iff hd (.inr rfl) u).2 hb
    rw [key a b hd (.inl rfl)] at h1
    exact List.not_mem_nil h1
  · by_cases has : a = s ∨ a = t
    · have h1 := le_iff.1 h s t hst
      rwa [pr_mul, key s t hst has] at h1
    · rw [pr_letter_of_not hst has]; exact List.nil_prefix

/-! ## Steps -/

variable (I) in
/-- A *step*: a finite set of pairwise independent letters. -/
def IndepSet : Type u := {S : Finset E // (S : Set E).Pairwise I}

/-- The trace of a step: the product of its letters, in any order. -/
def stepTrace (S : IndepSet I) : Trace I :=
  S.1.noncommProd (fun a => mk [a]) fun _ ha _ hb hab => commute_letter (S.2 ha hb hab)

theorem occurs_stepTrace {S : IndepSet I} {b : E} : Occurs b (stepTrace S) ↔ b ∈ S.1 := by
  obtain ⟨S, hS⟩ := S
  unfold stepTrace
  induction S using Finset.induction_on with
  | empty => first | exact not_occurs_one b | (erw [Finset.noncommProd_empty]; simpa using not_occurs_one b)
  | @insert a S ha ih =>
    erw [Finset.noncommProd_insert_of_notMem _ _ _ _ ha]
    rw [occurs_mul, occurs_letter,
      ih (hS.mono (by simp)), Finset.mem_insert]

/-- A step is a prefix of `u` when each of its letters is. -/
theorem stepTrace_le {S : IndepSet I} {u : Trace I} (h : ∀ a ∈ S.1, mk [a] ≤ u) :
    stepTrace S ≤ u := by
  obtain ⟨S, hS⟩ := S
  induction S using Finset.induction_on with
  | empty => exact bot_le
  | @insert a S ha ih =>
    have hS' : (S : Set E).Pairwise I := hS.mono (by simp)
    have h1 := ih hS' fun b hb => h b (Finset.mem_insert_of_mem hb)
    have h2 : stepTrace (⟨insert a S, hS⟩ : IndepSet I) = mk [a] * stepTrace ⟨S, hS'⟩ := by
      unfold stepTrace
      exact Finset.noncommProd_insert_of_notMem _ _ _ _ ha
    rw [h2]
    refine mul_le_of_commute (h a (Finset.mem_insert_self a S)) h1 ?_ fun b hb => ?_
    · refine Finset.noncommProd_commute _ _ _ _ fun b hb => commute_letter ?_
      exact hS (by simp) (by simp [hb]) (fun hab => ha (hab ▸ hb))
    · rw [occurs_letter.1 hb, occurs_stepTrace]
      exact ha

/-- A list of steps is in *normal form* when no step is empty and every letter of a step depends on
some letter of the step before it. -/
def IsFoata (L : List (IndepSet I)) : Prop :=
  (∀ S ∈ L, S.1.Nonempty) ∧ L.IsChain fun S T => ∀ t ∈ T.1, ∃ s ∈ S.1, ¬ I s t

/-- The trace of a list of steps. -/
def foataTrace (L : List (IndepSet I)) : Trace I := (L.map stepTrace).prod

omit [DecidableEq E] [Std.Symm I] [Std.Irrefl I] in
theorem foataTrace_cons (S : IndepSet I) (L : List (IndepSet I)) :
    foataTrace (S :: L) = stepTrace S * foataTrace L := by
  simp [foataTrace]

theorem not_letter_le_one (a : E) : ¬ (mk [a] : Trace I) ≤ 1 := fun h =>
  not_occurs_one a (occurs_mono h (occurs_letter.2 rfl))

/-- The letters of a step are prefixes of its trace. -/
theorem letter_le_stepTrace {S : IndepSet I} {a : E} (ha : a ∈ S.1) :
    mk [a] ≤ stepTrace S := by
  unfold stepTrace
  rw [← Finset.mul_noncommProd_erase S.1 ha]
  exact ⟨_, rfl⟩

/-- The first step of a normal form is the set of letters that can come first. -/
theorem letter_le_foata_iff {S : IndepSet I} {L : List (IndepSet I)} (h : IsFoata (S :: L))
    (a : E) : mk [a] ≤ foataTrace (S :: L) ↔ a ∈ S.1 := by
  constructor
  · induction L generalizing S with
    | nil =>
      intro hle
      by_contra ha
      rw [foataTrace_cons] at hle
      exact not_letter_le_one a (letter_le_mul hle (mt occurs_stepTrace.1 ha)).2
    | cons T L ih =>
      intro hle
      by_contra ha
      rw [foataTrace_cons] at hle
      obtain ⟨h1, h2⟩ := letter_le_mul hle (mt occurs_stepTrace.1 ha)
      have h3 := List.isChain_cons_cons.mp h.2
      obtain ⟨s, hs, hd⟩ := h3.1 a
        (ih ⟨fun R hR => h.1 R (List.mem_cons_of_mem _ hR), h3.2⟩ h2)
      exact hd (symmI (h1 s (occurs_stepTrace.2 hs)))
  · intro ha
    rw [foataTrace_cons]
    exact (letter_le_stepTrace ha).trans ⟨_, rfl⟩

omit [DecidableEq E] [Std.Symm I] [Std.Irrefl I] in
theorem IsFoata.tail {S : IndepSet I} {L : List (IndepSet I)} (h : IsFoata (S :: L)) :
    IsFoata L :=
  ⟨fun R hR => h.1 R (List.mem_cons_of_mem _ hR), h.2.tail⟩

/-- A normal form is determined by its trace. -/
theorem foata_unique : ∀ {L L' : List (IndepSet I)}, IsFoata L → IsFoata L' →
    foataTrace L = foataTrace L' → L = L'
  | [], [], _, _, _ => rfl
  | [], S :: L, _, h, e => by
    obtain ⟨a, ha⟩ := h.1 S (by simp)
    exact absurd (e ▸ (letter_le_foata_iff h a).mpr ha) (not_letter_le_one a)
  | S :: L, [], h, _, e => by
    obtain ⟨a, ha⟩ := h.1 S (by simp)
    exact absurd (e ▸ (letter_le_foata_iff h a).mpr ha) (not_letter_le_one a)
  | S :: L, S' :: L', h, h', e => by
    have hS : S = S' := Subtype.ext (Finset.ext fun a => by
      rw [← letter_le_foata_iff h, ← letter_le_foata_iff h', e])
    subst hS
    rw [foataTrace_cons, foataTrace_cons] at e
    rw [foata_unique h.tail h'.tail (mul_left_cancel e)]

/-- Every trace has a normal form. -/
theorem exists_foata (u : Trace I) :
    ∃ L : List (IndepSet I), IsFoata L ∧ foataTrace L = u := by
  induction hn : len u using Nat.strong_induction_on generalizing u with
  | h n ih =>
    by_cases hu : u = 1
    · exact ⟨[], ⟨by simp, List.isChain_nil⟩, hu.symm⟩
    have hfin : {a : E | (mk [a] : Trace I) ≤ u}.Finite := by
      refine Set.Finite.of_finite_image (f := fun a => (mk [a] : Trace I))
        ((finite_Iic u).subset ?_) ?_
      · rintro _ ⟨a, ha, rfl⟩
        exact ha
      · intro a _ b _ hab
        have h1 : (mk [a] : Trace I) = mk [b] := hab
        exact occurs_letter.1 (h1 ▸ occurs_letter.2 rfl)
    have hind : (hfin.toFinset : Set E).Pairwise I := by
      intro a ha b hb hab
      simp only [Set.Finite.coe_toFinset, Set.mem_setOf_eq] at ha hb
      obtain ⟨v, rfl⟩ := hb
      refine (letter_le_mul ha (mt occurs_letter.1 hab)).1 b (occurs_letter.2 rfl)
    let S : IndepSet I := ⟨hfin.toFinset, hind⟩
    have memS : ∀ a, a ∈ S.1 ↔ (mk [a] : Trace I) ≤ u := fun a => by simp [S]
    have hne : S.1.Nonempty := by
      induction u using ind with
      | h l =>
        rcases l with _ | ⟨a, l⟩
        · exact absurd rfl hu
        · exact ⟨a, (memS a).mpr ⟨mk l, rfl⟩⟩
    obtain ⟨u', hu'⟩ := stepTrace_le (S := S) (u := u) fun a ha => (memS a).mp ha
    have hlen : len u' < n := by
      obtain ⟨a, ha⟩ := hne
      obtain ⟨z, hz⟩ := letter_le_stepTrace ha
      rw [← hn, ← hu', len_mul, ← hz, len_mul]
      change len u' < 1 + len z + len u'
      omega
    obtain ⟨L, hL, hL'⟩ := ih _ hlen u' rfl
    refine ⟨S :: L, ⟨?_, ?_⟩, by rw [foataTrace_cons, hL', hu']⟩
    · intro R hR
      rcases List.mem_cons.mp hR with rfl | hR
      · exact hne
      · exact hL.1 R hR
    · rcases L with _ | ⟨T, L⟩
      · exact List.isChain_singleton _
      · refine List.isChain_cons_cons.mpr ⟨fun t ht => ?_, hL.2⟩
        by_contra hcon
        push_neg at hcon
        have h1 : mk [t] ≤ u' := hL' ▸ (letter_le_foata_iff hL t).mpr ht
        obtain ⟨z, hz⟩ := h1
        have hc : Commute (mk [t]) (stepTrace S) :=
          Finset.noncommProd_commute _ _ _ _ fun b hb => commute_letter (symmI (hcon b hb))
        have h2 : t ∈ S.1 := (memS t).mpr
          ⟨stepTrace S * z, by rw [← mul_assoc, hc.eq, mul_assoc, hz, hu']⟩
        exact irrefl_of I t (hcon t h2)

/-- **The Cartier–Foata normal form.** Every trace is the product of exactly one list of nonempty
steps in which every letter of a step depends on some letter of the step before it. -/
theorem existsUnique_foata (u : Trace I) :
    ∃! L : List (IndepSet I), IsFoata L ∧ foataTrace L = u := by
  obtain ⟨L, hL, h⟩ := exists_foata u
  exact ⟨L, ⟨hL, h⟩, fun L' h' => foata_unique h'.1 hL (h'.2.trans h.symm)⟩

end Trace

end QOU.PreTranscription.TraceMonoid
