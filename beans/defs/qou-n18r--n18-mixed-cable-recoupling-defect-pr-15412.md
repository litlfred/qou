---
# qou-n18r
$schema: bean/1.0.0
title: 'N18 (2,1) mixed-cable recoupling defect (PR 15412): open follow-ups'
status: completed
type: task
priority: normal
created_at: 2026-12-17T17:47:49Z
updated_at: 2026-12-31T17:39:58Z
parent: qou-swm2
---

Session session_01EucfRqfVRenZDWsqBJLfS1. PR 15412, branch
claude/n18-mixed-cable-recoupling-defect-2026-12-17. N18 stays counted.

Done: Lean QOU/StandardModel/N18MixedCableRecouplingDefect.lean (0 sorry): TL-forced weights;
defect -(δ²-2)ΔaΔb; factorisation iff one piece scalar on the hook; central pieces pass;
generator site fails; reaction-coefficient form; δ²-2 = Q(Q+4)+2 = h²+2. Row N18 sharpened.
Use-site census (grep): no load-bearing mixed-cable use site found.

Open:
- [x] Bridge lemma to MathlibExt.QuantumSixJ.SpinHalfHook (hookF, IsTLPair.mul_compl_mul), on main since PR 15415.
- [x] Is the reaction coefficient β the corpus frame coaction δ_X / act_X? Definitions not read.
- [x] Census gaps: eightfold octet baryon masses, lepton generation rows, T1/T2 coupler brief.
- [x] Reconcile "sl₂ cables carry only one-row pieces" with the uncoloured three-strand hook block.
- [ ] translations/introduction.pot/.po not refreshed for the N18 row.

## 2026-12-19 (session_0151ZZJzzBmrxzJFkLCriZmQ, PR 15918, branch claude/n18-followups-2026-12-19)

- Bridge done: isTLPair_recoupling_weights, recoupling_eq_hookF_gauge (F = hookF up to sign gauge),
  trace_piece_mul_eq_gluedTrace / mixed_cable_defect_trace (genuine traces on the hook module),
  defect_coefficient_qInt_four (δ(δ²−2) = [4]). lean-direct OK, 0 sorry, standard axioms.
- Frame coaction: NO. hook_commutant_scalar + commuting_piece_no_defect: natural pieces (act_X) are
  scalar on the hook, zero defect; β commutes with one generator only. Naturality step is prose.
- Wording: CableOctetCut docstring fixed (simples are one-row JW colours; uncoloured 3-strand cable is
  S3 ⊕ S1 ⊕ S1, hook block = Mat₂ of repeated S1). Audit docs/audits/2026-12-19-n18-followups-bridge-and-frame.md.
- Still open: census gaps; .pot/.po refresh. Bean stays in-progress.
- 13:30Z: census done (no non-scalar mixed-cable use; JM hyperfine sums scalar on hook). .pot stale
  chapter-wide (85/253 cells), needs one translation pass; only remaining item.

## 2026-12-27T14:12:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.

## 2026-12-27T14:15:00Z completed (thread "Drain swarm handover epics")

Last open item (translation catalogues for the N18 row) is done on main 801f7d798f: translations/introduction.pot carries the new mixed-cable N18 text, and the old wording survives in the five introduction.po catalogues only as obsolete '#~' entries. PRs 15412 and 15918 merged. Translating the new msgids is the normal translation pass, not this bean.

## 2026-12-31T17:39:58Z — follow-up closed (N-table worker, https://claude.ai/code/session_01EucfRqfVRenZDWsqBJLfS1)
- Narrative blocks landed in PR 15443 (2026-12-24). After the five-folio split the block is folio/meqou-standard-model/mass-archimedean-realisation/mixed-cable-recoupling-defect.
- 2026-12-31, owner card taps relayed by the swarm manager (this session did not see the cards): "A Re-review + build check (Recommended)" and, on landing, "A Land when Lean build confirms (Recommended)". The independent narrative-versus-Lean review failed twice (normalised weights without δ invertible; crossing weights asserted with no σ defined; central-piece remark resting on an unformalised identification; a q = 1 remark false over Z/4), then passed after narrative-only fixes. PR 22244, merged on main at head 0a99eefc1bf6a25fbb97d9ebe2f9c49bac2937aa. All four verdicts are in the block's attestation file.
- Lean v4.35.0: QOU.StandardModel.N18MixedCableRecouplingDefect and N68ChiralityTranscribedSimplicity type-check (lean-direct, whole local cone recompiled, separate verifier agent); axioms propext/Quot.sound or none.
- Correction of the 2026-12-17 note: "central pieces pass" is the abstract trace identity only; its application to the hook block is not formalised.
- Overtaken on main, not done by me: translation sync; N18 slot clause (now an explicit choice in the row; N20 one choice); DR-1107 decided "both stay, narrowed" (PR 22223, 99acf0de75). The three census gaps were not traced and no longer bear on a choice.
- Still not rows in owner-rulings.md: the two taps above (to add on the next PR).
