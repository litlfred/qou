# Round-trip blind audit, pass 5 (2026-12-19)

Bean `qou-da6d` (RT-3, epic `qou-ncxf`). Previous pass:
[pass 4](2026-12-19-roundtrip-blind-audit-pass4.md) (method, legs and classes
are the same; read §1 there).

This pass **records findings and fixes no block.** Every restatement, kind
change or disclosure in §4 is an owner decision.

## 1. Sample

The same 60-packet draw from `scripts/roundtrip-blind-sample.py 60`
(population 849, sha256(label) order), minus the 91 labels audited in passes
1 to 4. Exactly 20 remained (P01 to P20). One label in the draw was skipped as
`decl-not-found`: `prop:huygens-q-geodesic-caustic-and-belt-folding` (a
`lean.ref` defect of the `qou-5d0x` class).

### Packet limitation (sampler defect)

- **P05:** the statement split stopped at the `:=` inside the named argument
  `(F := F)`, so the Lean statement was cut at `Function.Surjective (quot (F`
  and the rest landed in the proof field (verified). The splitter must skip
  `:=` inside parentheses.

## 2. Lean proof class (leg B)

| Class | Blocks |
|---|---|
| G | P01, P08 (thin), P11, P12, P16, P19 |
| A | P06 (`z² = hz + 1`), P07 (`hP2`, `hP3`) |
| T | P04, P05 |
| W | P02, P03, P09, P10, P13, P15, P17, P18 |
| T + A + W | P14 |
| G/W | P20 |

Many of these proofs call lemmas that are not in the packet, so the verdicts
rest on the statement and the visible proof steps.

## 3. Per-block findings

**verified** = checked against the files by this session; **agent** = blind-leg
finding not yet checked by hand.

| # | Label | Lean | Findings |
|---|---|---|---|
| P01 | prop:bond-order-le-three | G | Lean proves at most 3 nonzero pairwise-orthogonal vectors fit in ℝ³; the knot-operator context is unused, and the content sits in the modelling step that channels are orthogonal directions (agent). |
| P02 | cor:descartes-braid-structure | W | 14 conjuncts from unshown lemmas; key step (ρ₃ on the multiplicity space is twisted reduced Burau) asserted without matrices (agent). |
| P03 | prop:bar-t-duality-aether | W | Elementary polynomial facts; "nodes" at z = ±1 where the curve is nonsingular; equation may be a tautology if ι_* is defined by the parametrisation (agent). |
| P04 | prop:schur-weyl-eightfold | T | Unfolds to Mathlib's `Nat.choose_eq_zero_iff`; status prose inside the statement (agent). |
| P05 | prop:bloch-group-quotient-construction | T | Surjectivity and universal property of a quotient hold by construction; `pentagonGenerator` unused (agent). Packet truncated, see §1. |
| P06 | prop:sequential-capture-variance-factor | A | Multiplicativity needs `z² = hz + 1`, the degenerate parameter; one item needs q to be an indeterminate (agent). |
| P07 | prop:charm-lock-coefficient-from-bar-even-mass | A | Physics carried by `hP2`, `hP3`; after substitution the iff is g·g_C = [3]². Narrative item (3) argues in the wrong direction (norm form follows from the per-block equations, not conversely) (agent). |
| P08 | prop:he4-two-row-dominance | G (thin) | Statement is conditional on a recorded numerical block fingerprint (verified). Legs A and C: the two-row share is 1 by construction at z = q³/(q²+1) for any braid, so the "≥ 0.80" claim is degenerate and ⁴He plays no role (agent). |
| P09 | prop:molecular-bond-binding-from-trefoil-insertion | W | Linearity proved by `ring` under the name "bond energy" (agent). |
| P10 | prop:six-canonical-knot-operators | W | Finite table check; no B₃ → S₃ homomorphism is built though the docstring says so; narrative is conditional on a definition that stipulates the result (agent). |
| P11 | prop:cyclotomic-dimension-upper-bound | G | Genuine rank–nullity. Needs K odd and a definition of L_n; "primitive root" wording wrong; one hypothesis unused (agent). |
| P12 | prop:shell-filling-rule | G | Thin wrapper; LP has no x_s ≤ 1 bound and no integrality, so "shell filling" does not follow from the LP as stated (agent). |
| P13 | thm:woronowicz-3d-kostant-quillen-bismut-spinor | W | Structure-field consequences and ring identities under literature names; Λ_{2LC}, D_q^{3D} undefined (agent). |
| P14 | thm:post-landing-sm-class-discharges | T + A + W | Hypothesis `hsub : Etow 9 ≤ 3 * Etow 3` is restated as the conclusion `¬ (3 * Etow 3 < Etow 9)` (verified). Item 1's hypothesis is the Koide relation in disguise; item 3 (zero proton width) assumes the proton is the lightest baryon; five unrelated items bundled (agent). |
| P15 | prop:borromean-decuplet | W | Dimension counts for classical Sym³V identified with the image of the Hecke symmetriser without proof; characteristic-2/3 remark holds only at q = 1 (agent). |
| P16 | prop:weighted-repulsion-global-minimum | G | Certificate-based minimality, identity recomputed by legs C and D. Each of the four geometries still has to be shown to admit a certificate (agent). |
| P17 | prop:bring-trefoil-cinquefoil-channel | W | Four unrelated facts bundled; Gauss-sum part genuine; item (2) shows only that the order-5 action is trivial (agent). |
| P18 | prop:colour-ladder-massive-kenyon-chain | W | Mostly q-field identities under physics names, including `q + q⁻¹ = 2 + (q + q⁻¹ − 2)`; "ordered field" too weak (square roots and tan needed); item 8 needs xy < 1 (agent). |
| P19 | prop:block-rigidity | G | Elementary central-idempotent facts; sound (agent). |
| P20 | prop:cpt-d6-d7-d8-closure | G/W | μ is an arbitrary unit, unconstrained in the statement (verified); with writhe(cpt w) = −writhe w the μ factors cancel, so the normaliser framing adds nothing; content is in the unshown `qcpt_law` (agent). |

Identities recomputed by the blind legs (none found false): P14 trace formula at
z = q³/(q²+1) and the B_r relations, P15 quantum-dimension sum and symmetriser,
P16 one-pair identity, P17 Gauss-sum identity, P18 items 2, 3 and 7.

## 4. Owner decisions raised (not applied)

1. **P14:** the conclusion `¬ (3·E(3) < E(9))` is a hypothesis restated. Drop it
   from the package, or derive it. The bundle of five items is a split candidate.
2. **P08:** the "≥ 0.80" dominance claim appears to hold with share 1 for any
   braid at convention D. If confirmed, restate as that general fact.
3. **W blocks P02, P03, P09, P10, P13, P15, P17, P18:** restate the Lean to the
   `.md`, narrow the `.md` to the Lean, or split bundled statements.
4. **T blocks P04, P05:** cite the Mathlib or by-construction fact as such.
5. **Unstated hypotheses:** P11 (K odd), P12 (x_s ≤ 1, integrality), P18
   (xy < 1, a real-closed field).

## 5. Running total

Passes 1 to 5 have audited **111** of 849 eligible blocks. The next pass needs a
new draw (`scripts/roundtrip-blind-sample.py` with a larger N or an offset past
60), after the P05 splitter fix.
