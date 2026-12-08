---
# qou-y0xk
$schema: bean/1.0.0
title: rho-k witness merged with a STRIPPED environment — scipy/clarabel dropped, mpmath downgraded
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-16T13:53:31Z
updated_at: 2026-11-22T21:33:07Z
parent: qou-5vkl
---

Self-inflicted, and merged: PR #5199, merge SHA cc2687b3d9. I regenerated computations/rho-k-co-casimir-extended.witness.json on convention D in a container missing two libraries, and the environment block went backwards:

  field            before (on main)   what I merged
  scipy            1.17.1             ABSENT
  clarabel         0.11.1             ABSENT
  mpmath           1.4.1              1.3.0
  sympy            1.12               1.14.0   (upgrade, fine)

This is the exact provenance-stripping hazard I had documented in
.claude/skills/local/compute-author.md section 0.1 EARLIER IN THE SAME SESSION,
after hitting it once on a different witness. Documenting a trap does not
stop you walking into it; the missing check is a preflight that compares the
environment you are about to write against the one already recorded.

Surfaced by the merge subagent, which caught the same class on
derivation-chain-audit and correctly declined to commit it.

The physics is very likely unaffected -- rho_k's chi path is pure mpmath
(chi_numeric), and scipy/clarabel are not in its call graph -- but 'likely'
is not 'verified', so the fix is a re-run with the environment restored
(scipy 1.17.1, clarabel 0.11.1, mpmath 1.4.1 reinstalled to match) and a
value-by-value diff against the merged witness.

FOLLOW-UP WORTH DOING: a preflight in WitnessBuilder.save() that warns when
the environment block LOSES a key or DOWNGRADES a version relative to the
witness already on disk. That is a mechanical check and it would have caught
both this and the derivation-chain case at write time.

## 2026-11-22 — CLOSED: the stripped environment was restored by its author (bean-hygiene wave 2)

Session https://claude.ai/code/session_01Qmmkt95ogQs6aFq9zdMmwF. Checked against main `3c4c98fccf3`.

`2a06df4f53` (2026-08-19) "fix(rho-k): restore the environment I stripped off this witness" is the re-run this bean asks for. The witness was re-run again on 2026-10-05 under the ruled β_Bor word (`b23b96cdfe`, owner-approved), so the merged-in stripped block is gone from main. The WitnessBuilder.save() preflight is named as "worth doing", not as this bean's task; file it on its own if wanted.

## 2026-11-22 — Applicability review (owner instruction 2026-11-22, bean-hygiene wave 2)

Session https://claude.ai/code/session_01Qmmkt95ogQs6aFq9zdMmwF. Retroactive review of this pass's closure against `docs/coordination/owner-rulings.md` on main `3c4c98fccf3`.

**Verdict: ALREADY-DONE (closure stands).** The bean is about tooling or arithmetic precision (gates, audits, float64 paths, provenance, tracker structure). Its premises name no physics object, convention, anchor or particle assignment, so none of the retired premises (σ₀σ₁ photon, trefoil electron, convention C, the z = 1 Q_β base, census selection, absolute mass, muon pin A, virtual photons, adopted quark charges) or today's rulings (strand colour states, b = −qX, the fixed constant term 1 of the photon, the block U(1)_em charge) bear on it. What landed still answers its question.
