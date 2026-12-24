# Site placement for alpha-multiple complexes (PREREGISTRATION)

Date 2026-12-06. Written before any placement number below was computed. Scope (a): probe only, nothing wired, nothing Derived. AME2020 is a comparison column only, never an input to a placement rule.

## Question

PR 12347 shows the 16O/20Ne alpha-multiple excess is err(n alpha) - n err(4He), and that the production complexes for 8Be, 12C, 16O, 20Ne hold at most 1, 1, 2, 3 vertex-disjoint unit tetrahedra instead of 2, 3, 4, 5. Is there a placement of nucleons on the FCC lattice that reaches floor(A/4) disjoint tetrahedra at A = 8, 12, 16, 20 and that is canonical (follows from a rule the corpus already states), not chosen to hit AME?

## Literature first

Held in the corpus (audits, not re-read from source here): Wefelmeier 1937, Wheeler 1937, Hafstad-Teller 1938 (alpha-particle clusters, constant energy per alpha-alpha contact; `2026-12-04-tetra-fold-magic-shell-PREREGISTRATION.md`, `2026-07-11-gap1-max-contact-a5plus.md`), Cook and Dallacasa FCC oscillator layers (4, 16, 40, 80, ...), Elhatisari et al. 2016 (alpha-like ground states as integer multiples of E(4He); PR 12225 review). Papers 1602.04539 and 1812.10928 are not in `library/`; no full text was read here. Corpus rules for placement: production fills sites by Euclidean shells about the tetrahedral hole (1/2,1/2,1/2), most contacts first inside a shell (`build_fcc_shell_ordering`, owner card 2026-12-04); the layer fold F1 is the superseded alternative; the max-contact principle is stated in `gap1-max-contact`.

## Rules compared (all on the FCC lattice {x+y+z even}, contact = squared distance 2)

- P0 production radial. P1 layer fold F1 (superseded, comparison).
- G1 site greedy: next site = most contacts to the placed set; ties nearest the hole, then lexicographic. Uses only the corpus max-contact principle; knows nothing about alpha clusters.
- G2 tetrahedron greedy: add whole unit tetrahedra, vertex-disjoint from the placed ones, maximising new contacts, ties nearest the hole. This ASSUMES alpha = unit tetrahedron as the placement unit. Leftover sites (A not a multiple of 4) by G1.
Classification rule fixed now: a rule is canonical only if every ingredient is a stated corpus rule. G1 qualifies as a rule; G2 does not unless G1 reproduces its disjoint-tetrahedron counts (then alpha clusters are emergent and G2 is a relabelling).

## Predictions

- S1 P0 reproduces 1, 1, 2, 3 maximum disjoint tetrahedra at A = 8, 12, 16, 20.
- S2 G1 reaches floor(A/4) at A = 8, 12, 16, 20. (I expect this to FAIL at one or more.)
- S3 G2 reaches floor(A/4) for every A = 4k up to 40 (true by construction; reported only).
- S4 The 4He complex is identical under all rules, so the 4He error cannot change by placement (to 1e-20).
- S5 Under G2, |excess| of D(n alpha) at 16O and 20Ne falls but stays above 5 MeV at one of them.
- S6 Whole-table mean |relative binding error| under G2 changes by no more than +0.5 percentage point (P0 baseline recomputed with the same probe code). Whole 2542-nucleus scoring is the aim; if it is too slow at the working precision, score all A <= 60 plus every fifth A, and say so.

## Verdict bars

- Canonical placement found: a canonical rule meets S2-type counts at A = 8..40 (N = Z) AND S6. Otherwise the result is negative, scope (a): a placement that reaches the counts exists only by assuming the alpha unit.
- Nothing is wired. A positive result would be a Conditional-row proposal needing an owner call.
