# Preregistration: junction words of 11 to 14 vertices, and the two readings of the exchange sign (gap A)

**Date:** 2026-12-04 · follow-up to issue #11198 / PR #11199
([`2026-12-04-identity-word-exchange-sign-and-g5.md`](../../../docs/audits/2026-12-04-identity-word-exchange-sign-and-g5.md)).
Request (coordinator relay, 07:19Z): extend the identity-word search past 10 vertices and test whether any
word has the physical exchange sign under both the spin and the flavour reading; if the space is too large,
prove a structural no-go. Committed before the run.

## Literature (checked first)

- Kohno 1987 (`library/kohno1987-aif`), Drinfeld–Kohno review (`library/arxiv-math-0205185v1`): a pure
  braid acts as 1 + O(ħ) in the R-matrix representation, leading term a Lie polynomial in the t_ij.
- Wigner 1937 (Phys. Rev. 51, 106), SU(4) supermultiplets; Kaplan–Savage 1996 (Phys. Lett. B 365, 244),
  large-N_c: the s-wave spin–isospin structure. In an s-wave NN pair the channels are (S,T) = (1,0) and
  (0,1). The physical sign is "the (S,T) = (1,0) channel is deeper" (deuteron). Not held in `library/`;
  cited as standard background, and nothing below depends on a value from them.
- Corpus: the spin reading is defined in `docs/audits/2026-12-03-spin-reading-14c.md` §1 as
  w(S) = w_flav(T = S), and `QOU/Nuclear/SpinReadingSWaveIsospin.lean` proves that on an s-wave pair the
  physical T = 0 channel carries the S = 1 weight.

## The structural point, stated before the run

A junction word gives two numbers, w₀ = 1 − r₀ and w₁ = 1 − r₁ (operators of `edge_isospin_channels`).
- **Flavour reading:** physical (S,T) = (1,0) channel gets w₀. Physical sign ⟺ w₀ > w₁.
- **Spin reading:** w(S) = w_flav(T = S), so the S = 1 channel, which is the physical (1,0) channel, gets w₁.
  Physical sign ⟺ w₁ > w₀.

These are opposite strict inequalities on the same pair of numbers. So **no word, of any length, in any
alphabet, identity or not, has the physical sign under both readings**, and a word with w₀ = w₁ has it
under neither. This is a statement about the two readings, not about the words; the search cannot change
it. It will be formalised in Lean (P0). The search is still run, for what it can say per reading.

## Search space and admissibility

- Words in {V(1), V(2)}^L, L = 1..14, V(s) = σ_s σ_{s+1}^{-1} on 6 strands (same alphabet as #11199).
- Admissible: the q = 1 permutation is the identity (same rule as #11199). At q = 1 V(1), V(2) are
  3-cycles generating A₄ on strands 1–4, so the count is about 2^L/12 per length.
- Reading 3 (confinement positivity) is **not** imposed. It only removes words, so every maximum below is
  an upper bound over the reading-3-admissible words. This is stated as the scope.
- Enumeration: depth-first with prefix sharing (each node one right multiplication). Symmetry: the map
  w ↦ reverse(swap 1↔2) relates the two physical-sign words of #11199; it is **checked**, not assumed.

## Quantities

- w_T at h = 10⁻⁶ and 10⁻⁸ (mpmath, 90 dps): leading order k and coefficients (a₀, a₁), as in #11199.
- w_T at the proton q₀ (registry `Q_MP`).

## Predictions

- **P0 (Lean, all words).** For reals w₀, w₁: not (w₀ > w₁ and w₁ > w₀), and w₀ = w₁ gives neither.
- **S1.** Every identity word with L ≤ 14 has integral leading order k ≥ 2 (measured to L = 10 in #11199).
- **S2.** No identity word with L ≤ 14 has the physical sign under both readings at leading order or at q₀
  (consistency check of P0 on the data).
- **S3 (size).** No identity word with L ≤ 14 has |w₀ − w₁|(q₀) ≥ 122 × |w₀ − w₁|(q₀) of V(2)³. The factor
  122 is the shortfall of V(2)³ under the spin reading quoted in the p-shell audit (comparison only; it
  never enters a computed quantity). If S3 holds, gap A stays open in size under either reading.
- **S4.** The reverse-swap map preserves (w₀, w₁) at q₀ for every identity word (to 10⁻³⁰ relative).

A failure of S3 would be reported as a candidate, not wired: picking a word because its sign or size is
right is selection against the target.
