---
# qou-cpgt
$schema: bean/1.0.0
title: 'Lean countermodel gate: reject formulas whose denominators leave QouUniversalInput R (char-p points)'
status: completed
type: task
priority: normal
created_at: 2026-11-30T19:15:00Z
updated_at: 2026-12-01T16:56:31Z
parent: qou-dk7p
---

Source: owner evening paste 2026-11-30, claim register docs/external/2026-11-30-owner-paste-triage-steps-photon-charp.md (branch claude/mtower-paste-triage-2026-11-30), rows P4, P5, P10. Verified: at (Z/13, q=4) q, q-1, q^2+1 are units but [3]_q = 0, so 1/[k+1] is not in the base ring; at (Z/7, q=4) 1 - hbar_q^2 = (2q-1)/q^2 has 2q-1 = 0, so the ruled tower factor 1/(1-hbar_q^2) (#10309) needs (2q-1)^{-1}. Task: a small decide-based Lean module of such points plus a lemma pattern 'expr in QouUniversalInput R => no pole at these points', and a sweep listing current mass/normalisation formulas by whether they live in the base ring (tau(P_k) = [k+1]/[2]^k does). Facts about the ring layer, not refutations at real q.

Closed post-merge: landed on origin/main in PR #10739 (c613e247981f).
