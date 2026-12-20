# Round-trip blind audit, pass 15 (2026-12-20)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 14](2026-12-20-roundtrip-blind-audit-pass14.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 40 --offset 270` (population 849, sampler
with the PR #16054 fixes), minus the 287 labels audited in passes 1 to 14: the
first **20** of 38 (P01 to P20). Cumulative: 307 of 849.

Packet defects (sampler, not block): P02 and P11 have the statement split, its
tail at the start of the proof field; P12's context and P20's statement were cut
off by the length limit; P03 declares `φ`, `hφ` twice; P14's context lacks
`[Module ℂ F]`; P18's context uses `A`, `𝕜`, `E`, `F` undeclared.

Legs C and D were told the photon ruling (fourth term σ₀σ₁⁻¹) and to flag
convention-C Markov parameters. No item uses the photon element. Every pinned
Markov parameter is z = q³/(q²+1) (P10, P13); P13 keeps z free in items 1, 2
and 4, as a locus. No measured value is a proof premise (P07's MeV scale sits
outside the proposition).

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 14 | all others |
| A | 3 | P15, P16, P20 |
| T | 1 | P09 |
| W | 2 | P04, P12 |

No `sorry`, `axiom`, `native_decide`, `decide` or explicit `Classical`. P08's
`symInt` branches on `q = q⁻¹` in a general field (implicit classical
decidability). Several G verdicts rest on cited lemmas the packets do not show
(P01, P05, P11, P13, P19); leg B notes P01 could be read as W.

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | thm:divided-power-corpus-bridges-and-recurrences | G | Five unrelated blocks with no unifying claim (agent). L_k^num, z_k, κ_k and M_n are undefined in the statement; item 3 reports a computation; Z₆ to Z₈ and the cleared Habiro identities check (agent, legs C and D). |
| P02 | prop:cellular-dirac-bridge | G | Complete (agent). |
| P03 | prop:q-syracuse-lift | G | Item 3 names the cycles {0}, {−q⁻²}, {q⁻¹, 1+q⁻¹} (verified). The odd-step fixed point of [2]P = [3]P + 1 is P = −1/([3] − [2]), which is −q⁻² only for the non-symmetric q-integers [n] = 1 + q + … + qⁿ⁻¹ (verified by hand); with the symmetric q-integers used elsewhere in the paper it is not a monomial. The block never says which [n]_q it means, and "domain-stable" and 𝒞_q are undefined in it (agent). Item 3 also excludes the negative integer cycles (−5, −7, −10, …) from lifting, which needs the cited classification (agent). |
| P04 | prop:two-port-transfer-channel-calculus | W | Short ring identities on 2×2 records and a 3×3 row sum, shaped like a network theorem (agent). |
| P05 | thm:complex-skew-cayley-full-ckm-jarlskog | G | N, D, A₁₂, …, J^cl are undefined in the narrative and the key factorisations are asserted (agent). "Im det V = 0 gives θ̄_tree = 0" overclaims: the determinant of such a product is real automatically (agent). |
| P06 | cor:gauge-coupling-uniqueness | G | Uniqueness needs E = R e₊ ⊕ R e₋ free, not stated (agent). |
| P07 | prop:meson-scale-independence | G | The existential is witnessed by 2m: homogeneous ratio constraints never fix a scale (agent). Complete (agent). |
| P08 | prop:q-heat-kernel-peter-weyl | G | Correct only with Jucys–Murphy eigenvalues q^{2c}, a normalisation not stated; "Rep(SU_q(2)) components, equivalently partitions of n" over-identifies, since SU_q(2) reaches only two-row partitions (agent). |
| P09 | prop:categorical-dq-squared | T | The cited `dq_sq` at p = q⁻¹, closed by `simpa` (agent). |
| P10 | prop:skein-polynomial-transfer-matrix | G | "Over any commutative ring" but σ − h/2 needs 2 invertible; d_j should depend on (i, j); the "polynomial" is a rational function (agent). |
| P11 | prop:explicit-central-idempotent | G | Jucys–Murphy diagonal action and semisimplicity asserted without proof or citation; the (2,2) row's "witnesses Vol(4₁) via Li₂^q(ζ₆)" has no support (agent). |
| P12 | thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes | W | Nine blocks: numeric c₄/disc evaluations, slope bookkeeping (`-r < 0 ∧ 0 < r` by `omega`), one sum of squares; the class `ModularCurveJInvariantPinPremise` is unused; "negative" is used over an arbitrary commutative ring; P₄ and the colour spectral curve are undefined (agent). The four j-values and the syzygy check (agent, legs C and D). |
| P13 | prop:gram-matrix-h3-symbolic | G | Determinant factorisation and radical (−q³, q², q², −q, −q, 1) reproduced (verified, same vector as recomputed in pass 14), and the block correctly calls it the q-antisymmetriser. This contradicts the remark in pass 14's P18 (`prop:gram-degeneracy-blocks-connes`), which calls the same null direction "braid-symmetric". The rank and radical clauses sit outside the q ≠ 0 guard in the Lean (agent). |
| P14 | lem:topological-mass-cat-eigenspace | G | The second identity restates its own hypothesis Re(a b̄) = 0; idempotency of τ̂ is not listed among the hypotheses (agent). |
| P15 | lem:volume-from-rigidity | A | n = 2 comes from the instance `RankNaturality n s 1`; B never constrains n (verified). The block is labelled conditional on the rank-naturality conjecture (verified), so the label is honest; the two items are unrelated in the Lean. |
| P16 | thm:hasse-weil-bound | A | ‖αᵢ‖ = q^{1/2} follows from the `IsWeilZeta` fields (verified); the block says "Conditional on the Weil datum" (verified), so the label is honest. Smoothness and genus 4 of Bring's curve (fails in characteristic 2, 3, 5) are not checked in the narrative (agent). |
| P17 | prop:categorical-connection-unique | G | The Lean takes connections to be Leibniz maps with no inhomogeneous term (verified), so 0 is a connection and "affine over derivations" is closure of derivations under subtraction. The statement's "nonempty affine space" and "gauge potential" reading need a connection with an a ⊗ da term, which the Lean and proof do not have (agent, leg C). |
| P18 | lem:descent | G | The step to the section algebras of SU_{q_n}(2) is taken as given; q_n undefined in the statement (agent). |
| P19 | prop:s5-equivariant-torus-knots | G | Pure delegation to two S₅ order lemmas (agent). |
| P20 | prop:two-vortex-channel-algebra | A | Every conjunct follows from the four `TwoVortexChannels` class fields (agent). "Forces the skein relation" overclaims; H₂ is commutative, so "the commutant of σ₁" is everything (agent). |

## 4. Owner decisions surfaced

1. **P13 vs pass-14 P18**: the same H₃ null vector is called the q-antisymmetriser in `prop:gram-matrix-h3-symbolic` and "braid-symmetric" in `prop:gram-degeneracy-blocks-connes`; correct the latter.
2. **P03**: name the q-integer convention; the cycle −q⁻² holds only for the non-symmetric one.
3. **P17**: the Lean's connections have no inhomogeneous term, so the result is trivial; restate it or add the a ⊗ da term.
4. **P20, P12**: relabel as conditional (P20) or split the bundle (P12).
5. **P05**: drop or prove the θ̄_tree consequence.
