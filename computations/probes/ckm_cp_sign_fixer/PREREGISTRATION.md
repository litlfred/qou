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

## Addendum 2 (2026-12-19, before any Lean for it): the signs of A and B on Bring's Clebsches

Question (coordinator, 04:39Z): compute the signs of `A = c^u₁₂ y^d₂₃ − c^u₂₃ y^d₁₂` and
`B = y^d₁₂ y^d₂₃ − r² c^u₁₂ c^u₂₃` on Bring's Clebsches, exactly.

What "Bring's Clebsches" are. The corpus does not define them numerically. The blocks fix only:
`H^{1,0}(Bring) = [2,1,1,1]` as an `S₅`-module, the four `C₅` eigenlines of charges `1..4`, three
generation lines `2d, 3d, 4d` and the coupling line `d`, with each sector's generator a spurion on
the coupling line (`conj:ckm-three-plus-one-lines`). Reading adopted here, stated as a choice: a
hop is the matrix entry `⟨e_i, C(e_d) e_j⟩` of an `A₅`-equivariant map `C : W → End W`, in a
unitary `C₅` eigenbasis, the same `C` in both sectors.

Steps, in order.
1. Character arithmetic (literature: the `A₅` tensor product `4 ⊗ 4 = 1 + 3 + 3' + 4 + 5`,
   e.g. ding-king-liu2019-a5-modular): the multiplicity of `4` in `4 ⊗ 4` is 1, so `C` is unique up
   to a scalar; for `S₅` and `W = [2,1,1,1]` the multiplicity of `W` in `W ⊗ W` is 0.
2. `C` is Bring's own cubic `Σ x_k³` (the canonical model `Σx = Σx² = Σx³ = 0`). In the `C₅`
   Fourier basis `e_q(k) = ω^{qk}` the componentwise product is `e_a ∘ e_b = e_{a+b}`, so every
   allowed hop has the same coefficient.
3. Consequence for the plaquette: up and down Clebsches are proportional, `c^u = λ y^d`, and
   `|y^d₁₂| = |y^d₂₃|`.

Prediction, recorded before the Lean: `A = 0` exactly, and the plaquette at the premise hops with
`c^u = λ y^d` carries the factor `y^d₁₂² − y^d₂₃²`, so it vanishes identically on Bring's Clebsches.
Then `J_CKM = 0` for every `r` and `φ`, and `κ` is not defined: the premises plus Bring's unique
`A₅` Clebsch give no CP violation.

Decision rule. If the Lean confirms steps 1–3 and the factorisation, report a negative: the
signs of `A` and `B` are `A = 0`, `B > 0`, and CP violation needs a second ingredient (a different
Clebsch or coupling line per sector). If any step fails, report which, and the signs that follow.

Disclosure: before writing this addendum I ran one sympy expansion of the plaquette with
`c^u = λ y^d` (scratch, not committed) and saw the factor `(y₁₂ − y₂₃)(y₁₂ + y₂₃)`. Steps 1–2 were
not computed before this text.

## Addendum 3 (2026-12-19, before the Lean for it): what could break the equal hops

Question (coordinator, 04:48Z): does anything the corpus already distinguishes between the up and
down sectors break the equal-hop symmetry, and what is the second ingredient?

Candidates.
- U1 hypercharge (`s_u = 4`, `s_d = −2` in `heavy-quark-pendleton-ross-georgi-jarlskog`);
- U2 the weak-doublet weight line `K = q^{±1}` (`quark-word-mass-determinant`: up and down share
  the generation word and differ only by this weight);
- U3 Higgs versus conjugate Higgs (spurion charge `d` versus `−d`);
- U4 the coupling's `A₅` representation differing between sectors. The charge-`d` part of `W ⊗ W`
  is three-dimensional: the `4` (Bring's cubic), the `5` (rest of `Sym² W`) and one of `3, 3'`
  (`Λ² W`). Literature: in modular `A₅` flavour models the Yukawas are modular-form multiplets, and
  the representation they carry depends on the weight (novichkov-penedo-petcov-titov2019-modular-a5,
  feruglio2017-modular-neutrinos), so different weights in the two sectors give different
  representations.

Test. U1–U3 are generation-blind sector scalars, so they keep `c^u ∝ y^d` and `J = 0` by
`plaquette_zero_on_bring_clebsches`. For U4, compute the hop pair `(hop₁₂, hop₂₃)` of each
representation in the `C₅` basis, then `A` for a mixed coupling `4 + t·5` in each sector.

Prediction. Hop pairs `4: (1, 1)`, `5: (2, −1)`, `3/3': (0, 1)`. For `4 + t·5` the pair is
`(1 + 2t, 1 − t)`, and `A ∝ 3 (t_u − t_d)`: the equal-hop symmetry breaks exactly when the two
sectors carry different `5`-content. Decision rule: confirm in Lean (exact factor and a non-zero
integer witness for `4` versus `5`), or report which step fails.

Disclosure: before this text I ran a 40-digit mpmath check of the `4` and `5` projections
(scratch) that gave `(1,1,1)/3` and `(2,−1,−1)/3`. The `A` factor and the plaquette witness were
not computed.

## Addendum 4 (2026-12-19, before the probe and the Lean): modular weights on Bring (scope a)

Question (coordinator, 04:58Z): could the corpus's modular structure on Bring give the up and down
sectors different modular weights, and if so what 5-content difference would follow? Scope (a):
no new premise, only narrowing.

Corpus read. No block assigns a modular weight or level to any quark field. The only modular
structure is the uniformisation `Bring = compactification of H / H₄(5)`, the level-5 congruence
subgroup of the Hecke group `H₄ = (2, 4, ∞)`, normal of index 120 (`brings-realisations`,
\cite{kattan2024}). Feruglio's `Γ₅ ≅ A₅` lives on `X(5)` (genus 0, 12 cusps), a different curve.

Test. Compute the `A₅`-content of the weight-2 forms `M₂ = S₂ ⊕ E₂` and of the weight-4 cusp
forms `S₄` of `H₄(5)` by the holomorphic Lefschetz formula on `L_k = K^k(D)^{k−1}` (D = the 24
cusps). Fixed-point data: a 5-cycle fixes 4 cusps with tangent characters `ζ, ζ², ζ³, ζ⁴`; a
transposition fixes 6 edge midpoints (`−1`); a 4-cycle fixes 2 vertices (`i`, `−i`); a double
transposition fixes 2 vertices (`−1`); elements of order 3 and 6 fix nothing. Calibrate against
`S₂ = H^{1,0} = W`. Literature: Chevalley–Weil for modular forms (candelori2018-chevalley-weil).

Prediction (I worked these by hand before writing this text, so this is a record, not a blind
call): `S₂ = 4`; `M₂ = 1 + 2·3 + 2·3' + 4 + 2·5`; `S₄ = 3 + 3' + 3·4 + 3·5`. So a `5` is available
at weight 2 (Eisenstein part) and weight 4 (cusp part). The `5`-content `t` of a coupling built
from such forms is a ratio of form values at the modulus, which no symmetry fixes. Decision rule:
if the probe confirms the decompositions, report "permitted, not fixed": the modular structure
allows `t_u ≠ t_d` but the corpus assigns no weights and `t` is not determined.
