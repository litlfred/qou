---
# qou-uffu
$schema: bean/1.0.0
title: Formalise mathas1999 in Lean (prop:chirality-writhe-ribbon-derivation, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T11:52:06Z
parent: qou-pcit
---

`prop:chirality-writhe-ribbon-derivation` (`folio/quantum-observable-universe/mass-endomorphism/chirality-writhe-ribbon-derivation.ts`) is provedIn **mathas1999**: Ch. 3, Cor. 3.29 (central full twist Δ_n² = J_2⋯J_n acts on V_λ by q^{2κ_λ}, giving ribbon-twist eigenvalue q^{2κ_λ/n}); ribbon-category framing twist under writhe w in kassel1995, Ch. XIV.

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidKnot.ChiralityWritheRibbon.chirality_writhe_ribbon`

## Done when

Lean proves the statement mathas1999 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.


## Closed 2026-12-22 (drum thread): already done on main

- Mathas Cor. 3.29 (the full twist acts on V_λ by q^{2κ_λ}) is proved for every shape in `QOU/BraidsAndKnots/SeminormalFullTwist.lean`: `fullTwist_eq_smul` ("The full twist acts by the scalar e(κ_μ) on the seminormal module of every shape") and `fullTwist_hoefsmitData` ("the full twist acts on the seminormal module of μ by q^{2κ_μ}"). It is ring-first.
- The block's lean.ref is already `QOU.BraidKnot.RibbonTwistRemainder.chirality_writhe_ribbon_remainder`, the block's own statement and not only a remainder lemma. Its status note says Steps 2–3 are that file and Step 1 is fullTwist_eq_smul.
- Commit d9c1da69a37 moved the block's provedIn from mathas1999 to ram1997 Thm 3.23 (seminormal modules are the irreducibles), which qou-jyax tracks. mathas1999 is no longer the block's provedIn, so this work item has nothing left.
