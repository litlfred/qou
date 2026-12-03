# Preregistration: the ruled ¹⁴C braid word and a link-to-colour rule

Date: 2026-12-03, written before any computation in this directory.

## Question

The knot convolution operators (`QOU/Observations/KnotConvolutionOperator.lean`) are central
and act by one scalar per total colour N = 2T + 1. To apply them to ¹⁴C we need (i) a ruled
braid word for ¹⁴C and (ii) a rule sending its closure to a colour N.

## The word (from rulings already on record, nothing new chosen)

- Nucleon block k (strands 3k, 3k+1, 3k+2): the Borromean γγ word V(3k)³, V(s) = σ_s σ_{s+1}⁻¹.
  Proton and neutron share it (d → u relabels a strand, `BetaDecayFoldingWord.lean`).
- Bond between blocks k and k+1: the ruled letter V(3k+2)³ (cheapest-passing rule, owner card
  2026-11-25; table row 2026-11-27).
- Layout: contiguous blocks, chain of A − 1 bonds (`GammaGammaLinearLayout.lean`).

For A = 14: 42 strands, 14 blocks, 13 bonds, 27 cubes of V, 162 crossings.

## What is computed (integers only)

Permutation of the word, closure components, writhe, pairwise linking numbers, and whether the
word depends on Z.

## Expectations (stated now)

- E1. The permutation is the identity: 42 unknotted components (V³ is a pure braid).
- E2. Writhe 0 and every pairwise linking number 0 (each V³ is Borromean-type).
- E3. The word does not depend on Z: ¹⁴C, ¹⁴N and ¹⁴O have the same word and the same closure.
- E4 (the expected negative). Any colour rule N = f(closure) gives the same N to the three
  isobars, so a central operator's scalar is equal on them and its contribution to the isobar
  ΔB is 0. A rule that separates them must read the strand flavour labels; those fix T_z only,
  so choosing T still needs a principle (gap G5).
