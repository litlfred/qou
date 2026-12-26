import QOU.StandardModel.ColourWilsonLoopAreaLaw
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# The twist weight is the full-twist eigenvalue on a Hecke block (S6, epic `qou-f2xg`)

Premise 2 of the string-tension result is that the Wilson loop is a sum over coloured surfaces.
This file supplies the piece of that premise which the paper's own Hecke algebra does provide.

The full twist `Δ² = (σ₁ ⋯ σ_{n-1})ⁿ` is central in the braid group, so it is central in `H_n(R, q)`
and acts on each Wedderburn block `λ ⊢ n` by a scalar. `QOU.PreTranscription.T0FullTwist`
(`full_twist_on_hom`) shows that on `Hom(V^{⊗3}, V_λ)` it acts by `θ_λ θ_V^{-3}`, and the same
balancing argument gives `θ_λ θ_V^{-n}` on `n` strands. In the SU(3) twist units of
`ColourWilsonLoopAreaLaw` (`θ = s^{twistExp3}`), the exponent of that scalar is
`twistExp3(λ₁ − λ₂, λ₂ − λ₃) − 8 n`.

The arithmetic fact proved here (`twistExp3_content`) is

  `twistExp3(λ₁ − λ₂, λ₂ − λ₃) + n² = 3 · (2 c(λ)) + 9 n`,

where `c(λ)` is the content sum of the Young diagram (`2 c(λ) = λ₁² − λ₁ + λ₂² − 3λ₂ + λ₃² − 5λ₃`)
and `n = |λ|`. Consequences:

* `twist_order_eq_content_order`: among partitions of the same `n` with at most three rows, ordering
  channels by twist is the same as ordering by content sum. The content sum is the exponent of the
  Jucys–Murphy product, which equals the full twist in `H_n` (A. Mathas, *Iwahori–Hecke algebras and Schur algebras of the symmetric group*, AMS University Lecture Series 15, 1999, Ch. 3).
* So for a **planar** disc the coloured-surface sum is derived from the paper's trace, under one
  named premise that the core does not force: take the plaquette weight to be the inverse full twist `Z = (Δ²)⁻¹`, which is central with Wedderburn form
  `Z = ∑_λ s^{twistExp3 λ − 8n} e_λ`. Gluing is multiplication in the centre (derived in #15670), and
  the Markov trace `tr_M = ∑ y_λ χ^λ` gives `∑_λ y_λ d_λ s^{A (twistExp3 λ − 8 n)}`. Within one `n`,
  that is the twist weight up to the common factor `s^{-8nA}`.

What the trace does not give, which is the missing identification, is recorded in
`docs/audits/2026-12-25-confinement-remaining-gaps.md`: surfaces in dimension ≥ 3 have links shared
by three or more plaquettes. Gluing there needs a link functional on tensor products of blocks (a
quantum Haar state on `O_q(SL₃)`, with Peter–Weyl), which a single Markov trace on `H_n` does not
supply.
-/

namespace QOU.StandardModel.ColourTwistContentBridge

open QOU.StandardModel.ColourWilsonLoopAreaLaw (twistExp3)

/-- Twice the content sum of the Young diagram `(l₁, l₂, l₃)`:
`∑_{cells (i,j)} 2 (j − i) = l₁² − l₁ + l₂² − 3 l₂ + l₃² − 5 l₃`. -/
def twoContent (l₁ l₂ l₃ : ℤ) : ℤ := l₁ ^ 2 - l₁ + l₂ ^ 2 - 3 * l₂ + l₃ ^ 2 - 5 * l₃

/-- Twice the content sum of one row of length `l` at height `i`, written as a sum over its cells. -/
theorem twoContent_row (l i : ℕ) :
    (∑ j ∈ Finset.range l, (2 * ((j : ℤ) - i))) = (l : ℤ) ^ 2 - l - 2 * i * l := by
  induction l with
  | zero => simp
  | succ l ih => rw [Finset.sum_range_succ, ih]; push_cast; ring

/-- `twoContent` is the cell-by-cell content sum of the three rows. -/
theorem twoContent_eq_cells (l₁ l₂ l₃ : ℕ) :
    twoContent l₁ l₂ l₃ = (∑ j ∈ Finset.range l₁, (2 * ((j : ℤ) - 0))) +
      (∑ j ∈ Finset.range l₂, (2 * ((j : ℤ) - 1))) +
      (∑ j ∈ Finset.range l₃, (2 * ((j : ℤ) - 2))) := by
  have h1 := twoContent_row l₁ 0
  have h2 := twoContent_row l₂ 1
  have h3 := twoContent_row l₃ 2
  push_cast at h1 h2 h3
  rw [h1, h2, h3, twoContent]; ring

/-- **Twist exponent from the content sum.** For the partition
`λ = (l₃ + a + b, l₃ + b, l₃)` (so `a = λ₁ − λ₂`, `b = λ₂ − λ₃`) with `n = |λ|`:
`twistExp3 a b + n² = 3 · 2c(λ) + 9 n`. -/
theorem twistExp3_content (a b l₃ : ℕ) :
    ((twistExp3 a b : ℕ) : ℤ) + ((a : ℤ) + 2 * b + 3 * l₃) ^ 2 =
      3 * twoContent (l₃ + a + b) (l₃ + b) l₃ + 9 * ((a : ℤ) + 2 * b + 3 * l₃) := by
  unfold twistExp3 twoContent
  push_cast
  ring

/-- **Same `n`, same order.** Among partitions with at most three rows and the same size, ordering
SU(3) channels by twist exponent is the same as ordering them by content sum. -/
theorem twist_order_eq_content_order (a b l a' b' l' : ℕ)
    (hn : a + 2 * b + 3 * l = a' + 2 * b' + 3 * l') :
    twistExp3 a b ≤ twistExp3 a' b' ↔
      twoContent (l + a + b) (l + b) l ≤ twoContent (l' + a' + b') (l' + b') l' := by
  have h := twistExp3_content a b l
  have h' := twistExp3_content a' b' l'
  have hn' : ((a : ℤ) + 2 * b + 3 * l) = (a' : ℤ) + 2 * b' + 3 * l' := by exact_mod_cast hn
  rw [hn'] at h
  constructor
  · intro hle
    have : ((twistExp3 a b : ℕ) : ℤ) ≤ ((twistExp3 a' b' : ℕ) : ℤ) := by exact_mod_cast hle
    linarith
  · intro hle
    have : ((twistExp3 a b : ℕ) : ℤ) ≤ ((twistExp3 a' b' : ℕ) : ℤ) := by linarith
    exact_mod_cast this

/-- The exponent of the full twist on block `λ` in twist units, `twistExp3 λ − 8 n`, equals
`3 · 2c(λ) + n − n²`. -/
theorem fullTwist_exponent (a b l₃ : ℕ) :
    ((twistExp3 a b : ℕ) : ℤ) - 8 * ((a : ℤ) + 2 * b + 3 * l₃) =
      3 * twoContent (l₃ + a + b) (l₃ + b) l₃ + ((a : ℤ) + 2 * b + 3 * l₃) -
        ((a : ℤ) + 2 * b + 3 * l₃) ^ 2 := by
  have := twistExp3_content a b l₃
  linarith

/-- Adding a column of three boxes (`l₃ ↦ l₃ + 1`) keeps the channel but changes the full-twist
exponent, so it is a function of `(channel, n)` and not of the channel alone. -/
theorem fullTwist_exponent_column (a b l₃ : ℕ) :
    (((twistExp3 a b : ℕ) : ℤ) - 8 * ((a : ℤ) + 2 * b + 3 * (l₃ + 1))) -
      (((twistExp3 a b : ℕ) : ℤ) - 8 * ((a : ℤ) + 2 * b + 3 * l₃)) = -24 := by
  ring

end QOU.StandardModel.ColourTwistContentBridge
