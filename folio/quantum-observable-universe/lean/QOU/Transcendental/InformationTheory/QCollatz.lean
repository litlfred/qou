import QOU.Transcendental.InformationTheory.QCollatz.Definitions
import QOU.InformationTheory.QCollatzGap
import QOU.Core.Basic
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.Core.CategoricalFoundations
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# The q-deformed Collatz conjecture — Skein module formulation

## Overview

The classical Collatz map divides by 2 (even) or applies 3n+1 (odd).
In the q-deformed setting, 2 and 3 lift to quantum integers [2]_q and
[3]_q, and the map operates on the Skein module S(q) ≅ ℤ[q±1].

Three algebraic identities control the dynamics:

1. **Skein divisibility**: `[3]_q = q · [2]_q + 1`
   The q-analog of 3 = 1·2 + 1.  Ensures the odd branch is well-defined.

2. **Contraction gap**: `[2]_q² - [3]_q = q`
   Two halvings overpower one tripling.  The margin is q itself.

3. **Uniqueness**: Among all critical pairs (p₁^k₁, p₂^k₂) with
   p₁^k₁ = p₂^k₂ + 1, Collatz (2², 3¹) is the unique case where
   the q-gap is a monomial — and therefore positive for all q > 0.

## The (p₁^k₁, p₂^k₂) family

A generalized Collatz map (p₁, p₂) divides by p₁ when divisible
and applies p₂·n + 1 otherwise.  The contraction condition is
[p₁]_q^k₁ > [p₂]_q^k₂, requiring k₁ halvings to beat k₂ triplings.

The gap polynomial `[p₁]^k₁ - [p₂]^k₂ ∈ ℤ[q±1]` determines whether
contraction holds for all q > 0 (all coefficients non-negative) or
only for q near 1 (some negative high-degree coefficients).

The algebraic identities and sign facts (`qInt_two`, `skein_divisibility`, `qInt_gap`,
`qInt_coprime`, `qInt_gap_3_4`, `qInt_gap_3_8_fails`, …) are stated over a commutative
ring, or an ordered one for signs, on the canonical geometric sum
`QOU.QInteger.qIntGeo` in `QOU.InformationTheory.QCollatzGap` (strangler ratchet
`transcendental-per-theorem`; names and namespace unchanged). This root keeps the real
closed form `(qᵏ − 1)/(q − 1)` of `QCollatz.Definitions` and the one bridge
`qInt_eq_canonical` that turns it into that sum for `q ≠ 1`. The archimedean steps are
the chain under `QCollatz/`; import the chain end for the whole file.

-/

namespace QOU.Substrate

/-- **Bridge to the canonical GEOMETRIC bracket** — note which one.

This site is `(qᵏ − 1)/(q − 1)`, the geometric form, *not* the balanced
`[k]_q` that most of the corpus means.  Tying it to `qIntBal` would be a
mis-consolidation, and the module's `qIntGeo` docstring says why: the geometric
form is bar-*covariant* with weight `−(k−1)`, not bar-even, so it cannot carry a
bar-even quantity.  The `q ≠ 1` hypothesis is `geom_sum_eq`'s and is real —
at `q = 1` the closed form is `0/0 = 0` while the sum is `k`. -/
theorem qInt_eq_canonical (q : ℝ) (k : ℕ) (hq : q ≠ 1) :
    qIntGeo q k = QOU.QInteger.qIntGeo q k := by
  rw [qIntGeo, QOU.QInteger.qIntGeo_def, geom_sum_eq hq]

end QOU.Substrate
