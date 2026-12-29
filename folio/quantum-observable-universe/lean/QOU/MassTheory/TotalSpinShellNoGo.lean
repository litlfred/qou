import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.List.Basic
import Mathlib.Data.Int.Order.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# An energy that sees only the shell and the total spin cannot give the magic ladder

A level of the three-dimensional oscillator with spin one half is `(N, l, d)`, with `d = 2j` and
`d + 1` states.  `group k` is the set of levels filled between the magic numbers `k` and `k + 1`
of `2, 8, 20, 28, 50, 82, 126` in the Mayer–Jensen filling (`group_states`).

`MagicGaps e m` says that the seven gaps at the magic numbers are at least `m`, and that every
other gap below 126 is smaller than `m`.

* `no_total_spin_ladder`: no energy `w N + f d` has this property, for any shell energy `w` and
  any function `f` of the total spin.  Reason: the gaps at 28 and 50 put holes of size `m` above
  and below `j = 7/2`.  Shell 5 contains the same two holes, and only one foreign level,
  `(6, 6, 13/2)`, is available to bridge them (`pseudospin_partner`).
* `orbital_term_must_rise`: with an added orbital term `a l`, the property forces `a 3 < a 5`.
* `spacing_must_grow`: for an energy `w N + g l d`, with any `g`, the property forces
  `w 4 - w 3 < w 6 - w 5`.  In particular (`no_equal_spacing_ladder`) equally spaced shells
  are impossible, whatever the spin-orbit and orbit-orbit terms are.
* `nilsson_window`: for `w N - C (2 l·s) - D l(l+1)` with any `w`, it forces `0 < C`, `C < 4 D`
  and `5 D < 4 C`.  So neither the twist on `J` (`D = C`) nor the double braiding of `L` with `S`
  (`D = 0`) works at any strength (`no_double_braiding_ladder`, `framing_window`).
* `magicGaps_example`, `magicGaps_two_one`: the property is satisfiable.

The energies lie in any linearly ordered commutative group (an ordered commutative ring where
strengths multiply).  The magic numbers are the property
being tested; no measured value enters.
-/

namespace QOU.MassTheory.TotalSpinShellNoGo

/-- A level `(N, l, 2j)`. -/
abbrev Level := ℕ × ℕ × ℕ

/-- The Mayer–Jensen filling: the levels between consecutive magic numbers, and the levels of
shells 6 and 7 next above 126. -/
def group : ℕ → List Level
  | 0 => [(0, 0, 1)]
  | 1 => [(1, 1, 1), (1, 1, 3)]
  | 2 => [(2, 0, 1), (2, 2, 3), (2, 2, 5)]
  | 3 => [(3, 3, 7)]
  | 4 => [(3, 1, 1), (3, 1, 3), (3, 3, 5), (4, 4, 9)]
  | 5 => [(4, 0, 1), (4, 2, 3), (4, 2, 5), (4, 4, 7), (5, 5, 11)]
  | 6 => [(5, 1, 1), (5, 1, 3), (5, 3, 5), (5, 3, 7), (5, 5, 9), (6, 6, 13)]
  | 7 => [(6, 0, 1), (6, 2, 3), (6, 2, 5), (6, 4, 7), (6, 4, 9), (6, 6, 11), (7, 7, 15)]
  | _ => []

/-- The number of states in the first `k` groups. -/
def states (k : ℕ) : ℕ :=
  ((List.range k).map fun i => ((group i).map fun u => u.2.2 + 1).sum).sum

theorem group_states :
    [states 1, states 2, states 3, states 4, states 5, states 6, states 7] =
      [2, 8, 20, 28, 50, 82, 126] := by
  decide

section Order

variable {G : Type*} [AddCommGroup G] [LinearOrder G]

/-- The gaps at the magic numbers are at least `m`; every other gap below 126 is less than `m`:
a level that is not the highest of its group has another level of the group above it by less
than `m`. -/
structure MagicGaps (e : Level → G) (m : G) : Prop where
  pos : 0 < m
  magic : ∀ k < 7, ∀ u ∈ group k, ∀ v ∈ group (k + 1), e u + m ≤ e v
  minor : ∀ k < 7, ∀ u ∈ group k,
    (∀ v ∈ group k, e v ≤ e u) ∨ ∃ v ∈ group k, e u < e v ∧ e v < e u + m

variable [IsOrderedAddMonoid G]

/-- **The pseudospin partners.**  In shell 5 the level `(l, j) = (5, 9/2)` cannot lie a full
magic gap below `(3, 7/2)`.  The gap at 28 puts a hole of size `m` above `(3, 7/2)` in shell 3,
hence in shell 5.  If there were a second hole below it, the one foreign level `(6, 6, 13/2)`
would have to bridge both. -/
theorem pseudospin_partner (w : ℕ → G) (g : ℕ → ℕ → G) (m : G)
    (h : MagicGaps (fun u => w u.1 + g u.2.1 u.2.2) m) : g 3 7 < g 5 9 + m := by
  obtain ⟨hm, hmag, hmin⟩ := h
  have a1 := hmag 3 (by decide) (3, 3, 7) (by decide) (3, 1, 1) (by decide)
  have a3 := hmag 3 (by decide) (3, 3, 7) (by decide) (3, 1, 3) (by decide)
  have a5 := hmag 3 (by decide) (3, 3, 7) (by decide) (3, 3, 5) (by decide)
  have h9 := hmin 6 (by decide) (5, 5, 9) (by decide)
  have h7 := hmin 6 (by decide) (5, 3, 7) (by decide)
  simp only [group, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq,
    exists_eq_or_imp, exists_eq_left, add_assoc, add_le_add_iff_left, add_lt_add_iff_left]
    at a1 a3 a5 h9 h7
  by_contra hb
  have b : g 5 9 + m ≤ g 3 7 := not_lt.1 hb
  have hp : ∀ x : G, x < x + m := fun x => lt_add_of_pos_right x hm
  have key : w 6 + g 6 13 < w 5 + g 3 7 := by
    rcases h9 with h | h | h | h | h | h | h
    · exact absurd (h.2.2.2.1) (not_le.2 ((hp _).trans_le b))
    · exact absurd h.2 (not_lt.2 (b.trans ((hp _).le.trans a1)))
    · exact absurd h.2 (not_lt.2 (b.trans ((hp _).le.trans a3)))
    · exact absurd h.2 (not_lt.2 (b.trans ((hp _).le.trans a5)))
    · exact absurd h.2 (not_lt.2 b)
    · exact absurd h.1 (lt_irrefl _)
    · exact h.2.trans_le (add_le_add le_rfl b)
  rcases h7 with h | h | h | h | h | h | h
  · exact absurd h.1 (not_le.2 ((hp _).trans_le a1))
  · exact absurd h.2 (not_lt.2 a1)
  · exact absurd h.2 (not_lt.2 a3)
  · exact absurd h.2 (not_lt.2 a5)
  · exact absurd h.1 (lt_irrefl _)
  · exact absurd h.1 (not_lt.2 ((hp _).le.trans b))
  · exact absurd h.1 (not_lt.2 key.le)

/-- **The orbital term must rise.**  For an energy `w N + f d + a l`, the magic ladder forces
`a 3 < a 5`: the orbital term has to push high `l` up against the total-spin term. -/
theorem orbital_term_must_rise (w f a : ℕ → G) (m : G)
    (h : MagicGaps (fun u => w u.1 + (f u.2.2 + a u.2.1)) m) : a 3 < a 5 := by
  have b := h.magic 4 (by decide) (4, 4, 9) (by decide) (4, 4, 7) (by decide)
  have p := pseudospin_partner w (fun l d => f d + a l) m h
  simp only [add_assoc, add_le_add_iff_left] at b p
  have b' : f 9 + m ≤ f 7 := by
    have : (f 9 + m) + a 4 ≤ f 7 + a 4 := by
      rw [add_assoc, add_comm m]; exact b
    exact le_of_add_le_add_right this
  have q : f 7 + a 3 < f 7 + a 5 := by
    calc f 7 + a 3 < f 9 + (a 5 + m) := p
      _ = (f 9 + m) + a 5 := by abel
      _ ≤ f 7 + a 5 := add_le_add_left b' _
  exact lt_of_add_lt_add_left q

/-- **No function of the shell and the total spin gives the magic ladder.** -/
theorem no_total_spin_ladder (w f : ℕ → G) (m : G) :
    ¬ MagicGaps (fun u => w u.1 + f u.2.2) m := by
  intro h
  refine lt_irrefl (0 : G) (orbital_term_must_rise w f (fun _ => 0) m ?_)
  simpa only [add_zero] using h

/-- **The shell spacing must grow.**  For any function `g` of `(l, j)`, the magic ladder forces
`w 4 - w 3 < w 6 - w 5`. -/
theorem spacing_must_grow (w : ℕ → G) (g : ℕ → ℕ → G) (m : G)
    (h : MagicGaps (fun u => w u.1 + g u.2.1 u.2.2) m) : w 4 - w 3 < w 6 - w 5 := by
  obtain ⟨hm, hmag, hmin⟩ := h
  -- some level `x` of shell 3 with `j ≤ 5/2` lies less than `m` below `(4, 4, 9/2)`, or above it
  have key : ∃ x : G, w 4 + g 4 9 < w 3 + x + m ∧ w 5 + x + m ≤ w 6 + g 4 9 := by
    have c1 := hmag 6 (by decide) (5, 1, 1) (by decide) (6, 4, 9) (by decide)
    have c3 := hmag 6 (by decide) (5, 1, 3) (by decide) (6, 4, 9) (by decide)
    have c5 := hmag 6 (by decide) (5, 3, 5) (by decide) (6, 4, 9) (by decide)
    simp only at c1 c3 c5
    by_contra hne
    push_neg at hne
    have n1 : w 3 + g 1 1 + m ≤ w 4 + g 4 9 :=
      not_lt.1 fun hh => absurd c1 (not_le.2 (hne _ hh))
    have n3 : w 3 + g 1 3 + m ≤ w 4 + g 4 9 :=
      not_lt.1 fun hh => absurd c3 (not_le.2 (hne _ hh))
    have n5 : w 3 + g 3 5 + m ≤ w 4 + g 4 9 :=
      not_lt.1 fun hh => absurd c5 (not_le.2 (hne _ hh))
    -- take the highest of the three; it is not the top of its group and nothing is close above
    have top : ∀ x, (x = g 1 1 ∨ x = g 1 3 ∨ x = g 3 5) → g 1 1 ≤ x → g 1 3 ≤ x → g 3 5 ≤ x →
        w 3 + x + m ≤ w 4 + g 4 9 →
        ((w 3 + g 1 1 ≤ w 3 + x ∧ w 3 + g 1 3 ≤ w 3 + x ∧ w 3 + g 3 5 ≤ w 3 + x ∧
            w 4 + g 4 9 ≤ w 3 + x) ∨
          (w 3 + x < w 3 + g 1 1 ∧ w 3 + g 1 1 < w 3 + x + m) ∨
          (w 3 + x < w 3 + g 1 3 ∧ w 3 + g 1 3 < w 3 + x + m) ∨
          (w 3 + x < w 3 + g 3 5 ∧ w 3 + g 3 5 < w 3 + x + m) ∨
          (w 3 + x < w 4 + g 4 9 ∧ w 4 + g 4 9 < w 3 + x + m)) → False := by
      intro x _ h1 h3 h5 hx hh
      rcases hh with h | h | h | h | h
      · exact absurd h.2.2.2 (not_le.2 ((lt_add_of_pos_right _ hm).trans_le hx))
      · exact absurd h.1 (not_lt.2 (add_le_add_right h1 _))
      · exact absurd h.1 (not_lt.2 (add_le_add_right h3 _))
      · exact absurd h.1 (not_lt.2 (add_le_add_right h5 _))
      · exact absurd h.2 (not_lt.2 hx)
    have m1 := hmin 4 (by decide) (3, 1, 1) (by decide)
    have m3 := hmin 4 (by decide) (3, 1, 3) (by decide)
    have m5 := hmin 4 (by decide) (3, 3, 5) (by decide)
    simp only [group, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq,
      exists_eq_or_imp, exists_eq_left] at m1 m3 m5
    rcases le_total (g 1 1) (g 1 3) with h13 | h13 <;>
      rcases le_total (g 1 3) (g 3 5) with h35 | h35 <;>
      rcases le_total (g 1 1) (g 3 5) with h15 | h15
    · exact top _ (by simp) h15 h35 le_rfl n5 m5
    · exact top _ (by simp) (h13.trans h35) h35 le_rfl n5 m5
    · exact top _ (by simp) h13 le_rfl h35 n3 m3
    · exact top _ (by simp) h13 le_rfl h35 n3 m3
    · exact top _ (by simp) h15 h35 le_rfl n5 m5
    · exact top _ (by simp) le_rfl h13 h15 n1 m1
    · exact top _ (by simp) le_rfl h13 (h35.trans h13) n1 m1
    · exact top _ (by simp) le_rfl h13 h15 n1 m1
  obtain ⟨x, h1, h2⟩ := key
  have h3 := add_lt_add_of_lt_of_le h1 h2
  have e1 : w 4 + g 4 9 + (w 5 + x + m) = (w 4 - w 3) + (w 3 + w 5 + g 4 9 + x + m) := by abel
  have e2 : w 3 + x + m + (w 6 + g 4 9) = (w 6 - w 5) + (w 3 + w 5 + g 4 9 + x + m) := by abel
  rw [e1, e2] at h3
  exact lt_of_add_lt_add_right h3

/-- **Equally spaced shells are impossible**, for every function of `(l, j)`. -/
theorem no_equal_spacing_ladder (a ω : G) (g : ℕ → ℕ → G) (m : G) :
    ¬ MagicGaps (fun u => (a + u.1 • ω) + g u.2.1 u.2.2) m := by
  intro h
  have := spacing_must_grow (fun N => a + N • ω) g m h
  beta_reduce at this
  have e : (a + 4 • ω) - (a + 3 • ω) = (a + 6 • ω) - (a + 5 • ω) := by abel
  exact absurd this (by rw [e]; exact lt_irrefl _)

end Order

section TwoRibbons

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- `2 (l·s)`: it is `l` for `j = l + 1/2` and `-(l + 1)` for `j = l - 1/2`. -/
def twoLS (l d : ℕ) : ℤ := if d = 2 * l + 1 then (l : ℤ) else -((l : ℤ) + 1)

/-- Shell energy `w`, spin-orbit strength `C` and orbit-orbit strength `D`. -/
def nilsson (w : ℕ → R) (C D : R) (u : Level) : R :=
  w u.1 - C * (twoLS u.2.1 u.2.2 : R) - D * ((u.2.1 : R) * ((u.2.1 : R) + 1))

/-- **The window for any shell energy.**  Whatever the shell energies `w` are, the magic ladder
forces `0 < C`, `C < 4 D` and `5 D < 4 C`. -/
theorem nilsson_window (w : ℕ → R) (C D m : R) (h : MagicGaps (nilsson w C D) m) :
    0 < C ∧ C < 4 * D ∧ 5 * D < 4 * C := by
  obtain ⟨hm, hmag, hmin⟩ := h
  have a1 := hmag 3 (by decide) (3, 3, 7) (by decide) (3, 1, 1) (by decide)
  have a3 := hmag 3 (by decide) (3, 3, 7) (by decide) (3, 1, 3) (by decide)
  have a5 := hmag 3 (by decide) (3, 3, 7) (by decide) (3, 3, 5) (by decide)
  have c1 := hmag 6 (by decide) (5, 1, 1) (by decide) (6, 4, 9) (by decide)
  have c2 := hmag 6 (by decide) (5, 1, 1) (by decide) (6, 6, 11) (by decide)
  have h7 := hmin 6 (by decide) (5, 3, 7) (by decide)
  simp only [group, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq,
    exists_eq_or_imp, exists_eq_left] at h7
  norm_num [nilsson, twoLS] at a1 a3 a5 c1 c2 h7
  have hC : 0 < C := by linarith
  rcases h7 with h | h | h | h | h | h
  · exact absurd h.1 (by linarith)
  · exact absurd h.2 (by linarith)
  · exact absurd h.2 (by linarith)
  · exact absurd h.2 (by linarith)
  · exact ⟨hC, by linarith [h.1, h.2], by linarith [h.1, h.2]⟩
  · exact ⟨hC, by linarith [h.1, h.2], by linarith [h.1, h.2]⟩

/-- The double braiding of the orbital and spin strands alone (`D = 0`) never gives the ladder. -/
theorem no_double_braiding_ladder (w : ℕ → R) (C m : R) : ¬ MagicGaps (nilsson w C 0) m := by
  intro h
  have := nilsson_window w C 0 m h
  linarith [this.1, this.2.1]

/-- **Two ribbons.**  A twist with integer framing `a` on `J` and `-b` on `L`, in a common unit
`t > 0`, has `C = a t` and `D = (a - b) t`.  The ladder forces `4 b < 3 a` and `a < 5 b`. -/
theorem framing_window (w : ℕ → R) (a b : ℤ) (t m : R) (ht : 0 < t)
    (h : MagicGaps (nilsson w (a * t) ((a - b) * t)) m) : 4 * b < 3 * a ∧ a < 5 * b := by
  obtain ⟨-, h1, h2⟩ := nilsson_window w _ _ m h
  have h1' : (4 * b : R) * t < (3 * a) * t := by linarith
  have h2' : (a : R) * t < (5 * b) * t := by linarith
  exact ⟨by exact_mod_cast lt_of_mul_lt_mul_right h1' ht.le,
    by exact_mod_cast lt_of_mul_lt_mul_right h2' ht.le⟩

end TwoRibbons

/-- An integer point of the family: `C = 140`, `D = 44`, and shell energies
`2000 N + 22 N (N + 3)` (constant spacing with the shell average of `l(l+1)` subtracted). -/
def samplePoint : Level → ℤ :=
  nilsson (fun N => 2000 * (N : ℤ) + 22 * (N * (N + 3))) 140 44

/-- The property is satisfiable, inside the window. -/
theorem magicGaps_example : MagicGaps samplePoint 676 :=
  ⟨by decide, by decide, by decide⟩

/-- The two-ribbon ratio `a = 2`, `b = 1`, the smallest one the window allows, is attained. -/
theorem magicGaps_two_one : MagicGaps (nilsson (fun N => ([0, 29, 74, 131, 176, 256, 337, 421].getD N 0 : ℤ)) 4 2) 21 :=
  ⟨by decide, by decide, by decide⟩

end QOU.MassTheory.TotalSpinShellNoGo
