# M1: four-strand central elements as a rank-4 cell (preregistration, follow-up)

Committed **before any number is computed**. Date 2026-12-11. Scope (a). Nothing is wired. AME2020 is reported only as a
comparison, and nothing is chosen by its miss. This follows `PREREGISTRATION.md` (C1–C4, all non-positive).

## Setting
Each nucleon is one spin-½ line, the central idempotent P_(2,1) = 1 − p₃ of PR 13472. A set X of nucleons is a TL_{|X|}
system with the normalised Markov trace τ (loop [2]). A central idempotent z of TL_n has τ(z) = mult · [2J+1]/[2]ⁿ.
For a family z(n) of central idempotents, set O(X) = ln τ(z(|X|)). Its four-nucleon cell term is the Möbius cell
`cellTerm O {1,2,3,4}` = O₄ − 4O₃ + 6O₂ − 4O₁ + O₀ (PR 13520, `cellTerm`). The energy is E₀ times that, with
E₀ ln[2]_{q₀} = 2.953 MeV.

## Tests
- **T5, the ground-state (lowest-spin) channel**, matching the ⁴He spin singlet: z_min(n) is spin 0 (n even) or ½
  (n odd), with multiplicity the Catalan-type count (1, 1, 1, 2, 2 for n = 0..4). Prediction, exact from the formula:
  cell = −3 ln 2 − 8 ln[2] + (correction from O₀, O₁) < 0 at every q > 0.
- **T6, the top (Jones–Wenzl) channel** pₙ: τ(pₙ) = [n+1]/[2]ⁿ. Prediction: cell = ln([5][3]⁶/[4]⁴) − 4 ln[2], which
  is −0.117 at q = 1. The sign at q₀ is reported as computed.
- **T7, the q-deformed Casimir:** not run. On non-adjacent subsets of nucleons the iterated coproduct needs a braiding
  (an ordering choice). That would be a modelling choice, so it is listed as open and goes to the owner if pursued.

## Bar
As before: a candidate supplies the rank-4 cell only if its value is positive and of the size of the comparison value.
