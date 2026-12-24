---
# qou-qek8
$schema: bean/1.0.0
title: Formalise in Lean the cited spectral sequence of a filtered cochain complex and its bounded convergence (prop:gb-spectral-sequence, provedIn weibel1994 Thm 5.4.1 / 5.5.1)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - spectral-sequence
    - hochschild
created_at: 2026-12-11T21:00:00Z
updated_at: 2026-12-22T19:20:37Z
parent: qou-pcit
---

prop:gb-spectral-sequence (folio/quantum-observable-universe/mass-endomorphism/gb-spectral-sequence.ts) proves in Lean (QOU.BraidKnot.gb_spectral_sequence_filtration) that the length filtration is multiplicative and that the Hochschild coboundary preserves the cochain filtration F^p C^k over any filtered R-algebra, plus the finite weight window and page stabilisation. Cited, not formalised (owner card 2026-12-11 "Formalise part 1, cite Weibel"; owner 2026-12-11 verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean"): d o d = 0 for the Hochschild complex (weibel1994 §9.1); the spectral sequence of a filtered cochain complex with E_0 = F^p/F^{p+1}, E_1 = H(E_0) (weibel1994 Thm 5.4.1); convergence E_infty^p = gr^p H for a bounded filtration (weibel1994 Classical Convergence Thm 5.5.1); HH^k = 0 for k >= 1 and HH^0 = Z for separable algebras (weibel1994 §9.1-9.2). Mathlib has no spectral sequence of a filtered complex and no Hochschild cohomology. Dependents provedIn the same citation: cor:hecke-length-limit-page-vanishing, prop:spectral-sequence-collapse.

## Done when

Ring-first Lean: hochschildDiff (QOU.BraidKnot.LengthFiltration) squares to zero on cochains; a filtered cochain complex with a finite filtration has pages E_r with E_r = E_infty for r beyond the filtration span and E_infty^p ≅ F^p H / F^{p+1} H; lean.ref of prop:gb-spectral-sequence extended to these, provedIn kept as the literature source.

## 2026-12-21, backlog lane 2 (evening)

Branch `claude/project-thread-7qhxct` (commit 079ceebec5), pull request waiting for the owner's card. `QOU.BraidKnot.gb_spectral_sequence_converges`: d o d = 0 for H_{n+1}(R, q); pages of any filtered cochain complex with E_{r+2} = H(E_{r+1}); for r >= (k+2)N, E_{r+1}^{p,k} = F^p HH^k / F^{p+1} HH^k; HH^0 = centre. Quotient-free, standard axioms only. Still cited: HH^k = 0 for k >= 1 for a separable algebra (weibel1994 9.2).

## 2026-12-21, backlog lane 2 (evening)

2026-12-22: the owner tapped "Open it, bin the old file" (DR-1161). PR #17002 (issue #17001), head 2ef658befa, is with the merge steward.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22: PR #17002 is merged into main at 2ac0bf9141. Done: `QOU.BraidKnot.gb_spectral_sequence_converges` is the lean.ref; Weibel stays as the literature source.


## 2026-12-22, backlog lane 2 (evening)

The last cited sentence of prop:gb-spectral-sequence (split case) is proved on local branch lane2-wave3: `gb_spectral_sequence_full`. Waits for the owner's card and its pull request.
