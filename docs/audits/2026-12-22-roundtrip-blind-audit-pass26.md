# Round-trip blind audit, pass 26 (2026-12-22)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 25](2026-12-22-roundtrip-blind-audit-pass25.md); method in
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) §1.

This pass **records findings and fixes no block.** Fixes in §4 are owner
decisions.

## 1. Sample

`scripts/roundtrip-blind-sample.py 60 --offset 670`, minus the labels audited
in passes 1 to 25: the first **20** fresh packets. Population 881.
Cumulative: 525 of 881 audited.

## 2. Lean proof class (leg B)

| Class | Count | Blocks |
|---|---|---|
| G | 7 | P02, P04, P05, P07, P14, P15, P19 |
| A | 1 | P09 |
| T | 2 | P12, P13 |
| W | 10 | P01, P03, P06, P08, P10, P11, P16, P17, P18, P20 |

## 3. Findings

"verified" = checked by hand in this session; "agent" = one blind leg's report.

| # | Label | B | Finding |
|---|---|---|---|
| P01 | thm:qou-operator-exhaustion-vs-physics-sm | W | Two conjuncts are hypothesis hxi squared or scaled (agent); T(·) is undefined; the proof cites and does not argue; q³ < (2q − 1)² holds only for 1 < q < 2.618 (agent). |
| P02 | prop:stable-atom-decidable | G | The generic-q hypothesis is only in the commentary; "there is an algorithm" needs computable ring operations (agent). |
| P03 | lem:ccg-crossed-module-structure | W | The crossed-module axioms need the scalars central (agent); conjuncts restate one another (agent). |
| P04 | prop:pawlowski-leitner-basis | G | Ballot identity checks (agent). |
| P05 | prop:p-from-braid-mirror | G | Prose and table disagree on which of P, T word reversal is (agent); z − a = z(q⁻¹) is used without proof (agent). |
| P06 | prop:lepton-continuant-recurrence | W | **Wrong description (verified):** "each additional factor of σ₀² … adds (q − q⁻¹)b_n to the σ₀ coefficient and shifts the identity coefficient by b_n" describes one σ₀ step. Two steps give a_{n+2} − a_n = h b_n and b_{n+2} − b_n = h a_n + h² b_n. **Terminology (verified):** b_{n+1} = h b_n + b_{n−1} is the Fibonacci-polynomial recurrence, not Morgan–Voyce. a₀ is not given in the statement (agent). |
| P07 | lem:feynman-eigenbasis-decomposition | G | Ř commuting with U_q(sl₂) depends on the coproduct convention; Part 2 needs a field (agent). |
| P08 | prop:hoefsmit-is-surreal-construction | W | Φ is not injective across sizes (the empty and one-box tableaux both map to 0) (agent). |
| P09 | thm:su2-emergence | A | N = 2 comes from the assumed RankNaturality instance; "conditional" labelling is confusing (agent). |
| P10 | prop:cottingham-inelastic-breit-darwin | W | Conjuncts are ring identities or rescaled hypotheses (agent). |
| P11 | thm:bstarstar-exact-difference-laws | W | "Kramers parity symmetry" for a swap symmetry is a misuse (agent). |
| P12 | prop:q-beta-c-2-eq-neg-one-structural | T | The two sides are one expression rewritten; infinite product over a bare ring (agent). |
| P13 | prop:interface-band-between-isospin-weights | T | Conclusion is hypotheses hlo, hhi divided by s (agent); a measured deuteron value in the commentary (agent). |
| P14 | lem:surreal-squeeze | G | ε is declared a derivation and used as a field element; ε > 0 infinitesimal is unstated (agent). |
| P15 | prop:q-normal-perpendicular | G | N(T) undefined in the statement; "right angle" needs a definite form (agent). |
| P16 | prop:tetrahedral-simplicial-network-saturation | W | **Wrong identity (verified, sympy):** the proof's [2]²/([3]²[4]) = 1/((q² + 1 + q⁻²)²(q² + q⁻²)) is off by the factor q + q⁻¹ (the left side is [2]_q times the right); any q₀ value quoted from it is off by that factor. **Terminology (verified):** four vertices span a 3-simplex; K₄ is the complete graph, not "the complete 4-simplex". β₁ = 3 is the cycle rank of the 1-skeleton (agent). |
| P17 | thm:qem-cartan-line-projection | W | "W_gen of dimension 15 aligned with (4) ⊕ (3,1) ⊕ (2,2)": those blocks give 1 + 9 + 4 = 14 (agent). |
| P18 | prop:q-dilogarithm-exists | W | Vacuous inhabitation by the zero map, as the commentary says (agent). |
| P19 | prop:figure-eight-branching-rule | G | k ≥ 3 is needed (agent). |
| P20 | prop:fold-level-ladder-scaling | W | T is overloaded in part 3; x is not related to q (agent). |

## 4. Owner decisions surfaced

1. **P06**: describe the σ₀² step correctly; "Morgan–Voyce" → "Fibonacci
   polynomials".
2. **P16**: correct the [2]²/([3]²[4]) identity (and any q₀ value quoted from
   it); "complete 4-simplex K₄" → "complete graph K₄ (a 3-simplex)".
3. **P12, P13, P18**: tautological or vacuous; candidates for the same hand
   check and marking.
