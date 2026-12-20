# Round-trip blind audit, pass 12 (2026-12-19)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 11](2026-12-19-roundtrip-blind-audit-pass11.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 30 --offset 210` (population 849, sampler
with the PR #16054 fixes), minus the 227 labels audited in passes 1 to 11: the
first **20** of 29 (P01 to P20). Cumulative: 247 of 849. Packet contexts for P06
and P13 were cut off by the sampler's length limit; statements and proofs were
complete.

Legs C and D were told the photon ruling (fourth term σ₀σ₁⁻¹) and to flag
convention-C Markov parameters. Both screens came back clean: P01 and P05 write
the photon with σ₀σ₁⁻¹, and every pinned Markov parameter is z = q³/(q²+1)
(P02, P11, P15, P19; P19's identity z̄ = z − h holds only under convention D).

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 18 | all others |
| A | 1 | P04 |
| T | 1 | P14 |
| W | 0 | — |

No `sorry`, `axiom`, `native_decide` or `decide` in any packet.

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | prop:gamma-gamma-two-nucleon-tower-vertex | G | Mostly definitional around one Ocneanu factorisation; narrative writhe argument valid in the braid group algebra, not the Hecke algebra; counts binom(N+1,2) component pairs (agent). |
| P02 | prop:toffoli-transfer-matrix | G | Mixed and nn cases asserted (nn recomputed, correct); z unpinned in items 1–2 (agent). |
| P03 | prop:spectral-sequence-collapse | G | E∞^{0,0} = Z(A) needs a vanishing and finite dimension not stated; HH⁰(A,M) conflated with Z(A) (agent). |
| P04 | prop:electron-period-base | A | Statement `T.a 2 = T.tau * T.a 1 − T.m_e` is the structure field `recurrence` at n = 0 with `base0` substituted (verified). The `.md` says m_e "enters the higher periods through the recurrence rather than as a" prefactor; the recurrence is linear, so m_e can be factored out (agent). |
| P05 | prop:photon-pair-cubic | G | Conjunct 2 repeats its hypothesis `c·c′ = 1`; the cubic half is real (agent). |
| P06 | prop:fcc-gamow-teller-selection | G | Belt closure list [2, 8, 20, 28, 50, 82, 126, 184] comes from the rule N(N+1) > 6, which reproduces the observed magic numbers (verified): needs a derivation of the rule or a "selected" label under the no-fitting rule. Hard-coded nucleus cases and Mayer–Jensen factors 1/48, 1/12, 1/32, 1/100; `natDist` needs truncated subtraction stated (agent). |
| P07 | thm:gluing-certification-mechanical-reach | G | Edge equations only: no cusp equations and no Im > 0, so the hyperbolic structure and volume are not certified; per-knot certificates not shown; timings in the statement (agent). |
| P08 | prop:horizon-conformal-invariance | G | Conjunct 2 follows from conjunct 1 by rewriting; conjunct 4 is unrelated (agent). |
| P09 | prop:quantum-gauge-group-maximal-torus | G | Sound (agent). |
| P10 | thm:qu-to-qou | G | Grab-bag with free d and χ; termination is the strict-decrease hypothesis restated (agent). |
| P11 | prop:q-game-of-life | G | Proves σᵢ invertible and non-unitary, not Toff_q; gate product does not implement Conway's rule; ħ_q, η_q, ⊕_q undefined in the statement (agent). |
| P12 | prop:exterior-square-borromean | G | Lean is a genuine Λ² decomposition on Fin 10. The narrative proof carries a "Borromean interpretation" corollary tying 45 = binom(10,2) to the α_EM formula (verified); this is interpretation inside a proof, and its "each pair forms a Borromean cycle" contradicts the Borromean rings being pairwise unlinked (agent). |
| P13 | thm:all-orders-saddle-and-knot-cut-separation | G | 8-entry ω-coefficient table and hand-entered volume brackets; framework over ℚ while 4₁ coefficients involve π and √3; coefficients supported by a high-precision fit (agent). |
| P14 | prop:content-keyed-interface-refuted | T | From `content t = content s`, `0 < B (content t)` and `B (content s) ≤ 0` derives `False` by `rw; linarith` (verified). A valid but one-line no-go; the measured deuteron and ¹S₀ values sit in the `.md` statement without ≈ (verified) and are the premise pattern, not a formal input. |
| P15 | prop:markov-quotient-frobenius-self-duality | G | Rests on y_λ = 0 for three or more rows, asserted without citation (it is `ocneanuWeight_conventionD_eq_zero_of_three_rows`) (agent). |
| P16 | lem:bring-map-euler-characteristic | G | Element orders and generation of S₅ asserted (agent). |
| P17 | prop:vacuum-state | G | Conjunct 1 projects field `counit_unit`; uses r∘ℓ = id silently (agent). |
| P18 | thm:pontryagin-dual-coxeter-character | G | Clean (agent). |
| P19 | prop:interface-knot-markov-z | G | Interface census and braid words are inputs (agent). |
| P20 | prop:coxeter-parabolic-transversal | G | Inner quantifier repeats hypotheses (agent). |

## 4. Owner decisions surfaced

1. **P04**: the electron period statement is a field projection; relabel as a definition consequence or derive.
2. **P06**: the magic-number rule N(N+1) > 6 reproduces the observed list; derive it or label it selected.
3. **P12**: move the α_EM "Borromean interpretation" out of the proof into a remark, and fix the pairwise-linking wording.
4. **P07**: the certification statement should name what is not certified (cusp equations, positivity of imaginary parts).
5. **P14**: use ≈ and cite uncertainties for the measured values in the statement.
