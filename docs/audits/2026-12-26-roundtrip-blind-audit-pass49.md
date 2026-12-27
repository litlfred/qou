# RT-3 blind round-trip audit, pass 49 (bean qou-da6d)

First opened as "pass 23"; renumbered because passes 22–47 had already run
(see [pass 48](2026-12-26-roundtrip-blind-audit-pass48.md)).

Date: 2026-12-26. Epic qou-ncxf. Method as in passes 4–48: four blind legs
(A Lean statement, B Lean proof, C narrative proof, D narrative statement),
each reading only its own packet; findings adjudicated against the real files.
"verified" = checked against the source by the adjudicator; "agent" = blind-leg
finding not re-checked. Findings only; restatements and kind changes are owner
decisions (§4).

## 1. Sample

`scripts/roundtrip-blind-sample.py 22 --offset 0 --unaudited` on a tree that
includes the pass-48 record; first 20 of 22. Second batch of the blocks added
after pass 47 (population 1,099).

## 2. Lean proof classes

G 19, A 0, T 0, W 1. No `sorry`, `axiom`, `native_decide` or `decide`.
Screens: no old σ₀σ₁ photon term (P10, P12 use the chiral vertex σσ⁻¹); no
convention-C Markov parameter.

Adjudicator rejection: leg A read P08 (`prop:uqsl3-colour-ribbon-twist`) as false
for want of `t·ti = 1`. The section has `variable (t ti : R) (ht : t * ti = 1)`
with `include ht`, so the hypothesis is present — false positive.

## 3. Per-block findings

| # | Block | Lean | Finding | Status |
|---|---|---|---|---|
| P01 | prop:gm-primitive-distribution | G | μ₀ undefined in statement; log used without ℚ-coefficients/divided powers | agent |
| P02 | prop:planar-bounds-sharp | G | Proof claims "q² − 1 is not a zero divisor since N ≥ 1", which does not follow; extra optimality claim in statement; "induction gives" formulas (1)–(2) | agent |
| P03 | lem:quadratic-action-pairings | G | Item 6 trivially satisfied by η = 0 | agent |
| P04 | prop:bring-selberg-zeta-formal | G | "Bring's systole" label and Selberg paragraph inside the statement | agent |
| P05 | prop:quantum-skew-howe-duality | W | Existential Φ hides the explicit `skewHowe` used by the proof; semisimplicity (q^{2a} − q^{2b} a unit) assumed unstated | agent |
| P06 | prop:sweedler-frobenius-nakayama | G | Clean | agent |
| P07 | prop:pauli-ladder-vacuum-scalar | G | "Closed antisymmetric state" undefined; particle language in statement | agent |
| P08 | prop:uqsl3-colour-ribbon-twist | G | Narrative proof is a list of Lean names (`braid0_hecke`, `qdim_is_q3`, …) | agent |
| P09 | prop:tableau-birthday-grading | G | First conjunct: `birthdayPart` is concentrated at α = n − 1 for every tableau, so the grading carries no information beyond n and the total | verified |
| P10 | prop:balanced-writhe-neutral-state-low-strands | G | Defines its subject through two conjectures with no banner; generators indexed from σ₁ but item 3 writes σ₀σ₁⁻¹; two of six Lean conjuncts restate hypotheses | agent |
| P11 | prop:tilting-modules-tensor-powers | G | Diagram independence and ∇(b) model asserted; loop value −[2]_q here vs 1 + q⁻² in P18 | agent |
| P12 | prop:photon-stopping-depth | G | "Least number of photon terms" claim not in any numbered item; Σ⌈r/2⌉ = ⌊n²/4⌋ asserted | agent |
| P13 | prop:categorical-connection-exists-braided | G | Clean | agent |
| P14 | prop:quantum-modules-no-symmetry | G | Hexagon equation asserted; universe restriction narrows "any symmetric category" | agent |
| P15 | prop:q-casimir-centre | G | Divides by q − q⁻¹ without a unit hypothesis; U_q(su(2)) over an arbitrary ring | agent |
| P16 | prop:connection-jet-of-coaction | G | Clean | agent |
| P17 | prop:graded-trace-block-sum | G | Near-tautological level regrouping; lev(λ) undefined; one normal form T_w per closed braid is wrong | agent |
| P18 | thm:strands-are-planar | G | Step 5 uses item 1's hypothesis unstated; loop value convention differs from P11 | agent |
| P19 | prop:hecke-groebner-shirshov-basis | G | Uniform claim for all s, t including degenerate cases; "exactly when n ≤ 3" trivial on the small side | agent |
| P20 | prop:sym2-gate-three-dim-object | G | W bound twice; semisimplicity omitted; prose defers the Sym²(ℂ^m ⊗ V) reason to Lean names | agent |

## 4. Owner decisions (none taken here)

1. P09: decide whether the birthday grading is meant to be constant (then say so,
   or retire it) or the definition is wrong.
2. P10: banner the conjectural reading or move it to a remark; fix σ index.
3. P11/P18/P20: fix one loop-value convention.
4. P02, P05, P15: state the unit / non-zero-divisor hypotheses on q.
