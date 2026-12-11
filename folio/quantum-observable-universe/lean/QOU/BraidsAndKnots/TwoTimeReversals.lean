import HeckeTemperleyLieb.MarkovTraceSymmetries
import Mathlib.GroupTheory.FreeGroup.Basic

set_option autoImplicit false

/-!
# `QOU.BraidsAndKnots.TwoTimeReversals` — crossing reversal, word reversal and braid inversion

Two maps on signed braid words have each been called time reversal in the corpus:

* **crossing reversal** (`mirror`): `σᵢ^ε ↦ σᵢ^{-ε}`, letters kept in order
  (`conj:p-from-braid-mirror`, Lean `QOU.StandardModel.Particles.crossingReversal`). Under the
  owner rulings of 2026-12-07 this is **parity `P`**;
* **word reversal** (`wordReversal`, i.e. `List.reverse`): the letters in the opposite order,
  signs kept (`prop:t-from-trace-cyclicity`). Under the owner rulings of 2026-12-07 this is
  **time reversal `T`**.

This file settles how they relate. Neither is the other and neither is the identity. They are
commuting involutions, and their composite is the third involution of a Klein four-group,
**braid inversion** `β ↦ β⁻¹` (`braidInversion`, which is `cpt` in `MarkovTraceSymmetries`).
Inversion is the reversal of the path in configuration space, i.e. the strand world-lines read
backwards. Under the 2026-12-07 rulings braid inversion is **`PT`**. The charge conjugation `C`
acts on strand weights, not on letters, so on words `C·P·T` and `P·T` coincide.

On observables the two halves are not symmetric:

* word reversal is invisible to every Markov trace (`markov_reverse`, any strand count);
* hence **on every Markov trace, crossing reversal and braid inversion agree**
  (`markov_cpt_eq_mirror`);
* on a palindromic word, such as the electron `σ₀σ₁σ₀`, crossing reversal *is* braid inversion
  as words (`cpt_eq_mirror_of_palindrome`, `electron_cpt`).

Literature. The closure of the reversed word is the orientation-reversed link, the closure of the
crossing-reversed word is the mirror image, and inversion gives the reversed mirror image
\[kassel2008, §2.2; lickorish1997, Ch. 1\]. The Jones polynomial is unchanged by reversing all
components and goes to `t ↦ t⁻¹` under the mirror \[jones1985\]; the trace statements
below are the Hecke-level form of those two facts.

No measured value enters this file. Sorry-free.

-- Ref: [kassel2008] Kassel & Turaev, Braid Groups, GTM 247, §2.2.
-- Ref: [lickorish1997] Lickorish, An Introduction to Knot Theory, GTM 175, Ch. 1 and 3.
-- Ref: [jones1985] Jones, A polynomial invariant for knots via von Neumann algebras,
--      Bull. AMS 12 (1985).
-/

namespace QOU.BraidsAndKnots.TwoTimeReversals

open QOU.IwahoriHecke.MarkovTraceSymmetries QOU.IwahoriHecke.JonesNormalForm

variable {N : ℕ}

/-! ## The Klein four-group on signed words -/

theorem mirror_mirror (w : List (Fin N × Bool)) : mirror (mirror w) = w := by
  simp [mirror, List.map_map, Function.comp_def]

/-- Crossing reversal and word reversal commute. -/
theorem mirror_reverse (w : List (Fin N × Bool)) : mirror w.reverse = (mirror w).reverse := by
  simp [mirror, List.map_reverse]

/-- Braid inversion is crossing reversal after word reversal, and also before it. -/
theorem cpt_eq_reverse_mirror (w : List (Fin N × Bool)) : cpt w = (mirror w).reverse :=
  mirror_reverse w

theorem cpt_cpt (w : List (Fin N × Bool)) : cpt (cpt w) = w := by
  simp [cpt, mirror_reverse, mirror_mirror]

/-- Word reversal is crossing reversal composed with inversion. -/
theorem reverse_eq_cpt_mirror (w : List (Fin N × Bool)) : w.reverse = cpt (mirror w) := by
  rw [cpt, mirror_reverse, mirror_mirror]

/-- Crossing reversal is word reversal composed with inversion. -/
theorem mirror_eq_cpt_reverse (w : List (Fin N × Bool)) : mirror w = cpt w.reverse := by
  simp [cpt]

/-- The witness word `σ₀σ₁` in `B₃`. -/
def w01 : List (Fin 2 × Bool) := [(0, true), (1, true)]

/-- The three involutions are pairwise different and none is the identity: they are four
different maps, witnessed by `σ₀σ₁`. -/
theorem four_distinct :
    mirror w01 ≠ w01 ∧ w01.reverse ≠ w01 ∧ cpt w01 ≠ w01 ∧
      mirror w01 ≠ w01.reverse ∧ mirror w01 ≠ cpt w01 ∧ w01.reverse ≠ cpt w01 := by
  decide

/-- **Braid inversion `PT`**: crossing reversal (parity `P`) composed with word reversal (time
reversal `T`), the world-lines read backwards (owner rulings 2026-12-07). It is `cpt` of
`MarkovTraceSymmetries`; `C` does not act on letters. -/
def braidInversion (w : List (Fin N × Bool)) : List (Fin N × Bool) := cpt w

theorem braidInversion_eq_mirror_reverse (w : List (Fin N × Bool)) :
    braidInversion w = mirror w.reverse := rfl

/-- **Time reversal `T`** is word reversal: the letters in the opposite order, signs kept (owner
rulings 2026-12-07). Word reversal is invisible to every Markov trace (`markov_reverse`). -/
def wordReversal (w : List (Fin N × Bool)) : List (Fin N × Bool) := w.reverse

theorem wordReversal_wordReversal (w : List (Fin N × Bool)) :
    wordReversal (wordReversal w) = w := List.reverse_reverse w

/-- `PT = P ∘ T`: braid inversion is crossing reversal after word reversal. -/
theorem braidInversion_eq_mirror_wordReversal (w : List (Fin N × Bool)) :
    braidInversion w = mirror (wordReversal w) := rfl

/-- Braid inversion, under the name used before the 2026-12-07 rulings. Owner card 2026-12-05,
option A, read braid inversion as time reversal; the 2026-12-07 rulings make word reversal
(`wordReversal`) time reversal `T` and braid inversion `PT`. Kept, with its value, so that
existing references survive; use `braidInversion`. -/
@[deprecated braidInversion (since := "2026-12-07")]
def timeReversal (w : List (Fin N × Bool)) : List (Fin N × Bool) := cpt w

set_option linter.deprecated false in
@[deprecated braidInversion_eq_mirror_reverse (since := "2026-12-07")]
theorem timeReversal_eq_mirror_reverse (w : List (Fin N × Bool)) :
    timeReversal w = mirror w.reverse := rfl

/-! ## Inversion is the group inverse -/

/-- The image of a signed word in the free group on the generators. The braid group is a
quotient of it, so an identity here holds in `Bₙ` too. -/
def toFree (w : List (Fin N × Bool)) : FreeGroup (Fin N) :=
  (w.map fun p => if p.2 then FreeGroup.of p.1 else (FreeGroup.of p.1)⁻¹).prod

theorem toFree_cons (p : Fin N × Bool) (w : List (Fin N × Bool)) :
    toFree (p :: w) =
      (if p.2 then FreeGroup.of p.1 else (FreeGroup.of p.1)⁻¹) * toFree w := by
  simp [toFree]

theorem toFree_append (u v : List (Fin N × Bool)) : toFree (u ++ v) = toFree u * toFree v := by
  simp [toFree]

/-- **Braid inversion is the group inverse.** `cpt w` represents `(w)⁻¹`. -/
theorem toFree_cpt (w : List (Fin N × Bool)) : toFree (cpt w) = (toFree w)⁻¹ := by
  induction w with
  | nil => simp [cpt, mirror, toFree]
  | cons p w ih =>
    have h : cpt (p :: w) = cpt w ++ [(p.1, !p.2)] := by
      simp [cpt, mirror]
    rw [h, toFree_append, ih]
    conv_rhs => rw [toFree_cons, mul_inv_rev]
    congr 1
    obtain ⟨i, e⟩ := p
    cases e <;> simp [toFree]

/-! ## On Markov traces word reversal is invisible, so crossing reversal = inversion -/

section Trace

variable {R : Type*} [CommRing R] {a b : R} {A : Type*} [Ring A] [Algebra R A] {s : ℕ → A}

/-- **On every Markov trace, crossing reversal and braid inversion agree**, for every strand
count, ring, Hecke quadratic and letter convention. -/
theorem markov_cpt_eq_mirror (hs : HeckeFamily N a b s) (z : R) (t : A →ₗ[R] R)
    (ht1 : t 1 = 1) (hcyc : ∀ x y : A, t (x * y) = t (y * x))
    (hmark : ∀ k, k < N → ∀ x ∈ Algebra.adjoin R (s '' Set.Iio k), t (x * s k) = z * t x)
    (α β : Bool → R) (w : List (Fin N × Bool)) :
    t (evalWord α β s (cpt w)) = t (evalWord α β s (mirror w)) := by
  rw [cpt_eq_reverse_mirror]
  exact markov_reverse hs z t ht1 hcyc hmark α β (mirror w)

end Trace

/-! ## Palindromes: the electron -/

/-- On a palindromic word, crossing reversal is braid inversion, as words. -/
theorem cpt_eq_mirror_of_palindrome {w : List (Fin N × Bool)} (hw : w.reverse = w) :
    cpt w = mirror w := by
  simp [cpt, hw]

/-- The electron word `σ₀σ₁σ₀ ∈ B₃`. -/
def electron : List (Fin 2 × Bool) := [(0, true), (1, true), (0, true)]

theorem electron_palindrome : electron.reverse = electron := by decide

/-- The electron's mirror `σ₀⁻¹σ₁⁻¹σ₀⁻¹`, the positron's word (`P` image), is both the crossing
reversal and the inverse (`PT` image) of the electron. -/
theorem electron_cpt : cpt electron = mirror electron :=
  cpt_eq_mirror_of_palindrome electron_palindrome

theorem electron_mirror_inverse : toFree (mirror electron) = (toFree electron)⁻¹ := by
  rw [← electron_cpt, toFree_cpt]

/-- Word reversal fixes the electron, so it cannot tell the electron from itself. -/
theorem electron_reverse_fixed : electron.reverse = electron := electron_palindrome

/-- Time reversal `T` (word reversal) fixes the electron word. -/
theorem electron_wordReversal : wordReversal electron = electron := electron_palindrome

end QOU.BraidsAndKnots.TwoTimeReversals
