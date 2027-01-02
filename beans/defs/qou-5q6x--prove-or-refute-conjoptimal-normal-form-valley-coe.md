---
# qou-5q6x
$schema: bean/1.0.0
title: 'Prove or refute conj:optimal-normal-form-valley-coefficients'
status: todo
type: task
priority: normal
tags:
    - conjecture
    - predicted-spectra
created_at: 2026-12-07T23:46:37Z
updated_at: 2027-01-02T12:06:00Z
parent: qou-ga2i
targets:
    - 'conj:optimal-normal-form-valley-coefficients'
---

Tracking bean for conj:optimal-normal-form-valley-coefficients (folio/quantum-observable-universe/predicted-spectra/optimal-normal-form-valley-coefficients.ts), added for result-completeness case (b). Done when the conjecture is proved here (narrative + Lean + agreement pass), cited as proved elsewhere (provedIn), refuted, or retired to fsh-guts with the owner's consent.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: math. Verdict: open; card M. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.

## 2027-01-01 04:06Z: shells, normal forms and braid words worker (https://claude.ai/code/session_01EucfRoSYFE3Skf39znbgGW)
Part 1 is false as stated. Smallest case (Z, N) = (1, 2), proton first: (sigma_1 - h/2)^2 (sigma_2 - h) = (1 + h^2/4)(sigma_2 - h), which has no sigma_1 term. Lean in progress. Part 2 is not well posed: the potential V_i is not defined. Bean stays open until the block is restated on the owner's card.
- 2027-01-01 04:11Z (shells and words worker, branch claude/conj-shells-words-2027-01-01): The (1,2) counterexample is in Lean (NucleusTritonMissingGenerator.lean, triton_repr_first). Restated text proposed; it stays a conjecture.
- 2027-01-01 13:45Z (shells and words worker): Lean in #22464. The restated support claim is computed for A <= 8 apart from (1,2) and (2,3); no proof.

- 2027-01-01 14:44Z (shells and words worker): generators and empty word proved in Lean for Z = 0 (all N) and Z = 1 (N odd), over Q[q, 1/q], in QOU/Observations/NucleusGeneratorSupport.lean (#22465). Open: Z = 1 with N even, Z >= 2, and the prefix-closed claim. The corrected statement waits for the owner. Stays open.

**2027-01-01, PR #22490 (draft):** `conj:optimal-normal-form-valley-coefficients` restated on the owner's card with the exceptions (1,2) and (2,3); it stays open. The page of `thm:optimal-normal-form-valley` failed an independent review and was repaired; the repaired text passes and waits for the owner's yes.

## 2027-01-02 — PR 22809
Owner card tap 09:58Z, "Yes, all nine pages". In https://github.com/litlfred/qou/pull/22809: the case Z = 0 is proved (prop:neutron-normal-form-support), and the computation reaches A = 11. Stays open with protons.

PR 22809 merged 2027-01-02 12:05Z (b668d77fda). The open part named above stays with this bean.
