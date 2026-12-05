# Two maps called time reversal: crossing reversal and word reversal

Date: 2026-12-05. Follows PR #11826 (`conj:p-from-braid-mirror` reads the braid mirror as time
reversal) and PR #11788 (Lean `timeReversal` = crossing reversal).

## The question

Two maps on signed braid words carry the name time reversal:

| map | action | where |
|---|---|---|
| crossing reversal `m` | `σᵢ^ε ↦ σᵢ^{-ε}`, letter order kept | `conj:p-from-braid-mirror`; Lean `Particles.timeReversal`, `MarkovTraceSymmetries.mirror` |
| word reversal `r` | letters in the opposite order, signs kept | `prop:t-from-trace-cyclicity`; Lean `markovTrace_timeReversal`, `markov_reverse` |

Are they equal, conjugate, a composition, or different?

## Literature first

- **Closures.** For a braid `β`, the closure of the reversed word is the closed braid with every
  component's orientation reversed; the closure of the crossing-reversed word is the mirror image;
  the closure of `β⁻¹` is the reversed mirror image. Kassel and Turaev, *Braid Groups* §2.2
  (`kassel2008`); Lickorish, *An Introduction to Knot Theory* Ch. 1 (`lickorish1997`).
- **Jones polynomial.** `V` is unchanged when every component is reversed, and `V_{m(L)}(t) =
  V_L(t⁻¹)` for the mirror (`jones1985`; Lickorish Ch. 3). So on the Jones polynomial word
  reversal is invisible and crossing reversal is `q ↦ q⁻¹`.
- **Reshetikhin–Turaev / Chern–Simons.** Reversing the orientation of a component coloured `V` is
  the same as colouring it with the dual `V*` (`reshetikhin-turaev1990`, `turaev1994`). An
  orientation-reversing map of the ambient 3-manifold sends `k ↦ −k`, i.e. `q ↦ q⁻¹`
  (`witten1989`). So in the TQFT literature word reversal (orientation reversal of the strands)
  pairs with *dualising the colour*, and the mirror pairs with *reversing the ambient
  orientation*.
- **Braids as world-lines.** `B_n` is the fundamental group of the configuration space of `n`
  points in the plane; the inverse of a loop is the same loop traversed backwards. Running the
  world-lines with time reversed is therefore braid inversion `β ↦ β⁻¹`, which is the composite
  of the two maps above. Reflecting space in the direction perpendicular to the projection
  plane reverses every crossing and keeps the order (`m`); reflecting along the strand axis is
  `m` composed with the Garside rotation `σᵢ ↦ σ_{n−2−i}`, which is conjugation by `Δ` and so
  invisible on closures.

The searches behind this section were a skim of standard references; the facts are textbook
and the corpus holds each cited source under `folio/references/`.

## What is proved (Lean, sorry-free)

`folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/TwoTimeReversals.lean`, verified
with `lean -DautoImplicit=false -s 65536` after `scripts/lean-direct-cone.sh`; `#print axioms`
shows only `propext`, `Quot.sound`, `Classical.choice`.

| theorem | statement |
|---|---|
| `mirror_mirror`, `cpt_cpt` | `m` and `m∘r` are involutions (`r` is `List.reverse_reverse`) |
| `mirror_reverse` | `m` and `r` commute |
| `reverse_eq_cpt_mirror`, `mirror_eq_cpt_reverse` | each of `m`, `r` is the other composed with inversion |
| `four_distinct` | on `σ₀σ₁`, the identity, `m`, `r` and `m∘r` are four different words |
| `toFree_cpt` | `m∘r` maps to the group inverse in the free group, hence in `B_n` |
| `markov_cpt_eq_mirror` | for every Markov trace, every strand count, ring, quadratic and letter convention: `tr(m∘r(w)) = tr(m(w))` |
| `electron_cpt`, `electron_mirror_inverse` | the electron `σ₀σ₁σ₀` is a palindrome, so its crossing reversal is its inverse, as words |

## The answer

The two maps are **different, commuting involutions whose composite is braid inversion**. With
the identity they form a Klein four-group `{1, m, r, m∘r}`. Neither is conjugate to the other in
any useful sense: `r` is an anti-automorphism of `B_n`, `m` an automorphism.

What reconciles the two readings is not an identity of maps but of observables. Word reversal is
invisible to every Markov trace, so **on traces, crossing reversal equals braid inversion**, the
literal time reversal of world-lines. On a palindromic word such as the electron they agree even
as words. The owner ruling "crossing reversal is time reversal" is therefore correct on every
trace and on the electron word, and word reversal is the part of time reversal that the trace
cannot see.

The bar involution has the profile of `T` at the letter level (block text after PR #11826).
`prop:t-from-trace-cyclicity` still says "composed with C and P, T supplies the order-reversing
factor of bar = CPT"; that factorisation was withdrawn in PR #11826 and the sentence is now
stale. It is left for the naming decision below.

## Naming question for the owner

**Decided 2026-12-05 10:49Z: option A** (owner card tap "A: T is braid inversion"). Implemented in the same PR: Lean `timeReversal := cpt` in `TwoTimeReversals`; `Particles.timeReversal` → `crossingReversal`; `QOU.BraidsAndKnots.timeReversal` (word reversal) → `orientationReversal` and `markovTrace_timeReversal` → `markovTrace_orientationReversal`, with deprecated aliases; `prop:t-from-trace-cyclicity` retitled *Orientation reversal …* (label kept) and its stale bar = CPT sentence replaced; `conj:p-from-braid-mirror` updated.

Three maps, two of them named T. See the decision card in the project thread. Options:

- **A (recommended).** Time reversal `T` names braid inversion `β ↦ β⁻¹`; crossing reversal
  keeps the name *mirror* (or "crossing reversal") with the note that it equals `T` on traces and
  on palindromic words; word reversal is renamed *orientation reversal* (its closure is the
  reversed link). Lean: rename `markovTrace_timeReversal` to `markovTrace_orientationReversal`;
  `Particles.timeReversal` keeps its name only if the electron-type palindromes are its only
  consumers, otherwise renamed `crossingReversal`.
- **B.** Keep the 2026-12-05 ruling: `T` = crossing reversal. Rename word reversal to
  *orientation reversal* and retitle `prop:t-from-trace-cyclicity`. Smallest change.
- **C.** Record only: keep both names, cite this audit in both blocks.



## Changes in this PR

- New Lean file above (no consumers yet).
- `conj:p-from-braid-mirror`: the sentence "how the two readings fit together is open" and open
  item 2 are replaced by the proved relation; the naming part stays open.
- KG nodes regenerated by `scripts/kg-update-check.sh` (10 stale nodes from `main` included).
