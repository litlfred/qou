# Preregistration: what fixes the sign of the CKM CP phase on Bring's surface?

Written 2026-12-19 before any Lean for this question was written. No number is fitted; nothing
here reads a measured value.

## Setting

`conj:ckm-hodge-dual-coupling`, stated as `VacuumMirrorCouplingPremise`
(`QOU/StandardModel/CkmCyclicSelectionRuleTexture.lean` §14): the down→up coupling `X` is a
holomorphic map of the rank-two fibre carrying the vacuum algebra onto its orientation reversal.
Then `X = r J`, and the Jarlskog plaquette is odd in `r` (`plaquette_odd_under_orientation_flip`).
PR #15733 proves the deck `q ↦ q⁻¹` cannot see the sign of `r` (`deck_blind_to_orientation`).

Question: which datum of Bring's surface, or of the vacuum algebra, distinguishes `r J` from `-r J`?

## Literature read first

- Dine, Leigh, MacIntire 1992 (hep-th/9205011) and Choi, Kaplan, Nelson 1992 (hep-ph/9205202):
  when CP is a symmetry of the underlying geometry, CP violation is spontaneous; the two
  CP-conjugate vacua are degenerate and the sign of the phase is the choice of vacuum.
- Novichkov, Penedo, Petcov, Titov 2019 (arXiv:1905.11970): with generalised CP acting on the
  modulus as `τ ↦ -τ̄`, CP is violated only by a modulus off the CP-fixed locus, and the two
  conjugate moduli give opposite phases.
- Chen, Fallbacher, Mahanthappa, Ratz, Trautner 2014 (arXiv:1402.0507): `A₅` admits a CP
  transformation with real Clebsch–Gordan coefficients (type ii), so group theory alone does not
  violate CP.

Bring's curve is defined over `ℚ` (its complex conjugation `σ` is an antiholomorphic automorphism
commuting with `S₅`), so it sits on the CP-fixed locus. The literature therefore predicts that no
datum of the curve fixes the absolute sign.

## Candidate fixers and the test

A candidate *fixes* the sign only if it is a proved datum (not a convention) that holds for one
of `X = r J`, `X = -r J` and fails for the other, with every other field of the premise unchanged.

| id | candidate | expected |
|---|---|---|
| F1 | the deck `q ↦ q⁻¹` (time-ordering bit `χ`, N5) | blind (PR #15733) |
| F2 | the `S₅` action (scalars on the multiplicity plane) | blind |
| F3 | positivity and `s ≠ 1` of the deformation parameter | blind (enters through `r²`) |
| F4 | the Hodge star `J` itself (holomorphy, conjugation by `J`) | blind |
| F5 | the real structure `σ` (orientation of Bring, bit `C`) | flips the sign; it is the swap itself |
| F6 | the hypercharge orientation (`prop:hypercharge-sign-is-bring-orientation`) | flips with `σ`; fixes only the relative sign `κ = sign(J_CKM)·sign(Y)` |
| F7 | the sign field `oriented_nonzero : 0 < r·c^u₁₂` of the premise | fixes it, by convention |

Decision rule. If every one of F1–F4 is blind, and the σ-reversed data satisfy every field of the
premise except F7, the result is recorded as: *the absolute sign of the CKM phase is not derived on
Bring's surface; it is the orientation convention F7, of the same kind as bit `C`.* If any of
F1–F4 distinguishes the two, that candidate is the result.

Scope: this is a statement about the premise as stated; it does not test whether the premise
holds, and does not touch the magnitude of the Jarlskog invariant.

## Addendum 2026-12-19 (before the second Lean step): reducing κ

Coordinator follow-on: work toward the value of `κ = sign(J_CKM)·sign(Y)`, or narrow what fixes it.

Planned test, written before any computation:

1. Expand the plaquette of `ckmTwoSectorNumer (i a_u, i c_u) (a_d, c_d)` exactly. Expected: an
   overall factor `D_u D_d` times a polynomial whose lowest-degree (quartic) part factors. Prove the
   exact identity in Lean, with the higher-order remainder written out (no truncation claim
   without a stated remainder).
2. Substitute the premise's hops (`a_u = r c^u₁₂ φ`, `c_u = r c^u₂₃ φ`, `a_d = y^d₁₂ φ`,
   `c_d = y^d₂₃ φ`) and record which data the sign of the quartic part depends on.
3. Record which of those data are orientation-odd. Prediction: exactly one, `sign(r)`, so
   `κ = (sign(r)·sign(Y)) × (orientation-even Clebsch signs)` at leading order. The first factor
   needs a map from isometries of Bring to maps of `τ(V)` (open step 1 of the block). No value is
   chosen for it, and no Clebsch or `r` is fitted.
