import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The EM exponent depends on the braidings' abelian scalars

A braiding on an `n`-dimensional factor that differs from the Hecke one by an overall scalar has a Cartan
form of the shape `B(x, y) = c ∑ xᵢ yᵢ + e (∑ xᵢ)(∑ yᵢ)`. Here `c` is the Hecke (gl) part, and `e` is
the abelian part coming from the scalar: `e = 0` is the gl normalisation, and `n e = −c` is the sl one.

* `form_const_left`: the identity direction `1 = (1, …, 1)` is an eigenvector, so `B(1, y) = (c + n e) ∑ y`.
* `form_const_const`: `B(1, 1) = n (c + n e)`.
* `sl_kills_identity`: at the sl shift, `B(1, y) = 0` for every `y`, so the form is degenerate.

On the quark strand `W ⊠ V`, the colour part of the electric charge is a multiple of `1` on `W`. So in the
sl normalisation it is in the kernel of the colour form, and the EM exponent `a` cannot be read off. The
value `a = 3/4` (`EmExponentFromBraidParameters`, `e = 0` on both factors) is the gl reading. Which
normalisation is right is the open N30 baryon versus meson split.

-- Ref: [leitner2026] docs/audits/2026-12-19-em-exponent-from-braid-parameters.md
-/

namespace QOU.StandardModel.EmExponentAbelianShift

open Finset

variable {R : Type*} [CommRing R] {n : ℕ}

/-- Cartan form with Hecke part `c` and abelian part `e`. -/
def form (c e : R) (x y : Fin n → R) : R :=
  c * ∑ i, x i * y i + e * ((∑ i, x i) * (∑ i, y i))

theorem form_const_left (c e : R) (y : Fin n → R) :
    form c e (fun _ => (1 : R)) y = (c + (n : R) * e) * ∑ i, y i := by
  simp [form, Finset.sum_const, Finset.card_univ, Fintype.card_fin]
  ring

theorem form_const_const (c e : R) :
    form c e (fun _ : Fin n => (1 : R)) (fun _ => 1) = (n : R) * (c + (n : R) * e) := by
  rw [form_const_left]
  simp [Finset.sum_const, Finset.card_univ, Fintype.card_fin]
  ring

/-- At the sl shift `n e = −c`, the identity direction is in the kernel. -/
theorem sl_kills_identity (c e : R) (hsl : (n : R) * e = -c) (y : Fin n → R) :
    form c e (fun _ => (1 : R)) y = 0 := by
  rw [form_const_left, hsl]; ring

/-- Two abelian shifts give the same value on `1` only if they agree times `n²`: the value of the
form on the colour charge is not fixed by `c` alone. -/
theorem const_value_determines_shift (c e e' : R)
    (h : form c e (fun _ : Fin n => (1 : R)) (fun _ => 1) =
      form c e' (fun _ : Fin n => (1 : R)) (fun _ => 1)) :
    (n : R) ^ 2 * (e - e') = 0 := by
  rw [form_const_const, form_const_const] at h
  linear_combination h

end QOU.StandardModel.EmExponentAbelianShift
