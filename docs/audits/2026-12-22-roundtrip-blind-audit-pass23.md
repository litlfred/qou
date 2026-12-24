# Round-trip blind audit, pass 23 (2026-12-22)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 22](2026-12-22-roundtrip-blind-audit-pass22.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Fixes in §4 are owner
decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 60 --offset 520`, minus the labels audited
in passes 1 to 22: the first **20** fresh packets. Population 881.
Cumulative: 465 of 881 audited.

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 6 | P01, P02, P05, P10, P13, P20 |
| A | 2 | P08, P12 |
| T | 3 | P09, P16, P17 |
| W | 9 | P03, P04, P06, P07, P11, P14, P15, P18, P19 |

## 3. Findings

"verified" = checked by hand in this session; "agent" = one blind leg's report.

| # | Label | B | Finding |
|---|---|---|---|
| P01 | prop:quantum-weyl-colour-swap | G | Item 1 holds for one Jimbo Ř convention only, which is unstated; items 1–2 are proved by "check all 27 coordinates" with no identity written out (agent). |
| P02 | prop:q-casimir-from-dilatation | G | The q-Laplacian Δ_q is not defined in the statement (agent). |
| P03 | prop:nonet-annular-singlet-and-borromean-discharge | W | **Wrong matrix (verified, sympy):** the proof's (q + q⁻¹)ρ(σ₂) fails the Hecke relation and the braid relation with the displayed ρ(σ₁); the displayed J₂ has the wrong sign in its (1,2) entry (σ₁² gives +(q − q⁻¹)). The conclusion J₂J₃ = I survives (agent). **Terminology (verified):** E₈ = 3I − E₁ is called "traceless" although tr E₈ = 6, and E₁, E₈ are called idempotents although E² = 3E. |
| P04 | prop:categorical-dirac-operator-exists | W | The existence is met by filling the structure fields with the inputs (agent); same pattern as the scoped `*-exists` results. |
| P05 | cor:habiro-expansion-atomic | G | Step 1 (integrality) is asserted (agent). |
| P06 | thm:weinberg-rg-and-strange-meson-channel | W | **Terminology (verified):** G_q(x, y) = x + y − xy is the multiplicative formal group (1 − (1 − x)(1 − y)), not the additive one. Arithmetic 123, −19, 218, 66 checks (agent). |
| P07 | prop:cup-eigenspace-vacuum-algebra | W | Item 2 assumes b regular, item 3 uses b⁻¹ (agent). Noetherianity called a "growth condition" (agent). |
| P08 | prop:corrected-markov-trace | A | The Markov hypothesis is stated for exactly the instance the conclusion needs (agent). |
| P09 | prop:ideal-tetrahedron-relabelling-invariance | T | Conventions of D(z) and the ordering are not stated (agent). |
| P10 | prop:knot-eigenbasis-complete | G | "H_n(R, q) is semisimple" needs R a field with q not a root of unity (agent). |
| P11 | prop:heavy-quark-pendleton-ross-georgi-jarlskog | W | **Wrong count (verified):** Λ⁴K⁵ ≅ 5̄ is five-dimensional, d^c (3) ⊕ L (2), but is described as three down-quark lines and one charged-lepton line. Several conjuncts are trivial identities (agent). |
| P12 | prop:vertex-operator-tower-graph | A | **False remark (verified, with Jones–Wenzl weights y_μ = [μ₁ − μ₂ + 1]/[2]ⁿ):** the n ≥ 2 defect b((q + q⁻¹)y_{μ+}/y_μ − (z + q⁻¹))/N vanishes whenever μ₁ − μ₂ = 1 (z + q⁻¹ = [3]/[2]), e.g. at (2,1), not "only at the level-one vertex". Units y_μ and non-zero-divisor d_μ are unstated (agent). |
| P13 | prop:jonquiere-cyclotomic-tate-rationality | G | ζ_K should be fixed as e^{2πi/K} (agent). |
| P14 | cor:vacuum-ring | W | No flags of substance. |
| P15 | prop:reeb-pn-magnitude-criticality | W | "det D = 1" depends on a parity and is not needed (agent). |
| P16 | lem:tower-pair-equality-fixed-level | T | The conclusion is the distributive law over a hypothesis that already factors each term (agent, legs A, B, C). |
| P17 | prop:strangelet-crossing-energy | T | "Not a topological invariant of the closure" overstates: the writhe of a minimal braid is a link invariant (Jones conjecture, proved) (agent). |
| P18 | prop:confinement-level-exists | W | Depends on the braid representative; the filtration is all of A, so membership is vacuous (agent). "T_w e_λ is a multiple of e_λ" is false as worded (agent). |
| P19 | prop:higgs-chiral-difference | W | The first conjunct restates `hinv` (agent); item 2's factor is q^k − q^{-k}, not q − q⁻¹ (agent). |
| P20 | prop:markov-trace-recursive-reducer | G | The output is said to lie in ℚ(q) but depends on z (agent). |

## 4. Owner decisions surfaced

1. **P03**: correct ρ(σ₂) and J₂ in the proof; "traceless complement" →
   "complementary quasi-idempotent".
2. **P06**: "additive formal-group glide" → "multiplicative".
3. **P11**: the 5̄ is three down-quark lines and two lepton-doublet lines.
4. **P12**: the defect vanishes on every two-row vertex with μ₁ − μ₂ = 1.
5. **P04, P16, P18, P19**: tautological or field-carried; candidates for the
   same hand check and marking.
