---
# qou-ubip
$schema: bean/1.0.0
title: 'RECHECK: per-block bond type A=3 — deuteron no longer recovers the per-block bond on β_Bor'
status: completed
type: task
created_at: 2026-12-19T14:06:49Z
updated_at: 2026-12-19T15:20:00Z
parent: qou-5vkl
---

Re-scored on β_Bor in PR #15964. computations/binding-perblock-bond-type-a3.witness.json True→False (deuteron_recovers_perblock_bond 0.926 vs 0). Cited in docs/audits/2026-06-03-nuclear-a3-dpn-plan.md. See docs/audits/2026-12-19-intra-word-rescore-on-bbor.md.

## 2026-12-19 recheck result (thread "Prove the N26 Borromean rank step")

Verdict: a GENUINE word dependence, not an artifact. Scope (a) negative.

- The producer has no cache. Run fresh on main 4a2154ef5 it gives err_D = -0.92603042 (B_pn 0.1646 MeV vs AME 2.2246). So main itself fails; PR #15964 did not introduce it.
- The committed witness on main (0.0473, passed) is dated 2026-08-15. The default `intra_order` of `atom_canonical_crossings` became "borromean" on 2026-09-05, so that witness is a grouped-word result that was never re-run.
- Same code, only the word changed: grouped -> B_pn 2.329685576, B_pp 2.128360946, B_nn 2.435584784, err_D +0.047253876; borromean -> B_pn 0.164550224, B_pp 0.4344393789, B_nn 0.1426133094, err_D -0.92603042.
- Why: the bond is a DIFFERENCE E0*(per_block(free) - per_block(atom)) of sums of y|Re chi|, not a log-ratio, so it is not covered by the qou-hu1f invariance note ("log-RATIO consumers need no change").
- Reading: this per-block bond construction, alone, does not recover the deuteron on the canonical beta_Bor word. It says nothing about other bond constructions. The A=2 "closes" line in docs/audits/2026-06-03-nuclear-a3-dpn-plan.md is a grouped-word result; that audit is a dated record and was left unedited.
- The regenerated witness in PR #15964 (False, 0.926) is the correct fresh value. Nothing else to change.
