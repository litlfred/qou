# F14g: an explicit Jones polynomial on `LinkCarrier.BraidClosure` — register

Sibling F14, 2026-12-01. Lead, relaying the owner's card on #10723: instantiate a concrete corpus algebra, get an explicit
Jones polynomial on BraidClosure, and check it on the particle words.

**Order, stated honestly.**
- The expected values below were computed (Python, `ZMod 37`, A = 2) BEFORE the Lean evaluations ran.
- This register file was written after the Lean file compiled, in the same session and before any commit. It was not
  committed first, as it should have been.

## Reuse (no new algebra)

The corpus already has the Kauffman spin-½ representation, its quantum trace and a Jones invariant on closed braid
words, with Reidemeister–Markov soundness proved: `HeckeTemperleyLieb/BorromeanBrunnianMarkovClosure.lean`
(`spinCrossPos/Neg`, `spinQTrace`, `jonesClosedBraid`, `jonesClosedBraid_eq_of_equiv`). F20's R-TL matrices are
not used; F20 was told, so this lands once.
- Also noted: `HeckeTemperleyLieb/BraidGroup.lean` has its own `BraidGroup n`, missed in the F14e reuse survey, which only grepped `QOU/`.
- An equivalence `Braid m ≃* BraidGroup m` is a small follow-up.

## Content (`QOU/BraidsAndKnots/LinkCarrierJones.lean`)

- `kauffmanRep m : Braid m →* End(SpinSpace (m+1))ˣ`.
  - `kauffmanRep_mk`: on a word it equals `evalWord`.
  - `writhe_mk`: the writhe equals `wordWrithe`.
  - `kauffmanRep_stab`: the representation is compatible with `embEnd`.
- `kauffmanTrace : MarkovTrace R`, with z₊ = −A³ and z₋ = −A⁻³.
- `jones := invClosure` with λ = (−A³)⁻¹ and μ = 1. `jones_close_mk` says it equals the corpus `jonesClosedBraid` on every word.
- `electron_markovEquiv_hopf`: σ₀σ₁σ₀ ~ σ₀² (conjugation, then destabilisation), hence `jones_electron_eq_hopf`.

## Checks (fixed in advance)

At A = 2 ∈ ZMod 37, t = A⁻⁴, the invariant is δ·V(t) with δ = −A² − A⁻² = 5:

| Link | V(t) | Expected value |
|---|---|---|
| unknot | 1 | 5 |
| positive Hopf link | −t^{1/2} − t^{5/2} | 30 |
| right trefoil σ₀³ | t + t³ − t⁴ | 31 |
| 4₁ = (σ₀σ₁⁻¹)² | t² − t + 1 − t⁻¹ + t⁻² | 9 |
| electron σ₀σ₁σ₀ | Hopf | 30 |

All five are proved by `rfl`. A single prime and a single A is a spot check, not a proof of the polynomial identity.
