---
# qou-liep
$schema: bean/1.0.0
title: 'prop:gb-spectral-sequence: lean.ref is a vacuous class projection; formalise parts (1)-(2) or narrow (owner card)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - mass-endomorphism
    - spectral-sequence
created_at: 2026-12-11T21:30:00Z
updated_at: 2026-12-19T02:20:16Z
---

Result-completeness drain (other chapters, round two, worker oth4), 2026-12-11. The finding was 'stale', but the block is in substance vacuous: lean.ref QOU.BraidKnot.gb_spectral_sequence returns the field d_squared_zero of the abstract class GBSpectralSequence (no instance). Genuinely proved: part (3) weight bounds and page stabilisation (NonKoszulLengthFiltrationStabilization: hochschild_coxeter_weight_bounds, coxeter_hochschild_diff_vanishes_above_k_plus_two_N, radical_filtration_stabilizes_at_Lmax_succ) and the n = 2, 3 rows. Not formalised: (1) L_a L_b in L_{a+b} and d(F^p C^k) in F^p C^{k+1}; (2) E_1 = HH of the nil-Coxeter algebra; the abutment HH^*(H_n, H_n) and its semisimple value. The narrative proof is sound. Narrowing under the standing rule (rule 4) would make the proved dependents cor:hecke-length-limit-page-vanishing and prop:spectral-sequence-collapse (and about ten remarks/conjectures) conditional, so it was left for an owner card: (A) narrow to part (3) and move (1)-(2) plus the abutment to a conjecture, propagating; (B) formalise (1) abstractly for any multiplicatively filtered algebra and cite Weibel 5.5 for existence/convergence of the spectral sequence of a bounded filtration, keeping the block; (C) keep it, tracked here. Agent fail recorded on proof-narrative-lean-equiv (agent:rc-review-oth4-2026-12-11).

## Done when

The owner has chosen A, B or C and the block is a proved result with a non-vacuous lean.ref, or a narrowed result plus a tracked conjecture with dependents marked conditional.

## Resolution (2026-12-11, worker gbss, branch claude/rc-owner-gbss-2026-12-11)

Owner Carl tapped option B, 2026-12-11 20:33Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM1Kv2dogmNFURo64rUKqsQa), verbatim: "Formalise part 1, cite Weibel" / "Prove the filtration part in Lean for any filtered algebra and cite Weibel §5.5 for existence and convergence; dependents stay proved." Done: new QOU.BraidsAndKnots.GBSpectralSequenceFiltration (sorry-free, axioms propext/Classical.choice/Quot.sound) proves part (1) over any R-algebra and bundles part (3); lean.ref -> QOU.BraidKnot.gb_spectral_sequence_filtration; provedIn weibel1994 Thm 5.4.1 / 5.5.1 for existence and convergence (Lean bean qou-qek8); old part (2) (E_1 = HH of nil-Coxeter) moved to rem:gb-spectral-sequence-first-page (Lean bean qou-6ks0). Dependents cor:hecke-length-limit-page-vanishing and prop:spectral-sequence-collapse stay provedIn (they use only existence and convergence). Awaiting independent proof-narrative-lean-equiv review and merge; close this bean when the branch merges.

## 2026-12-19 — completed (thread "Drain work items on epics")
Owner's option (Formalise part 1, cite Weibel) is on main: gb-spectral-sequence.ts lean.ref is QOU.BraidKnot.gb_spectral_sequence_filtration (non-vacuous), existence/convergence provedIn weibel1994 (Lean bean qou-qek8), part (2) moved to rem:gb-spectral-sequence-first-page (bean qou-6ks0). The bean said to close when that branch merged.
