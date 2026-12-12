---
# qou-ew8h
$schema: bean/1.0.0
title: 'predicted-spectra: fix 7 narrative/Lean disagreements'
status: completed
type: task
priority: normal
tags:
    - result-completeness
created_at: 2026-12-07T23:29:41Z
updated_at: 2026-12-08T00:23:47Z
parent: qou-ga2i
---

Blocks: categorical-neutron-exists categorical-proton-exists cl2-pentagon-and-faddeev-partial gauge-coupling-uniqueness lepton-continuant-recurrence nuclear-spin-parity shell-closure-normal-form . Math change: owner decision card before any PR. Parent qou-ga2i.


## Review results 2026-12-07 (PR #13203), fix plan
Lean-only (no statement change: retarget lean.ref / bundle existing or new conjuncts):
alpha-em-specht-exclusion-and-two-loop-monotone, bar-apply-transfer, force-carrier-bring-uniqueness (iff, converse by decide), golden-quartet-galois, integer-stability, rydberg-scale-balance, shell-structure-eigenvalues (bundle ShellEigenvaluesRing), skein-finiteness-bound (q_factorial_exceeds_iff), spectrahedral-phase-collapse, type-b-folded-crystal-combinatorics (List.Perm), moduli-symmetry-d4 (Lean route), alpha-em-shift-multiplicative-chain, antiparticle-crossing-reversal items 1-3, em-coupling-projection, knot-operator-selection (repoint to gramMatrixD_supply_iff).
Statement changes (owner card first): torus-knot-genus-four-unique header c=(m-1)n; weak-vertex-left-projector leftLine!=0; weak-kms radCorr + move measured table to remark; two-component-seifert item 2; photon-ir-zero-mode-bring conditional on conj; rj-canonical-inner-product scope r<=4; categorical-proton/neutron-unique restate; em-coupling-bring-zero-mode explicit postulate; golden-skew-dual-node 'minimal' vs irreducibility; knot-operator-selection γ->1 typo and parts (i),(ii); move q0 decimals out of statements (spectrahedral, shell, weak-kms, weak-vertex). Plus the 7 earlier 'disagree' blocks, not yet triaged.
Cache note: oleans stale/missing for EmCouplingBringZeroMode, QOU.Core.QStep, ElectroweakBringSchwingerBridge, MurphyProductTwist.

PR #13215 (Lean-only): 10 pass on independent re-review; still short: moduli-symmetry-d4 (Lean-only, octic degree bound), shell-structure-eigenvalues, spectrahedral-phase-collapse, antiparticle-crossing-reversal item 4, knot-operator-selection (i),(ii).

2026-12-12: main (993ab3fdbeb) has no predicted-spectra entries left in the result-completeness baseline; the remaining statement fixes landed through other work while this thread was paused. The interrupted local statement-fix pass was not pushed. PRs from this thread: #13203, #13215.
