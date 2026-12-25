# Round-trip blind audit, pass 22 (2026-12-22)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 21](2026-12-22-roundtrip-blind-audit-pass21.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 60 --offset 470`, minus the labels audited
in passes 1 to 21: the first **20** fresh packets (P01 to P20). Population
881. Cumulative: 445 of 881 audited.

Packet defect (sampler, not block): P11's Lean context starts mid-docstring.

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 8 | P03, P05, P06, P08, P10, P11, P12, P13 |
| A | 3 | P09, P16, P17 |
| T | 4 | P01, P04, P07, P18 |
| W | 5 | P02, P14, P15, P19, P20 |

No `sorry`, `axiom` or `native_decide` in the proof terms shown.

## 3. Findings

"verified" = checked by hand in this session; "agent" = one blind leg's report, not yet checked.

| # | Label | B | Finding |
|---|---|---|---|
| P01 | cor:non-self-intersection | T | The Lean is a generic divergence-comparison lemma over any ordered field; none of the q-deformed kernel context enters it (agent, leg A). The statement introduces E_cat but concludes about 𝔪(ϱ) without relating them (agent, leg D). |
| P02 | cor:spectral-decomposition-qvalue | W | Conjunct 1 holds by the definition of shellFactor; conjunct 2 is a finite genus enumeration (agent). log_q x = ln x / ln q is the base-q logarithm, not a "q-natural logarithm" (verified, terminology). The proof asserts the factorisation of the nuclear word (agent, leg C). |
| P03 | prop:content-genfun-palindromic | G | Correct; "bar-even of second order" is nonstandard wording (agent). |
| P04 | prop:coulomb-strong-ratio-q-rational | T | The displayed identity is tanh(ln q) = (q² − 1)/(q² + 1); "removes any ambiguity" overstates it (agent, legs A, B, D). |
| P05 | prop:haar-modular-automorphism-pivotal | G | The q-convention and coproduct of O_q(SU(2)) are not stated, and they fix the modular automorphism (agent). |
| P06 | prop:colour-braid-commuting-singlet | G | The key claim, that the joint −q⁻¹ eigenspace is the line Rε_q, is asserted in the proof; the normalisation of ε_q is unstated (agent). |
| P07 | prop:q-beta-q-eq-one-shadow-gate | T | The c₃ half restates hypothesis hH3 (hopfJonesAtQOne = −2 by definition) (agent, legs A, B). Step 3's refutation rests on the conjectured c_k recursion without saying so (agent, leg C). |
| P08 | prop:sw-period-residue-sum-circle | G | "Its residue at p is a_{p,1}" needs g holomorphic at p; poles outside the disc are not covered (agent). |
| P09 | prop:mtower-pairing-telescope | A | The trace factorisation N(aE_k b) = N(a)N(E_k b) and E_k(B) ⊂ B are used without being named; the proof is one compressed paragraph (agent). |
| P10 | prop:markov-stabilisation-needs-a-fresh-generator | G | The Lean reduces to the scalar fact z ∉ {q, −q⁻¹} at z = q³/(q² + 1), with no trace property used (agent). "That equation has no solution" should say the identity fails at that z (agent). |
| P11 | prop:convention-d-kills-antisymmetriser | G | The 20-digit value of z(q₀) may be misrounded in the last digit (agent). |
| P12 | prop:hecke-branching-trace-decomposition | G | No flags. |
| P13 | prop:vacuum-monoid | G | Each part of the proof is a one-line sketch (agent). |
| P14 | thm:diophantine-birthday-trajectory | W | **Wrong witness (verified):** the proof shows LiouvilleWith is "not constant on irrationals" using 0, which is rational. A correct witness is √2, which fails LiouvilleWith 3 by Liouville's bound. Conjunct 1 is a tautology (agent). |
| P15 | thm:bring-a4-seesaw-pmns-weinberg-lock | W | Every conjunct is a polynomial identity over any commutative ring; the physics names promise more (agent). |
| P16 | thm:frobenius-codim-universal | A | **Three errors (verified):** (a) the handle element ∑ p_λ/τ(p_λ) has trace ∑ 1 = the number of blocks, not ∑ d_λ; (b) transpose does not send level ℓ to n − 1 − ℓ ((2,2) at n = 4 is self-conjugate at level 1); (c) "τ(C) ≥ 2 for all n ≥ 1" fails at n = 1. **(d) (verified, exact sympy):** at n = 8 the dim_q of (5,1,1,1), (4,4), (4,1⁴), (2⁴) are Laurent polynomials; the claimed residual 1/[2]_q factors do not occur. At the Markov value only (1ⁿ) is dropped, though blocks with three or more rows also have zero weight (agent). |
| P17 | prop:em-coupling-fixed-point | A | The conclusion is the class field b3_normalization multiplied by α; α ≠ 0 is unstated (agent). |
| P18 | prop:aether-massive-regime | T | Elementary AM–GM; "massive, Ising-like phase" depends on the sign convention of the XXZ Hamiltonian (agent). |
| P19 | prop:categorical-proton-exists | W | The name promises a proton object, but the CategoricalProton fields are unused (agent), the same pattern as categorical-neutron-exists (scoped 2026-12-22). |
| P20 | thm:miyazawa-mec-twostage-mb-and-cat6-pion-scales | W | m_p g_A = 4π f_π is called Goldberger–Treiman; the GT relation is g_A m_N = g_πNN f_π (verified, standard). Hypothesis hG is unused (agent). |

## 4. Owner decisions surfaced

1. **P14**: replace the witness 0 by √2 (p = 3).
2. **P16**: correct the handle-element trace, the level pairing, the n ≥ 1
   bound and the n = 8 remark.
3. **P02, P20**: terminology (base-q logarithm; not Goldberger–Treiman).
4. **P19**: scope sentence, as for categorical-neutron-exists.
5. **P01, P04, P07, P17, P18**: tautological or hypothesis-carried; candidates
   for the same hand check and marking as the 2026-12-22 card.
