/-
# The averaged letter is `[2]_q/2` times an involution — and that pins `Q = 1`

`atom_braid_word_3A` builds `2A+1` **averaged** letters `(σ + σ⁻¹)/2`. Using the
Hecke quadratic, `σ` has eigenvalues `q` and `−q⁻¹`, so `σ⁻¹ = σ − h` with
`h = q − q⁻¹` and the averaged letter is `σ − h/2`.

This file proves the two algebraic facts the diagnosis rests on:

1. **Its eigenvalues are `±[2]_q/2`** — symmetric about zero, so the averaged
   letter is `[2]_q/2` times an **involution**, *not* a braid generator (whose
   eigenvalues `q, −q⁻¹` are not negatives of one another for `q ≠ 1`).
2. **A scaled generator with a second parameter matches only at `Q = 1`.** The
   type-`B` extra generator satisfies `(T₀ − Q)(T₀ + Q⁻¹) = 0`, so `c·T₀` has
   eigenvalues `cQ, −cQ⁻¹`. Demanding these equal `±[2]_q/2` forces `Q² = 1`,
   and with `Q > 0`, `Q = 1` and `c = [2]_q/2`.

## Why this is worth proving, and what it does NOT establish

It is the load-bearing algebraic step of the diagnosis: the averaged letter
leaves the braid group because it is a scaled *involution*, and `σ ↦ σ⁻¹` is the
**bar involution**, so the construction is hand-rolling a bar-symmetrization —
which AGENTS.md §7b says not to do.

**It is about the COLOUR-BLIND template only (scope added 2026-08-26).** The
producer emits two non-braid templates, and the canonical one
(`pn_convention="bring_color_weighted"`, owner ruling R3) is the *unequal*-weight
`(1/2 + δ/4)σ + (1/2 − δ/4)σ⁻¹`. Its eigenvalues are **not** negatives of one
another, so `Q = 1` does **not** apply to it: measured, that letter gives
`Q = 1.0000715145…`, departing at leading order `(δ/4)h/c`
(`computations/meson/atom_letter_colour_spectrum_probe.py`). Every theorem below
is stated for a general weight and is unaffected — `twiceAveragedOn` fixes `w₊ = 1/2`
by taking `2 * lam - heckeH q`, and `second_parameter_forced` carries the
symmetric spectrum `±t` as an explicit hypothesis. What needs the scope is the
*reading*: "the averaged letter forces `Q = 1`" is true of the symmetric letter
and false of the colour-weighted one. See
`docs/audits/2026-08-25-vol-trm-division-of-labour-is-sound.md` §13.

**It does NOT establish that the atom word can be written in a type-`B` algebra.**
That prescription was measured to be unrealizable and is withdrawn: the averaged
letters sit at `2A+1` **distinct** generator indices, while type `Bₙ` has exactly
one distinguished generator. See
`docs/audits/2026-08-25-vol-trm-division-of-labour-is-sound.md` §11b. The match
proved here is **per letter, spectral**, and nothing more.

**Base ring (§7c).** Everything here is over a generic `[CommRing R]`, with `q` a unit and
the averaged letter doubled, and has no archimedean construct. The one statement needing an order —
`second_parameter_is_one`, which upgrades `Q² = 1` to `Q = 1` — lives in
`AveragedLetterSpectrumOrdered.lean` so this file stays order-free.

`-- Ref: [leitner2026] docs/audits/2026-08-25-vol-trm-division-of-labour-is-sound.md`
-/
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Tactic.LinearCombination
import QOU.Core.QStep

namespace QOU.MassTheory

variable {R : Type*} [CommRing R]

/-- `h = q − q⁻¹`, the Hecke deformation parameter, for a unit `q`. -/
def heckeH (q : Rˣ) : R := QStep.stepTwo (q : R) ↑q⁻¹
/-- `[2]_q = q + q⁻¹`. -/
def qTwo (q : Rˣ) : R := q + ↑q⁻¹

/-- **Twice** the averaged letter, `σ + σ⁻¹ = 2σ − h`, evaluated on an eigenvalue of
`σ`.  Doubling avoids the halving, so any characteristic is allowed. -/
def twiceAveragedOn (q : Rˣ) (lam : R) : R := 2 * lam - heckeH q

/-- On the `+q` eigenvalue twice the averaged letter takes the value `[2]_q`. -/
theorem twiceAveragedOn_pos (q : Rˣ) : twiceAveragedOn q (q : R) = qTwo q := by
  unfold twiceAveragedOn heckeH qTwo QStep.stepTwo
  ring

/-- On the `−q⁻¹` eigenvalue it takes `−[2]_q`.  With the previous lemma this
is the whole point: the two values are **negatives of one another**, so the
averaged letter is `[2]_q/2` times an involution. -/
theorem twiceAveragedOn_neg (q : Rˣ) : twiceAveragedOn q (-↑q⁻¹ : R) = -qTwo q := by
  unfold twiceAveragedOn heckeH qTwo QStep.stepTwo
  ring

/-- **Twice the averaged letter squares to the scalar `[2]_q²`** on each Hecke
eigenvalue — "it is a scaled involution", in eigenvalue form. -/
theorem twiceAveragedOn_sq (q : Rˣ) :
    twiceAveragedOn q (q : R) ^ 2 = qTwo q ^ 2 ∧
    twiceAveragedOn q (-↑q⁻¹ : R) ^ 2 = qTwo q ^ 2 := by
  rw [twiceAveragedOn_pos, twiceAveragedOn_neg, neg_sq]
  exact ⟨rfl, rfl⟩

/-- A braid generator is **not** of this form: its eigenvalues `q` and `−q⁻¹` are
negatives of one another only when `q² = 1`.  This is precisely what the averaged
letter gives up in exchange for being an involution. -/
theorem hecke_eigenvalues_not_symmetric (q : Rˣ)
    (hsym : (-↑q⁻¹ : R) = -q) : (q : R) ^ 2 = 1 := by
  linear_combination (q : R) * hsym + q.mul_inv

/-- **The second parameter is forced.**  If a scaled generator `c·T₀`, with `T₀`
satisfying `(T₀ − Q)(T₀ + Q⁻¹) = 0` so that `c·T₀` has eigenvalues `cQ` and
`−cQ⁻¹`, is to carry the averaged letter's spectrum `±t`, then `Q² = 1`, as soon as
`t` is not a zero divisor. -/
theorem second_parameter_forced (Q : Rˣ) (c t : R) (ht : t ∈ nonZeroDivisors R)
    (hpos : c * Q = t) (hneg : -(c * ↑Q⁻¹) = -t) : (Q : R) ^ 2 = 1 := by
  refine sub_eq_zero.mp ((mul_left_mem_nonZeroDivisors_eq_zero_iff ht).mp ?_)
  linear_combination hpos + (Q : R) ^ 2 * hneg + c * (Q : R) * Q.mul_inv

end QOU.MassTheory
