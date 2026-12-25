import QOU.MassTheory.OneDeformationShellLadder
import QOU.Core.SchurWeylCasimirContent
import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# Which premises the magic ladder needs beyond symmetry and the ribbon twists

The level energy is `ω N + t (N (N + 1) - l (l + 1)) - C (2 l·s)`.  This file separates what
symmetry and the ribbon structure supply from what they leave free.

**The form.**
* `quadLevel_injective`: the energies of degree at most two in the rotation-invariant quantities
  form a four-parameter family, and the levels determine all four parameters.
* `stretched_linear_iff`: the shell term and the orbital term share one coefficient exactly when
  the orbital energy of the stretched levels `l = N` is linear in `N`.
* `casimir_quotient`: that shared term is the Casimir exponent of `gl_3` on `N` quanta minus the
  Casimir `l (l + 1)` of the rotations, up to one unit per quantum.

**The strength of the spin-orbit term.**
* `monodromy_natural`: the double braiding with the orbital strand is natural, so a nucleon made of
  several strands winds once, as a single strand does.
* `single_winding_no_ladder`: one winding fails for every shell energy.
* `partner_iff`: `C = k t` with `k = n` exactly when the levels `(l, l + 1/2)` and
  `(l + n, l + n - 1/2)` have equal orbital energy.  Exact pseudospin (`n = 2`) gives `k = 2`,
  and `k = 3` needs partners three apart.

**The size of the shell spacing.**
* `ladder_window`: for every real strength `C` the ladder forces `28 t < ω` and
  `8 C + 12 t < ω < 8 C + 20 t`.
* `framing_per_quantum`: if the shell spacing is itself made of whole twists, each quantum carries
  more than 27 of them.
* `strength_not_determined`, `spacing_not_determined`: energies of this one form exist with the
  ladder and without it, so the form implies neither `k` nor `ω / t`.

No measured value enters.
-/

namespace QOU.MassTheory.ShellLadderPremises

open QOU.MassTheory.TotalSpinShellNoGo QOU.MassTheory.OneDeformationShellLadder

section Form

variable {R : Type*} [CommRing R]

/-- The general energy of degree at most two in the rotation-invariant quantities:
`a N + b N (N + 1) - c l (l + 1) - d (2 l·s)`. -/
def quadLevel (a b c d : R) : Level → R := nilsson (fun N => a * N + b * (N * (N + 1))) d c

/-- **Four free parameters.**  The levels of shells 0, 1 and 2 determine all of them. -/
theorem quadLevel_injective [NoZeroDivisors R] [CharZero R] {a b c d a' b' c' d' : R}
    (h : ∀ u ∈ group 1 ++ group 2, quadLevel a b c d u = quadLevel a' b' c' d' u) :
    a = a' ∧ b = b' ∧ c = c' ∧ d = d' := by
  have h1 := h (1, 1, 1) (by decide)
  have h2 := h (1, 1, 3) (by decide)
  have h3 := h (2, 0, 1) (by decide)
  have h4 := h (2, 2, 5) (by decide)
  norm_num [quadLevel, nilsson, twoLS] at h1 h2 h3 h4
  have three : (3 : R) ≠ 0 := by exact_mod_cast (by decide : (3 : ℕ) ≠ 0)
  have six : (6 : R) ≠ 0 := by exact_mod_cast (by decide : (6 : ℕ) ≠ 0)
  have two : (2 : R) ≠ 0 := by exact_mod_cast (by decide : (2 : ℕ) ≠ 0)
  have hd : d = d' := mul_left_cancel₀ three (by linear_combination h1 - h2)
  subst hd
  have hc : c = c' := mul_left_cancel₀ six (by linear_combination h3 - h4)
  subst hc
  have hb : b = b' := mul_left_cancel₀ two (by linear_combination h3 - 2 * h2)
  subst hb
  exact ⟨by linear_combination h2, rfl, rfl, rfl⟩

/-- **One shared coefficient.**  The spinless energy of the stretched levels `l = N` is linear in
`N` exactly when the shell term and the orbital term have the same coefficient. -/
theorem stretched_linear_iff [NoZeroDivisors R] [CharZero R] (a b c : R) :
    (∀ N : ℕ, a * N + b * (N * (N + 1)) - c * (N * (N + 1)) = a * N) ↔ b = c := by
  constructor
  · intro h
    have two : (2 : R) ≠ 0 := by exact_mod_cast (by decide : (2 : ℕ) ≠ 0)
    refine mul_left_cancel₀ two ?_
    have := h 1
    push_cast at this
    linear_combination this
  · rintro rfl N
    ring

/-- **The shared term is a quotient of ribbon twists.**  The `gl_3` Casimir of `N` quanta (one row
of length `N`) minus the rotation Casimir `l (l + 1)`. -/
theorem casimir_quotient (N l : ℕ) :
    QOU.Core.SchurWeylCasimirContent.casGl 3 (fun _ => N) 1 - (l : ℤ) * (l + 1) =
      ((N : ℤ) * (N + 1) - l * (l + 1)) + N := by
  simp [QOU.Core.SchurWeylCasimirContent.casGl]; ring

end Form

section Winding

open CategoryTheory MonoidalCategory

/-- **A composite winds once.**  If `f : X ⟶ S` is the projection of a composite of strands to its
spin, the double braiding of `X` with the orbital object `L` becomes that of `S` with `L`. -/
theorem monodromy_natural {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]
    {X S : C} (f : X ⟶ S) (L : C) :
    ((β_ X L).hom ≫ (β_ L X).hom) ≫ (f ▷ L) = (f ▷ L) ≫ (β_ S L).hom ≫ (β_ L S).hom := by
  rw [Category.assoc, ← BraidedCategory.braiding_naturality_right, ← Category.assoc,
    ← BraidedCategory.braiding_naturality_left, Category.assoc]

variable {R : Type*} [CommRing R]

/-- `- (l (l + 1) + k (2 l·s))`, the part of the energy that depends on `l` and `j`. -/
def orbital (k : R) (l d : ℕ) : R := -((l : R) * (l + 1) + k * (twoLS l d : R))

theorem orbital_sub (k : R) (l n : ℕ) (hn : 0 < n) :
    orbital k l (2 * l + 1) - orbital k (l + n) (2 * (l + n) - 1) =
      ((n : R) - k) * (2 * l + n + 1) := by
  have h : ¬ 2 * (l + n) - 1 = 2 * (l + n) + 1 := by omega
  simp only [orbital, twoLS, if_true, h, if_false]
  push_cast; ring

/-- **The winding is the distance between degenerate partners.**  The levels `(l, l + 1/2)` and
`(l + n, l + n - 1/2)` have equal orbital energy exactly when `k = n`. -/
theorem partner_iff [NoZeroDivisors R] [CharZero R] (k : R) (l n : ℕ) (hn : 0 < n) :
    orbital k l (2 * l + 1) = orbital k (l + n) (2 * (l + n) - 1) ↔ k = n := by
  rw [← sub_eq_zero, orbital_sub k l n hn, mul_eq_zero, sub_eq_zero]
  have : (2 * (l : R) + n + 1) ≠ 0 := by exact_mod_cast (by omega : 2 * l + n + 1 ≠ 0)
  simp only [this, or_false, eq_comm]

end Winding

section Ladder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **One winding fails**, whatever the shell energy.  This is the twist on the total spin. -/
theorem single_winding_no_ladder (w : ℕ → R) (t m : R) : ¬ MagicGaps (nilsson w t t) m := by
  intro h
  obtain ⟨h0, -, h2⟩ := nilsson_window w t t m h
  linarith

/-- **The window for any strength.**  In `ω N + t (N (N + 1) - l (l + 1)) - C (2 l·s)` the ladder
forces `28 t < ω` and `8 C + 12 t < ω < 8 C + 20 t`. -/
theorem ladder_window (ω t C m : R) (h : MagicGaps (quadLevel ω t t C) m) :
    28 * t < ω ∧ 8 * C + 12 * t < ω ∧ ω < 8 * C + 20 * t := by
  obtain ⟨hm, hmag, hmin⟩ := h
  have a1 := hmag 6 (by decide) (5, 1, 1) (by decide) (6, 6, 11) (by decide)
  have a2 := hmag 6 (by decide) (5, 1, 1) (by decide) (7, 7, 15) (by decide)
  have a3 := hmag 6 (by decide) (5, 1, 1) (by decide) (6, 4, 9) (by decide)
  have a4 := hmag 6 (by decide) (5, 1, 3) (by decide) (6, 6, 11) (by decide)
  have a5 := hmag 3 (by decide) (3, 3, 7) (by decide) (3, 1, 3) (by decide)
  have a6 := hmag 6 (by decide) (6, 6, 13) (by decide) (6, 6, 11) (by decide)
  have b1 := hmin 2 (by decide) (2, 2, 5) (by decide)
  have b2 := hmin 6 (by decide) (5, 5, 9) (by decide)
  have b3 := hmin 6 (by decide) (6, 6, 13) (by decide)
  have b4 := hmin 4 (by decide) (3, 1, 1) (by decide)
  have b5 := hmin 6 (by decide) (5, 3, 7) (by decide)
  simp only [group, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq,
    exists_eq_or_imp, exists_eq_left] at b1 b2 b3 b4 b5
  norm_num [quadLevel, nilsson, twoLS] at a1 a2 a3 a4 a5 a6 b1 b2 b3 b4 b5
  refine ⟨?_, ?_, ?_⟩
  · clear a3 a4 a5 a6 b3 b4 b5
    casesm* _ ∨ _, _ ∧ _ <;> linarith
  · clear a1 a2 a5 a6 b2 b4 b5
    casesm* _ ∨ _, _ ∧ _ <;> linarith
  · clear a1 a2 a3 a4 b1 b2 b3
    casesm* _ ∨ _, _ ∧ _ <;> linarith

/-- **Whole twists are too strong for a unit shell spacing.**  If the orbital term is `a ≥ 1` whole
units `T > 0` and `ω ≤ 28 T`, there is no ladder at any spin-orbit strength. -/
theorem whole_twists_no_ladder (ω T C m : R) (a : ℕ) (ha : 1 ≤ a) (hT : 0 < T)
    (hω : ω ≤ 28 * T) : ¬ MagicGaps (quadLevel ω (a * T) (a * T) C) m := by
  intro h
  have h1 := (ladder_window ω (a * T) C m h).1
  have ha' : (1 : R) ≤ a := by exact_mod_cast ha
  have := le_mul_of_one_le_left hT.le ha'
  linarith

/-- **The framing a purely ribbon shell spacing would need.**  Take every term in one unit `T > 0`:
the `gl_3` twist of `N` quanta, the inverse rotation twist, and `f` framing twists per quantum.
Then the ladder forces `27 < f`. -/
theorem framing_per_quantum (T C m : R) (f : ℤ) (hT : 0 < T) (e : Level → R)
    (he : ∀ u, e u = T * ((QOU.Core.SchurWeylCasimirContent.casGl 3 (fun _ => u.1) 1 -
      (u.2.1 : ℤ) * (u.2.1 + 1) + f * u.1 : ℤ) : R) - C * (twoLS u.2.1 u.2.2 : R))
    (h : MagicGaps e m) : 27 < f := by
  have key : e = quadLevel ((f + 1) * T) T T C := by
    funext u
    rw [he, casimir_quotient]
    simp only [quadLevel, nilsson]
    push_cast; ring
  rw [key] at h
  have h1 := (ladder_window _ _ _ _ h).1
  have h2 : ((28 : ℤ) : R) * T < ((f + 1 : ℤ) : R) * T := by push_cast; exact h1
  have h3 : (28 : ℤ) < f + 1 := by exact_mod_cast lt_of_mul_lt_mul_right h2 hT.le
  omega

/-- **The form does not fix the winding.**  At the one spacing `ω = 40 t`, `t > 0`, three windings
give the ladder and every other integer number of windings fails. -/
theorem strength_not_determined (t : R) (ht : 0 < t) (k : ℤ) :
    (∃ m, MagicGaps (oneDeformation (40 * t) t k) m) ↔ k = 3 := by
  rw [magicGaps_iff _ _ ht]
  constructor
  · rintro (⟨-, -, h⟩ | ⟨h, -⟩)
    · linarith
    · exact h
  · rintro rfl
    exact Or.inr ⟨rfl, by linarith, by linarith⟩

/-- **The form does not fix the spacing.**  With three windings the ladder holds on an interval of
`ω / t` and fails outside it. -/
theorem spacing_not_determined (ω t : R) (ht : 0 < t) :
    (∃ m, MagicGaps (oneDeformation ω t 3) m) ↔ 36 * t < ω ∧ ω < 44 * t := by
  rw [magicGaps_iff _ _ ht]
  constructor
  · rintro (⟨h, -⟩ | ⟨-, h⟩)
    · exact absurd h (by decide)
    · exact h
  · exact fun h => Or.inr ⟨rfl, h⟩

end Ladder

end QOU.MassTheory.ShellLadderPremises
