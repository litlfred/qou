# RT-3 blind round-trip audit, pass 48 (bean qou-da6d)

Renumbered from "pass 22" (PR #19597): passes 22–47 had already run on
2026-12-22/23 but were not logged in the bean, so the earlier name collided
with `2026-12-22-roundtrip-blind-audit-pass22.md`. The blocks did not overlap:
the draw used `--unaudited`, which skips every label in earlier pass records.

Date: 2026-12-26. Epic qou-ncxf. Method as in passes 4–47: four blind legs
(A Lean statement, B Lean proof, C narrative proof, D narrative statement),
each reading only its own packet; findings adjudicated against the real files.
"verified" = checked against the source by the adjudicator; "agent" = blind-leg
finding not re-checked. Findings only; restatements and kind changes are owner
decisions (§4).

## 1. Sample

Pass 47 completed the then-population of 938. The population is now 1,099,
so this pass draws from the blocks added since:
`scripts/roundtrip-blind-sample.py 24 --offset 0 --unaudited`, first 20.

## 2. Lean proof classes

G 20, A 0, T 0, W 0. No `sorry`, `axiom` or `native_decide` (P19's context has a
`decide +kernel` braid-relation check inside a definition). Most proofs assemble
named lemmas whose bodies are outside the packet, so G is relative to those
lemmas. Screens: no old σ₀σ₁ photon term; no convention-C Markov parameter.

## 3. Per-block findings

| # | Block | Lean | Finding | Status |
|---|---|---|---|---|
| P01 | prop:exceptional-algebras-level-k | G | Proof ends "6 and 30 are invertible because they divide 2(k+2)"; R is only a commutative ring with B^{2(k+2)} = −1, so this needs 2(k+2) to be a unit, which is not a hypothesis. ι introduced and unused; commentary in the statement | verified |
| P02 | prop:uq-sl2-bialgebra | G | Clean; su(2) here vs sl₂ in P17 for the same algebra | agent |
| P03 | prop:chirality-self-pairing-values | G | Closed forms correct (sympy); conjuncts partly restate each other; "the way that was expected" records construction history | agent |
| P04 | prop:two-fibre-functors | G | Nullstellensatz applied without R algebraically closed; extends Deligne from fields to rings, omits End(𝟙) = R | agent |
| P05 | prop:tangent-torsor-lift | G | Overlap domains of the averaging operator sketched | agent |
| P06 | prop:torus-links-not-hyperbolic | G | Vol := 0 for every non-hyperbolic link; disagrees with P16's Vol = v₃·‖·‖ on satellites | agent |
| P07 | thm:fundamental-object-simple | G | Side claims (counterexamples, model descriptions) unproved; "former named choice N68" records history; c_q matrix not written out | agent |
| P08 | prop:twisted-deformation-gluing | G | Hypothesis "the Čech complex … is contractible" read literally kills global sections; must mean the augmented complex; twist-is-1 conjunct is `rfl` by construction | verified |
| P09 | lem:unbranched-genus-one-voltage-abelian-holonomy | G | ∀ n bound constrains nothing; genus-0 base case cites "the same Lean development" | agent |
| P10 | prop:splay-integration-any-ring | G | Diamond-lemma ambiguities asserted; "weight"/Poisson structure undefined; "Leitner Def. 1.11" has no bibliography key | agent |
| P11 | thm:vacuum-ring-sqrt-q | G | Closing remark (loop value −2, "counting ring" undefined) inconsistent with item 2; third conjunct's conclusion names neither φ nor q | agent |
| P12 | prop:hecke-burau-cusp-elliptic-monodromy | G | Lean checks one point q² = −1; braid relation not computed in prose; Picard–Lefschetz/Gauss–Manin reading inside the proof | agent |
| P13 | lem:conditioned-expectation-scale-free | G | Correct, shallow cancellation | agent |
| P14 | prop:no-s5-regular-map-on-torus | G | Covers orientably regular maps only | agent |
| P15 | prop:two-bridge-one-loop-torsion | G | Figure-eight example gives the 1-loop invariant ±√−3/2 = δ/2, against the general ±δ∏ζ^f; recursion and block-triangular torsion step asserted; "2/τ" while claiming no division | verified (example), agent (rest) |
| P16 | thm:closed-braid-simplicial-volume | G | Borromean ‖z‖ = 8G/v₃ so Vol = 8G: normalisation consistent. Statement calls the norm of the single cycle z_w the simplicial volume; invariance needs the class (proof works modulo R₃ + ∂C₄) | verified (normalisation), agent (cycle vs class) |
| P17 | prop:quantum-plane-invariant-form | G | Clean; ε is the counit here but the cap in P07/P11 | agent |
| P18 | prop:ideal-gluing-presentation | G | Edge holonomy +1 in SL(2,ℂ) depends on a lift; Riley words not shown | agent |
| P19 | prop:trace-normal-form | G | Clean | agent |
| P20 | prop:sweedler-noncommutative-jet | G | Restates bijectivity already used to build `jetEquiv`; X² = 0 ↦ dg·dg = 0 not checked in prose | agent |

## 4. Owner decisions (none taken here)

1. P01: add "2(k+2) invertible in R" (or 6 and 30) as a hypothesis, or derive it.
2. P08: say "augmented Čech complex".
3. P15: reconcile the figure-eight value δ/2 with the general formula.
4. P06/P16: one definition of Vol for non-hyperbolic links.
5. P03, P07: construction-history wording belongs in fsh-guts (ruling 2026-12-07).
