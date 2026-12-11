# Three generations: can the linking number justify the null-homology premise? (No.)

Date: 2026-12-07. Bean `qou-xtcl` (parent `qou-8lxd`, milestone `qou-0uga`).
Thread "Derive the Standard Model scope". Builds on
`docs/audits/2026-12-04-generations-chirality-mixing-gap-map.md` row G4 and
`QOU/BringsSurface/EvenLadderEssentialCurves.lean`.

## The open premise

On the ruled even ladder (e = `T(2,2)`, μ = `T(2,4)`, τ = `T(2,6)`), the
generation count is three under `SeparatingEssentialGenerationBridge`:
the Seifert surface `F` of `T(2,2k)` (genus `k − 1`, two boundary curves
`c₁, c₂`) embeds in Bring's surface `Σ₄` with each boundary curve separating
and essential (configuration (B), `configB_bring`). Without separation
(configuration (A), connected complement) the count is four
(`configA_bring`). A simple closed curve on a closed orientable surface
separates iff it is null-homologous (Farb–Margalit, *Primer*, §1.3), so the
open content is: **why is each component null-homologous on `Σ₄`?**

## The candidate justification checked here

Every consumer of the even ladder reads only `k`, and `k` is the linking
number of the two components of `T(2,2k)` (bean `qou-dsmi`, 2026-11-29
report E; the linking sum `2k` in `qou-kl39`). A natural guess: the
generation index must survive in the thickened aether `Σ₄ × I` as an integer
linking number, and a linking number needs null-homologous components.

## Literature

- Boden, Chrisman, Karimi, *The Gordon–Litherland pairing for links in
  thickened surfaces*, arXiv:2107.00426. Defines the relative linking number
  `lk_Σ(J, K) = J · B` for **any** disjoint oriented curves `J, K` in
  `Σ × I`, where `∂B = K + c` with `c` a 1-cycle on `Σ × {1}`, and states
  `lk_Σ(J, K) − lk_Σ(K, J) = p_*[J] · p_*[K]` (algebraic intersection on `Σ`).
- Boden, Karimi, *Concordance invariants of null-homologous knots in
  thickened surfaces*, arXiv:2111.07409. A link in `Σ × I` is
  null-homologous iff it admits a Seifert surface.

## Result: the guess fails

1. An integer linking number exists in `Σ × I` without any null-homology
   hypothesis (Boden–Chrisman–Karimi). So "the generation index must be an
   integer linking number" does not exclude configuration (A).
2. Symmetry does not exclude it either. In configuration (A), `∂F = c₁ + c₂`
   gives `[c₂] = −[c₁]` in `H₁(Σ₄; ℤ)`, so
   `p_*[c₁] · p_*[c₂] = −[c₁]·[c₁] = 0` because the intersection form is
   alternating. The relative linking number is symmetric in both
   configurations.

What null-homology **is** equivalent to, by the Boden–Karimi criterion
applied to each component as a one-component sublink: **each lepton
component bounds its own Seifert surface in `Σ₄ × I`**, as each component of
`T(2,2k)` bounds a disc in `S³`. This restates the premise in the
literature's terms; it does not derive it.

## Caveat on filter 1 itself

An abstract embedding `F ↪ Σ₄` of a surface with boundary into a closed
surface carries no band twisting, so it does not see the link type: every
two-component link with a genus-`(k − 1)` Seifert surface gives the same
count. The value `k` of the linking number is not read from the embedding;
only the genus is. This is already implicit in
`EvenLadderEssentialCurves` (it counts by genus) and is recorded here so
that no later step reads more into filter 1.

## Status

`SeparatingEssentialGenerationBridge` stays open, now with one natural
justification excluded. No Lean, compute, content block or number changes.
No measured value enters. Tier: cited standard topology.
