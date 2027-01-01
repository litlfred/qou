---
# qou-wk5c
$schema: bean/1.0.0
title: 'GAP: weak couplings g_A, |V_ud|, mu_p/mu_n and the electroweak fixed point (ACCURACY frontier #5)'
status: in-progress
type: epic
priority: high
tags:
    - accuracy-frontier
    - weak-interaction
    - unstaffed
parent: qou-myts
created_at: 2026-12-07T15:55:00Z
updated_at: 2027-01-01T05:05:00Z
targets:
    - 'conj:weak-axial-cabibbo-cayley'
    - 'conj:shared-g-within-large-nc-band'
    - 'conj:shared-spin-isospin-element'
---

Opened 2026-12-07 by the thread "Staff every remaining open gap" (owner, 15:34Z: "what open gaps still? launch agents dedicated if not alreayd"). No live thread owns this gap.

**Gap (ACCURACY.md §5.1, priority 5).** g_A^(0) at -1.64 %, |V_ud| at +0.55 %. mu_p/mu_n shares the same spin-isospin weight, and a Lean lemma shows g_A and mu_p/mu_n cannot both close with one weight. The Bring–Schwinger fixed point gives v_weak at -29.37 ppb. Rows moved: g_a_zero, g_a_shared_g, mu_p_mu_n, v_ud_cayley, tau_n_bare, tau_n_coulomb, tau_n_outer.

**Conjectures under these rows (ACCURACY §2b).** conj:weak-axial-cabibbo-cayley, conj:shared-g-within-large-nc-band, conj:shared-spin-isospin-element, conj:electroweak-vev-fixed-point.

**Done when.** Each conjecture above is proved, refuted, or reduced to a named premise in Lean; the one-weight no-go is resolved by a derived second weight or recorded as a theorem with the rows relabelled; ACCURACY rows regenerated. Literature first (corpus-grep-checklist). No measured value enters a formal proof.

Related beans: qou-serz (inner gamma-W box), qou-jbnv (radiative factor on ft), qou-tcl1 (EM rank-one nucleon scale).

## 2027-01-01 claim
Claimed by the thread "Settle the bond share conjectures" (https://claude.ai/code/session_01VQDpPbuJHwREowuM1JUNfh), coordinator ask 18:00Z. Branch `claude/sm-annex-conjectures-2027-01-01`. Only `conj:shared-g-within-large-nc-band` and `conj:shared-spin-isospin-element`; the rest of this epic is free.
- 2027-01-01 18:3xZ: claimed by the dtg4 thread ("Derive generations, chirality and mixing") to sort under the one-rule ruling of 2027-01-01; owner card pending.
