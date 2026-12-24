# One-cell-edge share rule: Lean class and derivation attempt (not derivable; Reading)

Date 2026-12-06. Scope (a)/(b) as stated below; nothing wired, no Derived number changed. Follows PR 12412 (variant L1 of `2026-12-06-bridge-share-from-vertex-cell-multiplicity.md`).

## Literature first
Corpus: `2026-12-05-lone-edge-share-stokes-walk.md` (PR 12136: bulk share 1/2 equals z_D at q = 1; min(1, 2/t) fixes 2H, 3H, 4He), `2026-12-05-edge-share-by-triangle-count.md`, `2026-12-06-edge-share-markov-property.md` (Markov property derives one z_D per added strand only), `2026-12-06-yd-scalar-and-per-face-factor.md`, the Markov-trace share (PR 12113). A sibling thread reports (PR 12423, `2026-12-06-framing-twist-chiral-tower-one-grading.md`, not re-verified here) that among the candidates only z_D and z = q annul y_(1^3) on H_3, so z_D is forced if the share is a Markov-trace weight, and that 1/2 = z_D(1) while 1/[2] is not a trace on the TL quotient. No held library paper states a cell-count share rule; the cluster-model literature is not held (see the PR 12412 audit).

## The class
`QOU.Core.OneCellEdgeShareRule zD half cells share` in `folio/quantum-observable-universe/lean/QOU/Core/OneCellEdgeShareRule.lean`: `cells <= 1 -> share = zD` and `2 <= cells -> share = half`. Generic `CommRing`, `zD` and `half` tied to q by the hypotheses `zD (q^2+1) = q^3` and `2 half = 1` in the lemmas, so no inverse, order or `Real`. Compiled with `lean`-direct (`scripts/lean-verify.sh`, exit 0, no warnings), `#print axioms` on `zD_eq_half_iff`, `share_at_q_one`, `oneCellEdgeShareRule_ite`: propext, Classical.choice, Quot.sound only (the last: propext, Quot.sound). `scripts/strangler-ratchet-diff.py`: clean (9 ratchets). First draft over `[Field R]` tripped the base-ring ratchet and was restated division-free. The class has no instance; it is a hypothesis carrier. Proved around it: the rule is a function of the cell count (`share_eq_ite`, `share_unique`), bulk edges are untouched (`eq_bulk`), `2 (zD - half)(q^2+1) = (q-1)(2q^2+q+1)` (`jump_mul`), `zD = half` iff `(q-1)(2q^2+q+1) = 0` (`zD_eq_half_iff`), and at q = 1 the rule is constant (`share_at_q_one`).

## Can the jump from 1/2 (two cells) to z_D (one cell) be derived?
**No.** What I checked, and what each leaves:
1. **Classical limit.** At q = 1, z_D = 1/2 (Lean `zD_one`), so the rule is constant 1/2 for every cell count. A sharing argument ("an edge divides its weight among the cells containing it") would instead give 1 at one cell and 1/2 at two. That is the clamped-charge variant, which overshoots the table (17.9 %, PR 12306 C). So the jump is a pure q-effect with no classical shadow, and cannot be got by q-deforming a sharing rule.
2. **Markov step count.** One z_D per added strand (PR 12264, PR 12333) gives z_D at one cell, which supports the lone edge (t_e = 0, L: 4.08 %) and the Markov-trace identification of z_D (PR 12423). The same multiplicativity gives z_D^2 = 0.3754 at two cells, not 1/2. So the derived arm predicts z_D^(t_e) and the bulk value 1/2 is the undeduced piece; the table gain of L1 over L (4.08 % to 2.14 %) comes from t_e = 1 edges but nothing derives the cap at t_e = 2.
3. **Stokes-walk note** (PR 12136): fixes the three light nuclei with min(1, 2/t), a different functional form. It does not give a step at t_e = 1.
Verdict: scope (a) for each route (this construction alone does not reproduce the rule). I claim no scope (b) exclusion. L1 is a count-based Reading; z_D itself is supported as the Markov-trace weight, the bulk 1/2 and the switch point t_e = 2 are not.

## Selection caution
L1 was one preregistered trial, but "t_e <= 1" was chosen after the lone-edge result (L, t_e = 0) and the switch point was not scanned; a 2.14 % result on 2548 nuclei is exactly the kind of number that invites wiring. Heavy nuclei were already known to want a share near z_D, which L1 delivers for the surface and one-cell edges.

Verification: lean-verify exit 0; `bash scripts/kg-update-check.sh --check` PASS; strangler diff clean.
