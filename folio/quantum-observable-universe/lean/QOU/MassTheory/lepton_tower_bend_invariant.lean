import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Archimedean.lepton_tower_bend_invariant — the screening invariant for any generation bridge

Companion to `lepton_continuant_binet` / `lepton_continuant_positivity`,
serving bean `qou-htk4` (the successor to `qou-lsp9`).  Numerical twin:
[`lepton_tower_bend_screening.py`](../../../../../computations/lepton_tower_bend_screening.py).

## The problem this solves

`qou-lsp9` closed one candidate bridge at a time — first `net`, then every
positive linear readout of `H₂(q)`.  Candidate-by-candidate refutation
does not scale, and worse, it invites fitting: a candidate `f` plugged
into `m_w = C · g^w · f(w)^p` always has three free parameters against the
two observed lepton ratios, so *something* can always be made to fit.

The fix is to work with a quantity the free parameters cannot touch.

## The bend

For a tower `x` sampled at three consecutive generation windings, define

```
  bend x w = x(w+2)² / (x(w) · x(w+4)).
```

`bend_of_scaled_geometric_pow` is the point of the whole file:

```
  m_w = C · g^w · f(w)^p     ⟹     bend m w = (bend f w)^p
```

**`C` and `g` cancel exactly.**  The overall mass scale and the
per-generation geometric factor — the two knobs that make every candidate
look adjustable — drop out of the bend identically.  Only the exponent
survives, so a candidate readout is screened by a *single* number with a
*single* free parameter, not three.

## What it buys immediately

`bend_of_geometric`: a readout that is exactly geometric in the winding
has `bend = 1`.  Combined with the transport law, `geometric_readout_forces_unit_bend`
says any such readout forces `bend m = 1` **for every `C`, `g` and `p`
simultaneously** — so a tower whose measured bend is not `1` excludes that
entire three-parameter class outright, with no fine-tuning argument and no
appeal to how large `p` would have to be.

The measured lepton bend is `m_μ² / (m_e · m_τ) ≈ 12.295`, nowhere near
`1`.  That single number is what kills every exponential-type invariant of
`T(2,n)` at once — the Jones polynomial and the Markov trace included,
since in the two-dimensional `H₂(q)` those are linear readouts and hence
geometric up to `O(q⁻²ⁿ)` by `linFunctionalK_two_step`.

`bend_of_linear` covers the other standard family: a readout linear in the
winding has `bend = (w+2)²/(w(w+4))`, which at the lepton windings
`(3,5,7)` is `25/21 ≈ 1.19` — also nowhere near `12.295`.  Between them
these two lemmas cover essentially every classical knot invariant of
`T(2,n)`: each is either polynomial in the winding (bend near `1` from
below) or exponential in it (bend exactly `1`).

## How to use it

Screen a candidate bridge by computing one number.  A viable
parameter-free bridge needs `bend f ≈ 12.295` at `p = 1`, or `≈ 3.51` at
`p = 2`, or `≈ 2.31` at `p = 3`.  Anything with `bend` near `1` requires a
large exponent and is a fit, not a derivation.

-- Ref: [leitner2026] quantum-observable-universe/particles-defined/lepton-continuant-recurrence.md
-/

namespace QOU.Archimedean

variable {K : Type*} [CommRing K]

/-- The three-point **bend** of a tower at windings `w`, `w+2`, `w+4`:

```
  b = x(w+2)² / (x(w) · x(w+4)),
```

stated without a fraction: `IsBend x w b` says `b · (x(w) · x(w+4)) = x(w+2)²`. When
`x(w) · x(w+4)` is not a zero divisor there is at most one such `b` (`IsBend.unique`).
Multiplicatively this is the log-concavity of the tower — `bend > 1` means
the log-increments are decreasing.  For the charged leptons at windings
`(3, 5, 7)` it is `m_μ² / (m_e · m_τ) ≈ 12.295`. -/
def IsBend (x : ℕ → K) (w : ℕ) (b : K) : Prop := b * (x w * x (w + 4)) = x (w + 2) ^ 2

/-- The bend is unique when `x(w) · x(w+4)` is not a zero divisor. -/
theorem IsBend.unique {x : ℕ → K} {w : ℕ} {b b' : K} (h : IsBend x w b) (h' : IsBend x w b')
    (hx : x w * x (w + 4) ∈ nonZeroDivisors K) : b = b' := by
  unfold IsBend at h h'
  exact sub_eq_zero.mp ((mul_right_mem_nonZeroDivisors_eq_zero_iff hx).mp
    (by linear_combination h - h'))

/-- **The bend transports through the whole bridge class, and the two
fitting knobs cancel.**

If `m_w = C · g^w · f(w)^p` then `bend m = (bend f)^p`: the overall scale
`C` and the geometric factor `g` drop out *identically*, leaving the
exponent as the only surviving freedom.

This is what makes the bend a screening tool rather than one more quantity
to fit.  A candidate readout `f` is tested by comparing `bend f` against
the measured `bend m`, with two of the three free parameters already
eliminated. -/
theorem bend_of_scaled_geometric_pow {w : ℕ} (C g : K) (p : ℕ) (f m : ℕ → K)
    (hm : ∀ k, m k = C * g ^ k * (f k) ^ p) {b : K} (hb : IsBend f w b) :
    IsBend m w (b ^ p) := by
  have h : (b * (f w * f (w + 4))) ^ p = (f (w + 2) ^ 2) ^ p := congrArg (· ^ p) hb
  simp only [mul_pow] at h
  simp only [IsBend, hm]
  linear_combination (C ^ 2 * g ^ (2 * w + 4)) * h

/-- **A readout that is exactly geometric in the winding has bend `1`.**

`x(w) = a · r^w` gives `bend x w = 1` for every `w`: the numerator
`a² r^(2w+4)` and the denominator `a² r^(2w+4)` agree identically. -/
theorem bend_of_geometric (a r : K) (w : ℕ) : IsBend (fun k => a * r ^ k) w 1 := by
  simp only [IsBend]; ring

/-- **The screening theorem.**

A geometric readout forces `bend m = 1` for *every* `C`, `g` and `p` at
once.  Hence a tower with any measured bend other than `1` is incompatible
with the entire three-parameter class built on a geometric readout — no
fine-tuning argument required, and no need to ask how large `p` would have
to be.

Applied to the leptons: the measured bend is `≈ 12.295`, so every
exponential-type invariant of `T(2,n)` is excluded in one step. By
`linFunctionalK_two_step` that includes every linear readout of `H₂(q)`
up to its `O(q⁻ⁿ)` remainder — the Markov trace and the Jones polynomial
among them. -/
theorem geometric_readout_forces_unit_bend {w : ℕ} (C g a r : K) (p : ℕ)
    (m : ℕ → K) (hm : ∀ k, m k = C * g ^ k * (a * r ^ k) ^ p) : IsBend m w 1 := by
  simpa using bend_of_scaled_geometric_pow C g p (fun k => a * r ^ k) m hm
    (bend_of_geometric a r w)

/-- **A readout linear in the winding has bend `(w+2)²/(w(w+4))`.**

At the lepton windings `(3, 5, 7)` this is `25/21 ≈ 1.190`, independent of
the constant `c`.  Together with `bend_of_geometric` this covers the two
families every classical `T(2,n)` invariant falls into: the polynomial
ones (crossing number, determinant `= n`, genus, signature) land near
`1.19`, the exponential ones land exactly on `1`, and the measured lepton
bend is `12.295`. -/
theorem bend_of_linear (c : K) (w : ℕ) {b : K}
    (hb : b * ((w : K) * ((w : K) + 4)) = ((w : K) + 2) ^ 2) :
    IsBend (fun k => c * (k : K)) w b := by
  simp only [IsBend, Nat.cast_add, Nat.cast_ofNat]
  linear_combination c ^ 2 * hb

end QOU.Archimedean
