# Round-trip blind audit, pass 17 (2026-12-20)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 16](2026-12-20-roundtrip-blind-audit-pass16.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 24 --offset 310` (population 849), minus the
labels audited in passes 1 to 16: the first **20** fresh packets (P01 to P20).
Cumulative: 345 of 849.

Packet defects (sampler, not block): leg A found undefined names in 13 packets
(P02, P03, P05, P06, P08, P09, P11, P12, P13, P14, P15, P17, P20); P02's and
P06's contexts are cut off.

Legs C and D were told the photon ruling (fourth term σ₀σ₁⁻¹) and to flag
convention-C Markov parameters. No item uses the photon element. Every pinned
Markov parameter (P03, P15, P18) is z = q³/(q²+1). No measured value is a
premise of a statement; P06's mass inequality takes its threshold as a
hypothesis (see §3).

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 14 | all others |
| A | 2 | P06, P16 |
| T | 1 | P07 |
| W | 3 | P03, P05, P18 |

No `sorry`, `axiom` or explicit `Classical` in the proof terms shown. `decide`
appears inside P08's statement; its seven cited lemmas are not shown. P15 closes
with `grind` and its hypothesis `ht` is not visibly used.

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | prop:crystal-r-matrix-sub-lemma | G | "Boundary generator", the block and the LR decomposition are undefined; β₁, β₂ unused; "over any field" with a pole at q = 0 (agent). |
| P02 | prop:bring-harmonic-types | G | The 19 subgroup classes, index sums and S₅ characters check (agent, legs C and D). Items 2 to 4 cite tables the block does not display; H⁰(B, K) ≅ [2,1³] is asserted (agent). |
| P03 | prop:categorical-neutron-exists | W | The Lean statement never mentions `CategoricalNeutron`: it is the Borromean normal-form lemma (agent). H₃ rank 5, the six channels and q* ≈ 1.554751 ∈ (31/20, 311/200) check (agent, legs C and D). LP-stability is not defined in the block (agent). |
| P04 | prop:markov-trace-antipode-polynomial-symmetry | G | Correct (agent). Leg D notes that an anti-reciprocal numerator would force a proton trace to vanish at q = 1; worth checking against the production proton trace (agent). |
| P05 | prop:quantum-universe-exists | W | Existence is witnessed by `TrivialWitness`: R-Mod with A = R and Ω¹ = 0 (agent). "Over every commutative ring" includes the zero ring; the axioms are not stated in the block (agent). |
| P06 | thm:borromean-pure-braid-uniqueness-and-neutron-orientation | A | **Typo (verified by sympy):** with B_t(σ₀) = [[−t, 1], [0, 1]], B_t(σ₁) = [[1, 0], [t, −t]], the trace of U = B_t(σ₀σ₁⁻¹) is 1 − t − t⁻¹, not 2 − t − t⁻¹. The stated (τ − 2)(τ + 1)² = −(t − 1)⁴(t² + t + 1)t⁻³ holds only with the corrected τ; with the printed τ it would be −(t² + 1)(t² − 3t + 1)²t⁻³. The conclusion is right. The mass inequalities follow by `linarith` from the threshold hypothesis (3(m_n − m_p) > 3m_e gives m_n − m_p > m_e); `hme` is unused (agent). Word counts, the 16 length-6 zero-linking words and P = −q⁶t check (agent, leg D). Item 1 reads as a Lean transcript; g is undefined in item 2 (agent). |
| P07 | prop:rho-k-h3a-refinement | T | The class field `consistent` rearranged by `eq_div_iff` (agent). Called "division-free" yet the conclusion divides by \|tr_M\| and needs an order (agent). |
| P08 | prop:bring-orbifold-signatures | G | The seven signatures, the 7×7 block (det −1) and the recovery formulas check (agent, leg D). (g, c) undefined in (ii); "checked for each of the 19 classes" is not shown (agent). |
| P09 | prop:brunnian-property-of-borromean | G | The proof shows only that each two-component sublink is trivial (verified). A Brunnian link must also be non-trivial; the narrative cites μ₁₂₃ = ±1 but the proof does not use it (verified). |
| P10 | prop:weak-equiv-invariance | G | Rests on the cosimplicial crossed-groupoid conjecture with hypothesis (C) assumed; descent compatibility is attributed first to the vacuum-state construction, then to hypothesis (H); the zigzag plays no part in the conclusion (agent). |
| P11 | prop:beta-decay-transfer-matrix | G | T₃,₅ named as the cause plays no part in the matrix computation; "every beta transition in every nucleus" and the "unique convention" are not proved (agent). |
| P12 | thm:cell-expansion-exhaustive | G | Möbius inversion; "clusters" must mean all finite subsets (agent). |
| P13 | prop:faddeev-kashaev-pentagon-quantum-plane | G | The pentagon checks to degree 7 (agent, leg D). The infinite products are not set up in a completed non-commutative algebra (agent). |
| P14 | prop:quantum-characteristic-classes-exists | G | Constant vs sheaf coefficients unclear (agent). |
| P15 | prop:h3-markov-wenzl-weights | G | **Contradiction (verified):** the block says its trace "is not the full-Hecke Ocneanu trace consumed by the mass/binding pipeline", but its weights y₍₃₎ = [4]/[2]³, y₍₂,₁₎ = 1/[2]², y₍₁³₎ = 0 give tr(σ) = q³/(q²+1), the same z that P18 calls the pipeline's sl₂ point and P03 pins. On H₃ a Markov trace is fixed by z, so the two traces agree there. The Jones-normalised premise already fixes z, which the proof concedes (agent). |
| P16 | prop:shell-schur-weyl-self-duality | A | The fixed-vector part rests on the hypothesis `_hcited` that the hash permutes the basis (agent). A_magic undefined (agent). |
| P17 | prop:knot-operator-lp-selection | G | Weak duality and complementary slackness are standard (agent). The remark "when G is non-degenerate, G⁺ = G⁻¹" never applies on H₃ at z = q³/(q²+1): the Gram form there has a one-dimensional radical (verified in passes 14 and 15). The LP and the Moore–Penrose inverse need an ordered field, not a generic-q ring; zero reduced cost is necessary, not sufficient, for entry (agent). |
| P18 | prop:wedderburn-weight-canonical | W | Every conjunct is trivial apart from the vanishing at content −2, which comes from a cited lemma; ocneanuFactor(q, −2) = 0 checks (agent). The boxed identity is definitional; the "dropped Wenzl-bridge" remark is construction history inside the statement (agent). |
| P19 | prop:cyclotomic-strand-doubling | G | Correct (agent). |
| P20 | prop:chirality-pullback | G | Correct; empty cover of ⊥ (agent). |

## 4. Owner decisions surfaced

1. **P06**: correct the trace to Tr U = 1 − t − t⁻¹ (the conclusion is
   unchanged).
2. **P15**: drop or restate the "not the Ocneanu trace of the pipeline" note; on
   H₃ it is that trace.
3. **P09**: add non-triviality (μ₁₂₃ ≠ 0) to the Brunnian proof, or call the
   result "every two-component sublink is trivial".
4. **P03, P05**: the Lean names promise more than the statements (no neutron in
   P03; a trivial model in P05). Rename or strengthen.
5. **P17**: drop the G⁺ = G⁻¹ remark or say it never applies at the canonical z.
6. **P07, P18**: tautological or definitional; relabel as definitions or remarks.
