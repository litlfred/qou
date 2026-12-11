---
# qou-w14u
$schema: bean/1.0.0
title: 'GAP: state Blitvic 2012 Thm 2 (two-parameter CLT) in Lean; fix hecke-satisfies-blitvic-hypothesis misreading'
status: todo
type: task
created_at: 2026-11-29T10:14:01Z
updated_at: 2026-11-29T10:14:01Z
parent: qou-5tog
---

Cited result arxiv-1205.4003v1#theorem:2. STATE-ONLY: the theorem is almost-sure over i.i.d. random coefficients mu(i,j), so a faithful statement needs a probability space over sequences plus Condition 2 (1)-(5) and the pair-partition sum (13). Proof out of reach now.

Corpus defect found (needs owner, not rewritten): hecke-satisfies-blitvic-hypothesis.md:11, its -proof.md:26 and lean/HeckeTemperleyLieb/hecke_satisfies_blitvic_hypothesis.lean:36 say the theorem requires odd centred moments to vanish, and conclude the hypothesis fails from tr(sigma~^3) != 0. Eq. (12) is a CONCLUSION about S_N, not a hypothesis; Condition 2 puts no constraint on phi(b_i^3). The generators still fail the hypotheses, for two other reasons: Condition 2(1) needs phi(b_i b_i)=0 while centred_sq gives hz+1-z^2 != 0, and Condition 5 (commutation by scalars) fails against the braid relation. The Lean facts (centred_cube_ne_zero) are true; only the reason given is wrong.

Full triage: /mnt/project-files/cited-results-lean-2026-11-28/triage-group0.md section 2.
