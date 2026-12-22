---
# qou-tvsp
$schema: bean/1.0.0
title: 'Remark at cor:pbw: freeness is necessary — PBW fails for Lie algebras over a general commutative ring'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-09T18:29:19Z
updated_at: 2026-12-22T23:35:00Z
parent: qou-q4oa
---

Sharpness remark for `content/unital-groebner-bases/unital-groebner-bases-chapter/`,
to land after (or with) the hypothesis fix in the sibling bean.

Content: the "free as an R-module" hypothesis is not cosmetic. Over a general
commutative ring PBW fails -- Shirshov 1953 and Cartier 1958 give counterexamples,
and the standard family is Cohn's L_p = Lie_K(x1,x2,x3 | y3x3 = y2x2 + y1x1) over
K = k[y1,y2,y3]/(y_i^p), conjectured (Cohn 1963) not to embed into its universal
enveloping associative algebra and proved for p = 2, 3, 5 by Bokut-Chen-Chen,
J. Algebra 337 (2011) 82-102.

HONESTY CONSTRAINT: the triage read only the one-paragraph report in
[bokutchen2015pbw] section 3.7. Shirshov 1953, Cartier 1958, Cohn 1963 and
Bokut-Chen-Chen 2011 have NOT been read and none of them is in
content/schema/references.ts. Either phrase the remark as reported-by-survey with
bokutchen2015pbw as the collecting citation, or read the primaries first and cite
them directly. Do not cite the primaries on the strength of a survey paragraph.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8467, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-11-21 — paper-structure drain (https://claude.ai/code/session_01Qmmkt8R1YXFpKDbBiKB3hh)

Waits on qou-pwd4. Remark to be phrased as reported by bokutchen2015pbw §3.7, primaries not cited.

Report: docs/audits/2026-11-21-paper-structure-bean-drain.md on branch claude/paper-structure-drain-2026-11-21.

Ruling check (owner-rulings.md on main 2ae54ab401, 2026-11-21): no superseded premise (photon L±, virtual photons, old γγ letters, T(2,n_s), convention C, single-term trace, trefoil electron, c_2 = −1, χ = 2 − h⁴, fitted values in proofs) is used by this bean's finding.


## 2026-11-22 — deferred

Not done in PR #9127. Waits on qou-pwd4, which changes the hypotheses of cor:pbw; the remark should land with or after that fix.

Session: https://claude.ai/code/session_01Qmmkt5c8TSSh1GGk4PoPDu

## 2026-12-22
Claimed by thread "Prove cited formal-group results in Lean" (session_01Qmmkt822gyrRKyTarTKy9o). Plan: a Lean proof of the p = 2 case of the family above, so the remark rests on a proof and not on a survey paragraph.

2026-12-22: proved in `Leitner2005.Thesis.PBWFreeness` (`iota_not_injective`; axioms propext, Classical.choice, Quot.sound): over F_2[y1,y2,y3]/(y_i^2) a class-two nilpotent Lie algebra does not embed in its enveloping algebra. Remark rem:pbw-freeness written after cor:pbw. The survey is not needed as evidence. Not yet on GitHub; waits for the owner's card. It also supports proposed erratum (b) of the UGB PBW corollary (owner call).

2026-12-22 17:51Z: owner approved (cards 17:50Z and 17:51Z, DR-1844 and DR-1845). Goes into one PR after 17436 merges. Texts read by two independent reviewers; gaps they found are closed.

2026-12-22 20:50Z: PR https://github.com/litlfred/qou/pull/17623 is open and ready, handed to the merge steward. The approvals are recorded as DR-1902 and DR-1903 (renumbered). Close when it merges.

2026-12-22 23:35Z: completed. PR https://github.com/litlfred/qou/pull/17623 merged (91fbfa542918). The remark and its counterexample are on main: `PBWFreeness.iota_not_injective`.
