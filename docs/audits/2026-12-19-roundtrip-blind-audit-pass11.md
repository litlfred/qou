# Round-trip blind audit, pass 11 (2026-12-19)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 10](2026-12-19-roundtrip-blind-audit-pass10.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Restatements, kind changes
and disclosures in §4 are owner decisions.

## 1. Sample

The remaining 20 unaudited blocks of the offset-150 and offset-180 draws
(`scripts/roundtrip-blind-sample.py`, population 849, sampler with the PR #16054
fixes), minus the 207 labels audited in passes 1 to 10. Cumulative: 227 of 849.
The packet contexts for P13 and P17 were cut off by the sampler's length limit;
their statements and proofs were complete.

Legs C and D were told the photon ruling (fourth term σ₀σ₁⁻¹) and to flag
convention-C Markov parameters. Both screens came back clean: no item uses the
photon element (P01's σ₀σ₁σ₀σ₁ is a counterexample braid), and every Markov
parameter is z = q³/(q²+1). No measured value appears inside a proof.

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 16 | all others |
| A | 1 | P04 |
| T | 2 | P09, P19 |
| W | 1 | P10 |

No `sorry`, `axiom`, `native_decide` or `decide` in any packet.

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | lem:tmli-constituent-composite-agreement | G | The `peel` field assumes multiplicativity, so the theorem is induction on it; `.md` never names z or the order of "the difference" (agent). |
| P02 | lem:pair-skein-mass-formula | G | The pair crossing element is written as a sum of two crossings, a modelling choice (agent). |
| P03 | prop:jet-sw-tau-decomposition | G | Structure fields plus linearity; `twoPiI` is a free complex number never tied to 2πi; hypothesis 2 is the conclusion degree by degree; residue step needs all poles in E (agent). |
| P04 | prop:brane-tower-q-laplacian-decay | A | Class field `remainder_le_geom` already states \|T_ρ − ħ_q²δ₁ρ\| ≤ Σ_k ħ_q⁴‖ρ‖ r^{k+1}; the proof only sums the geometric series (verified). The decay bound is assumed, not derived. |
| P05 | thm:denominator-free-commring-formulations | G | Contains `rfl` conjuncts and a Koide "Sym = Mixed" conjunct that is 4 = 4 by definition (agent); Φ^even series written as an exact equality but is a four-term truncation; cumulant integers not re-checked (agent). |
| P06 | prop:component-chirality-gluing | G | Narrative item 4 uses objects never introduced and closes by naming Lean declarations (agent). |
| P07 | lem:qou-exists-axiom-1 | G | Clean (agent). |
| P08 | cor:braid-rest-energy | G | Conditional on class `BraidBoostInertialEquivalence`, which assumes inertial = holonomy mass; c_q undefined in the `.md` and the result needs c_q = 1/(q − 1) (agent). |
| P09 | prop:qou-is-ccc | T | Restates Mathlib's `QuotientAddGroup.eq`, `eq_zero_iff` and invariance of N under g (verified). Nothing about cartesian closure is proved; the label overclaims. |
| P10 | prop:categorical-neutron-unique | W | Lemma `generators_conjugate_distinct` covers a conjunct that is the braid relation re-associated plus L₁ ≠ L₂; context class `CategoricalNeutron` unused (agent). |
| P11 | prop:type-b-folding-half-twist | G | Narrative uses σ² = (q−1)σ + q, a different Hecke normalisation from (σ − q)(σ + q⁻¹) = 0; ties to "stable matter" through a conjecture with no banner (agent). |
| P12 | prop:laurent-bounded-window | G | Degree bound but no coefficient bound, so the finite-state step needs more; item 2's q = 1 unboundedness can fail by cancellation; predicates need a satisfiability check (agent). |
| P13 | prop:transcription-naturality-tannakian-comparison | G | Two of five conjuncts by `rfl`; model witness is the unit Hopf object; parts (2) and (4) of the narrative are sketched (agent). |
| P14 | prop:hyperbolic-knot-shape-fields | G | Shows one of the 11 edge equations; triangulation data from SnapPy (agent). |
| P15 | prop:hecke-1d-irrep-closed-form-character | G | Context carries class `BorromeanQuark` whose `pairwise_unlinked` field is satisfiable by zero, unused here; banner "conditional on" points at a definition (agent). |
| P16 | lem:nsi-q-deformed-kernel | G | Kernel identification (K) is assumed; narrative says the computation is not done; sign claim fails for q < 0 (agent). |
| P17 | prop:borromean-markov-trace-closed-form | G | Narrative remark says the Wenzl-bridge (Ocneanu) normalisation "has non-zero weights on all three partitions" (verified). Under convention D the Ocneanu weight of every three-row shape vanishes (`ocneanuWeight_conventionD_eq_zero_of_three_rows`), so the remark is either convention-C residue or needs its convention named. Main computation correct (agent, recomputed by hand and with sympy). |
| P18 | prop:torus-knot-seifert-alexander | G | Determinant of a triangular matrix; nothing ties that matrix to the Alexander continuant (agent). |
| P19 | lem:skein-mass-from-linking | T | Hypotheses `hT` (decomposition) and `hV` (mass(K_i) = Vol_K i / ħ_q²) carry everything; the proof is `map_add`, `map_smul`, `map_sum` (verified). `Vol_K` is free. |
| P20 | prop:q-exponential-taylor | G | Uses asymmetric [n]_q while P15/P16 use the symmetric one; two parts use unrelated q (agent). |

## 4. Owner decisions surfaced

1. **P04**: the decay bound is a class field; prove it or relabel the block as conditional.
2. **P09**: label `prop:qou-is-ccc` claims cartesian closure; the Lean proves quotient-group facts.
3. **P19**: the mass-from-volume law is a hypothesis; relabel as conditional or derive it.
4. **P17**: name the convention in the Ocneanu remark, or correct it to y₍₁³₎ = 0 under convention D.
5. **P10**: the "conjugate distinct" lemma name promises more than it proves.
