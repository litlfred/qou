---
# qou-3d49
$schema: bean/1.0.0
title: 'Prove or refute conj:descended-level-zero (descended mass at jet level 0 only)'
status: completed
type: task
created_at: 2026-11-30T18:18:25Z
updated_at: 2026-12-15T19:37:55Z
parent: qou-mfx2
---

Demoted from prop:descended-level-zero on 2026-11-30 (owner: "be honest in paper. if needs to be a conj. make it so"; F9 card option 1, applied by the M_tower lead). No proof exists: the Lean ref QOU.LiftingDescent.descended_level_zero names the claim as an open Prop (see bean qou-lo1t), and there is no narrative proof. It rests on conj:mass-endomorphism-tower and prf:topological-mass. Task: give a proof (Lean, sorry-free) from established results, or refute it; then the block can return to proposition. Cascade demoted with it: conj:pentagon-uv-commutation, conj:per-braid-mass-tower. Open follow-up: prop:lepton-bring-surface-h3-3channel now uses a conjecture (section 3b). Block: folio/quantum-observable-universe/mass-theory/descended-level-zero.{ts,md}; branch claude/mtower-f9-paper-writeup @ 84f93e356.

2026-12-04 (M2, qou PR #11621): PROVED in the counted-once reading and split by Carl's card "Telescoping + named conj" (23:31Z). New prop:descended-counted-once, Lean QOU.Descent.Telescope.trace_telescope (any CommRing, no sorry): tr α_N = tr α_0 + Σ_{n<N} tr((1−τ̂_n)α_{n+1}). The literal display stays as conj:descended-level-zero, shown equivalent to tracelessness of every transient (literal_iff_transients_traceless). Follow-up bean qou-m2tr.

## 2026-12-15 — lepton H3 standard term fixed (thread "Prove the nuclear pole-order pullbacks")
Owner card tap 19:34:42Z, "Use the character a·h + 2b". conj:lepton-bring-surface-h3-3channel now uses the (2,1) character; Lean chi_std_pow and lepton_V_hat_eq_character_sum. Still a conjecture (no independent definition of V̂).
