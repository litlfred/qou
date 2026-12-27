/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Data.Finite.Defs
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Bounds.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Tactic

set_option autoImplicit false

/-!
# A cycle cut into three arcs, each with a growing and a shrinking part

* `ThreeArcs` : a cycle `nx` on a finite set, cut at three elements `w 0`, `w 1`, `w 2`; each arc has a first part `u r = true` and a second
  part `u r = false`,
* `exists_crossing` : on a cycle, a set `A` that one enters with a negative and leaves with a positive value contains one zero, and the
  values grow from negative to positive,
* `ThreeArcs.exists_exponent` : **there is a function that is `0` at the three elements, grows on the first part of each arc, has equal
  values at the two ends of the step between the parts, and falls on the second part.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

/-- **One crossing.** The function `val` changes its sign only through zero, and `A` has at most one zero. -/
theorem exists_crossing {I : Type*} {nx : I → I} (hinj : Function.Injective nx) (orbit : ∀ O : Set I, O.Nonempty → (∀ r ∈ O, nx r ∈ O) → O = Set.univ)
    {A : Set I} (h1 : A.Nonempty) (h2 : A ≠ Set.univ) {val : I → ℝ} (a : ∀ r, r ∉ A → nx r ∈ A → val (nx r) < 0)
    (b : ∀ r ∈ A, nx r ∉ A → 0 < val r) (c : ∀ r ∈ A, nx r ∈ A → ¬(val r < 0 ∧ 0 < val (nx r)) ∧ ¬(0 < val r ∧ val (nx r) < 0))
    (d : ∀ r ∈ A, ∀ s ∈ A, val r = 0 → val s = 0 → r = s) :
    ∃ w ∈ A, val w = 0 ∧ (nx w ∈ A ∧ 0 < val (nx w)) ∧ (∀ r ∈ A, 0 < val r → nx r ∈ A → 0 < val (nx r)) ∧
      (∀ r ∈ A, val r < 0 → nx r ∈ A ∧ val (nx r) ≤ 0) ∧ ∀ r ∈ A, val r = 0 → r = w := by
  -- a set that contains the element before each of its elements is everything
  have back : ∀ O : Set I, O.Nonempty → (∀ r, nx r ∈ O → r ∈ O) → O = Set.univ := by
    intro O hO h
    by_contra hne
    have := orbit Oᶜ (Set.nonempty_compl.2 hne) fun r hr hr' => hr (h r hr')
    rw [Set.compl_univ_iff] at this
    exact hO.ne_empty this
  obtain ⟨p, hp, hp'⟩ : ∃ r ∈ A, nx r ∉ A := by
    by_contra hcon; push_neg at hcon; exact h2 (orbit A h1 hcon)
  obtain ⟨n, hn, -⟩ : ∃ r, r ∉ A ∧ nx r ∈ A := by
    by_contra hcon; push_neg at hcon; exact h2 (back A h1 fun r hr => by_contra fun h => hcon r h hr)
  have hP : p ∈ {r | r ∈ A ∧ 0 < val r} := ⟨hp, b p hp hp'⟩
  have ex : ∃ w ∈ A, val w = 0 := by
    by_contra hcon; push_neg at hcon
    have := back {r | r ∈ A ∧ 0 < val r} ⟨p, hP⟩ (by
      rintro r ⟨r1, r2⟩
      have r3 : r ∈ A := by_contra fun h => (a r h r1).not_gt r2
      exact ⟨r3, (hcon r r3).symm.lt_of_le (not_lt.1 fun h => (c r r3 r1).1 ⟨h, r2⟩)⟩)
    exact hn (this.ge (Set.mem_univ n)).1
  obtain ⟨w, w1, w2⟩ := ex
  have uniq : ∀ r ∈ A, val r = 0 → r = w := fun r hr h => d r hr w w1 h w2
  -- the element after the zero is positive
  have s1 : nx w ∈ A ∧ 0 < val (nx w) := by
    by_contra hcon
    have := back {r | r ∈ A ∧ 0 < val r} ⟨p, hP⟩ (by
      rintro r ⟨r1, r2⟩
      have r3 : r ∈ A := by_contra fun h => (a r h r1).not_gt r2
      refine ⟨r3, lt_of_le_of_ne (not_lt.1 fun h => (c r r3 r1).1 ⟨h, r2⟩) fun h => ?_⟩
      rw [uniq r r3 h.symm] at r1 r2; exact hcon ⟨r1, r2⟩)
    exact hn (this.ge (Set.mem_univ n)).1
  -- the element before the zero is not positive
  have s2 : ∀ r ∈ A, 0 < val r → nx r ≠ w := by
    intro r hr h e
    have := back {r | r ∈ A ∧ 0 ≤ val r} ⟨p, hP.1, hP.2.le⟩ (by
      rintro r' ⟨r1, r2⟩
      have r3 : r' ∈ A := by_contra fun h => (a r' h r1).not_ge r2
      refine ⟨r3, ?_⟩
      rcases r2.lt_or_eq with r2 | r2
      · exact not_lt.1 fun h => (c r' r3 r1).1 ⟨h, r2⟩
      · obtain rfl := hinj ((uniq _ r1 r2.symm).trans e.symm); exact h.le)
    exact hn (this.ge (Set.mem_univ n)).1
  refine ⟨w, w1, w2, s1, fun r hr h h' => ?_, fun r hr h => ?_, uniq⟩
  · exact lt_of_le_of_ne (not_lt.1 fun h3 => (c r hr h').2 ⟨h, h3⟩) fun h3 => s2 r hr h (uniq _ h' h3.symm)
  · have h' : nx r ∈ A := by_contra fun h' => (b r hr h').not_gt h
    exact ⟨h', not_lt.1 fun h3 => (c r hr h').1 ⟨h, h3⟩⟩

/-- A cycle in three arcs. -/
structure ThreeArcs {I : Type*} (nx : I → I) (w : Fin 3 → I) (sd : I → Fin 3) (u : I → Bool) : Prop where
  inj : Function.Injective nx
  orbit : ∀ O : Set I, O.Nonempty → (∀ r ∈ O, nx r ∈ O) → O = Set.univ
  start : ∀ i, u (w i) = true ∧ sd (w i) = i ∧ u (nx (w i)) = true
  up : ∀ {r}, u r = true → sd (nx r) = sd r ∧ nx r ≠ w (sd r)
  down : ∀ {r}, u r = false → (u (nx r) = false ∧ sd (nx r) = sd r) ∨ nx r = w (sd r + 1)

namespace ThreeArcs

variable {I : Type*} {nx : I → I} {w : Fin 3 → I} {sd : I → Fin 3} {u : I → Bool} (h : ThreeArcs nx w sd u)
include h

lemma exists_iter (r : I) : ∃ k, nx^[k] (w (sd r)) = r := by
  have := h.orbit {r' | ∃ k, nx^[k] (w (sd r)) = r'} ⟨_, 0, rfl⟩ (by
    rintro _ ⟨k, rfl⟩; exact ⟨k + 1, Function.iterate_succ_apply' _ _ _⟩)
  exact this.ge (Set.mem_univ r)

variable (nx w sd) in
omit h in
/-- The number of steps from the start of the arc. -/
noncomputable def age (r : I) : ℕ := sInf {k | nx^[k] (w (sd r)) = r}

lemma age_spec (r : I) : nx^[age nx w sd r] (w (sd r)) = r := Nat.sInf_mem (h.exists_iter r)

omit h in
lemma age_le {r : I} {k : ℕ} (hk : nx^[k] (w (sd r)) = r) : age nx w sd r ≤ k := Nat.sInf_le hk

lemma age_inj {r s : I} (hs : sd r = sd s) (e : age nx w sd r = age nx w sd s) : r = s := by
  rw [← h.age_spec r, ← h.age_spec s, hs, e]

lemma age_next {r : I} (hs : sd (nx r) = sd r) (hw : nx r ≠ w (sd r)) : age nx w sd (nx r) = age nx w sd r + 1 := by
  refine le_antisymm (age_le (by rw [hs, Function.iterate_succ_apply', h.age_spec])) ?_
  have h1 := h.age_spec (nx r)
  rw [hs] at h1
  rcases hk : age nx w sd (nx r) with _ | k
  · rw [hk] at h1; exact absurd h1.symm hw
  · rw [hk, Function.iterate_succ_apply'] at h1
    exact Nat.succ_le_succ (age_le (h.inj h1))

lemma age_start (i : Fin 3) : age nx w sd (w i) = 0 := Nat.le_zero.1 (age_le (by rw [(h.start i).2.1]; rfl))

/-- The step before an element that is not a start. -/
lemma prev {r p : I} (hp : nx p = r) (hr : r ≠ w (sd r)) : sd p = sd r ∧ (u r = true → u p = true) ∧ age nx w sd r = age nx w sd p + 1 := by
  subst hp
  cases hu : u p
  · rcases h.down hu with ⟨h1, h2⟩ | h1
    · exact ⟨h2.symm, fun h3 => absurd (h1.symm.trans h3) (by decide), h.age_next h2 (h2 ▸ hr)⟩
    · exact absurd (by rw [h1, (h.start _).2.1]) hr
  · exact ⟨(h.up hu).1.symm, fun _ => rfl, h.age_next (h.up hu).1 (h.up hu).2⟩

/-- The elements before `r` on its arc. -/
lemma before : ∀ (n : ℕ) (r : I), age nx w sd r = n → ∀ j ≤ n, ∃ p, sd p = sd r ∧ age nx w sd p = j ∧ (u r = true → u p = true) ∧
    (j < n → sd (nx p) = sd r ∧ (u r = true → u (nx p) = true)) := by
  intro n
  induction n with
  | zero => intro r hr j hj; exact ⟨r, rfl, by omega, id, fun h => by omega⟩
  | succ n ih =>
    intro r hr j hj
    rcases Nat.lt_or_ge n j with h1 | h1
    · exact ⟨r, rfl, by omega, id, fun h => by omega⟩
    · have h2 := h.age_spec r
      rw [hr, Function.iterate_succ_apply'] at h2
      obtain ⟨h3, h4, h5⟩ := h.prev h2 (fun e => by have := h.age_start (sd r); rw [← e] at this; omega)
      obtain ⟨p, p1, p2, p3, p4⟩ := ih (nx^[n] (w (sd r))) (by omega) j h1
      refine ⟨p, p1.trans h3, p2, fun hu => p3 (h4 hu), fun hj => ?_⟩
      rcases h1.lt_or_eq with h6 | h6
      · exact ⟨(p4 h6).1.trans h3, fun hu => (p4 h6).2 (h4 hu)⟩
      · have : p = nx^[n] (w (sd r)) := h.age_inj p1 (by omega)
        rw [this, h2]; exact ⟨rfl, id⟩

/-- **The exponents.** -/
theorem exists_exponent [Finite I] : ∃ E : I → ℕ, (∀ i, E (w i) = 0) ∧ (∀ r, u r = true → E r = 0 → r = w (sd r)) ∧ (∀ r, u r = false → 0 < E r) ∧
    (∀ {r}, u r = true → u (nx r) = true → E r < E (nx r)) ∧ (∀ {r}, u r = true → u (nx r) = false → E (nx r) = E r) ∧
    (∀ {r}, u r = false → E (nx r) < E r) ∧ (∀ {r s}, u r = u s → sd r = sd s → E r = E s → r = s) ∧
    (∀ {r s}, u r = true → u s = true → sd r = sd s → E s < E r → nx s = r ∨ E (nx s) < E r) ∧
    (∀ {r s}, u r = false → u s = false → sd r = sd s → E s < E r → s = nx r ∨ E s < E (nx r)) ∧
    ∀ {r s}, u r = true → u (nx r) = false → u s = false → sd r = sd s → s = nx r ∨ E s < E r := by
  obtain ⟨M, hM⟩ := (Set.finite_range (age nx w sd)).bddAbove
  replace hM : ∀ r, age nx w sd r ≤ M := fun r => hM ⟨r, rfl⟩
  -- an element of the first part is before the last element of the first part
  have last : ∀ {r s}, u r = true → u (nx r) = false → sd r = sd s → (u s = true → age nx w sd s ≤ age nx w sd r) ∧ (u s = false → age nx w sd r + 1 ≤ age nx w sd s) := by
    intro r s h1 h2 h3
    constructor
    · intro h4
      by_contra h5
      obtain ⟨p, p1, p2, -, p4⟩ := h.before _ s rfl (age nx w sd r) (by omega)
      obtain rfl := h.age_inj (p1.trans h3.symm) p2
      have := (p4 (by omega)).2 h4
      rw [h2] at this; exact absurd this (by decide)
    · intro h4
      by_contra h5
      obtain ⟨p, p1, p2, p3, -⟩ := h.before _ r rfl (age nx w sd s) (by omega)
      obtain rfl := h.age_inj (p1.trans h3) p2
      have := p3 h1
      rw [h4] at this; exact absurd this (by decide)
  set E : I → ℕ := fun r => bif u r then (bif u (nx r) then age nx w sd r else 2 * M + 2 - (age nx w sd r + 1)) else 2 * M + 2 - age nx w sd r with hE
  have e1 : ∀ {r}, u r = true → u (nx r) = true → E r = age nx w sd r := fun h1 h2 => by simp only [hE, h1, h2, cond_true]
  have e2 : ∀ {r}, u r = true → u (nx r) = false → E r = 2 * M + 2 - (age nx w sd r + 1) := fun h1 h2 => by
    simp only [hE, h1, h2, cond_true, cond_false]
  have e3 : ∀ {r}, u r = false → E r = 2 * M + 2 - age nx w sd r := fun h1 => by simp only [hE, h1, cond_false]
  have e0 : ∀ i, E (w i) = 0 := fun i => by rw [e1 (h.start i).1 (h.start i).2.2, h.age_start]
  have an : ∀ {r}, u r = true → age nx w sd (nx r) = age nx w sd r + 1 := fun h1 => h.age_next (h.up h1).1 (h.up h1).2
  have ad : ∀ {r}, u r = false → u (nx r) = false → age nx w sd (nx r) = age nx w sd r + 1 ∧ sd (nx r) = sd r := by
    intro r h1 h2
    rcases h.down h1 with ⟨-, h3⟩ | h3
    · exact ⟨h.age_next h3 fun h4 => by rw [h4, (h.start _).1] at h2; exact absurd h2 (by decide), h3⟩
    · rw [h3, (h.start _).1] at h2; exact absurd h2 (by decide)
  have cs : ∀ b : Bool, b = true ∨ b = false := by decide
  refine ⟨E, e0, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro r h1 h2
    refine h.age_inj (h.start _).2.1.symm ?_
    rw [h.age_start]
    rcases cs (u (nx r)) with h3 | h3
    · rwa [e1 h1 h3] at h2
    · rw [e2 h1 h3] at h2; have := hM r; omega
  · intro r h1; rw [e3 h1]; have := hM r; omega
  · intro r h1 h2
    rw [e1 h1 h2]
    have h4 := an h1
    have := hM (nx r)
    rcases cs (u (nx (nx r))) with h3 | h3
    · rw [e1 h2 h3]; omega
    · rw [e2 h2 h3]; omega
  · intro r h1 h2; rw [e2 h1 h2, e3 h2, an h1]
  · intro r h1
    rw [e3 h1]
    have := hM r
    rcases h.down h1 with ⟨h2, -⟩ | h2
    · rw [e3 h2, (ad h1 h2).1]; omega
    · rw [h2, e0]; omega
  · intro r s h1 h2 h3
    refine h.age_inj h2 ?_
    have a1 := hM r
    have a2 := hM s
    rcases cs (u r) with hr | hr
    · have hs := h1 ▸ hr
      rcases cs (u (nx r)) with h4 | h4 <;> rcases cs (u (nx s)) with h5 | h5
      · rwa [e1 hr h4, e1 hs h5] at h3
      · rw [e1 hr h4, e2 hs h5] at h3; omega
      · rw [e2 hr h4, e1 hs h5] at h3; omega
      · rw [e2 hr h4, e2 hs h5] at h3; omega
    · rw [e3 hr, e3 (h1 ▸ hr)] at h3; omega
  · intro r s hr hs h2 h3
    have a1 := hM r
    have a2 := hM s
    have a3 := hM (nx s)
    have a4 := an hs
    rcases cs (u (nx s)) with h5 | h5
    · rcases cs (u (nx r)) with h4 | h4
      · rw [e1 hr h4, e1 hs h5] at h3
        by_cases h6 : age nx w sd r = age nx w sd s + 1
        · exact .inl (h.age_inj ((h.up hs).1.trans h2.symm) (by omega))
        · right
          rcases cs (u (nx (nx s))) with h7 | h7
          · rw [e1 h5 h7, e1 hr h4]; omega
          · have := (last h5 h7 ((h.up hs).1.trans h2.symm)).1 hr
            omega
      · rcases cs (u (nx (nx s))) with h7 | h7
        · right; rw [e1 h5 h7, e2 hr h4]; omega
        · left
          have b1 := (last h5 h7 ((h.up hs).1.trans h2.symm)).1 hr
          have b2 := (last hr h4 (h2.trans (h.up hs).1.symm)).1 h5
          exact h.age_inj ((h.up hs).1.trans h2.symm) (by omega)
    · exfalso
      have b1 := (last hs h5 h2.symm).1 hr
      rw [e2 hs h5] at h3
      rcases cs (u (nx r)) with h4 | h4
      · rw [e1 hr h4] at h3; omega
      · have b2 := (last hr h4 h2).1 hs
        rw [e2 hr h4] at h3; omega
  · intro r s hr hs h2 h3
    have a1 := hM r
    have a2 := hM s
    rw [e3 hr, e3 hs] at h3
    rcases h.down hr with ⟨h4, -⟩ | h4
    · obtain ⟨h5, h6⟩ := ad hr h4
      by_cases h7 : age nx w sd s = age nx w sd r + 1
      · exact .inl (h.age_inj (h2.symm.trans h6.symm) (by omega))
      · right; rw [e3 hs, e3 h4]; omega
    · exfalso
      obtain ⟨p, p1, p2, -, p4⟩ := h.before _ s rfl (age nx w sd r) (by omega)
      obtain rfl := h.age_inj (p1.trans h2.symm) p2
      have h8 := (p4 (by omega)).1
      rw [h4, (h.start _).2.1, ← h2] at h8
      exact absurd h8 ((by decide : ∀ i : Fin 3, i + 1 ≠ i) _)
  · intro r s hr h4 hs h2
    have b1 := (last hr h4 h2).2 hs
    have a2 := hM s
    by_cases h7 : age nx w sd s = age nx w sd r + 1
    · exact .inl (h.age_inj (h2.symm.trans (h.up hr).1.symm) (by rw [an hr]; omega))
    · right; rw [e3 hs, e2 hr h4]; omega

end ThreeArcs

end QOU.MathlibExt.PL
