---
# qou-xbl8
$schema: bean/1.0.0
title: 'GAP: derive the tail-lemma per-row bracket bound in Lean (infinite gap-2 lattice cancellation)'
status: completed
type: task
priority: normal
created_at: 2026-10-11T08:20:00Z
updated_at: 2026-12-15T05:30:00Z
parent: qou-3e6w
---

`QOU/MassTheory/XbotBottomEdgeLemmas.lean` (PR #7715) formalises sorry-free the shift identity
(`frameObjective_shift`), the wall inequality (`frameObjective_bottom_raise_lt`, `frame_succ_le`),
and the structural half of the tail lemma: a move's gain is exactly `Σ_{j∈H} rowGain`
(`pairObjective_move_gain`), and if each high row's `rowGain ≤ β < 0` then the high part never
helps (`tail_never_helps`, `tail_move_lt_zero`).

**Open:** the hypothesis `hrow` itself — that every row at or above `N` contributes at most
`eps(b_N + 1) + cbar_N − (ln q0)/2`. Deriving it needs (i) the bi-infinite gap-2 lattice
cancellation (a convergent infinite sum; only the finite antisymmetric piece
`antisymm_double_sum_eq_zero` is in Lean), (ii) the comparison of this frame's rows below `N`
with that lattice, and (iii) monotonicity in `j` making row `N` the worst case. The sign
`bracket < 0` is still the numeric check M7 of `rev_e_infinity_xbot_lnatural_probe.py`, and
enters Lean only as the hypothesis `β < 0`. The L♮ optimality criterion (Murota 2003, Ch. 7)
is cited, not formalised.

## Round 47 Implementation (PR #8153, `status: in-progress`)

- **Lean formalization (`folio/quantum-observable-universe/lean/QOU/MassTheory/XbotBottomEdgeLemmas.lean`, wired into `QOU.lean`, `0` `sorry`)**:
  - **(i) Gap-2 lattice cancellation**: `latticeKernel`, `latticeKernel_antisymm`, `latticeKernel_sum_self_eq_zero`, `latticeKernel_sum_sdiff_eq`, `symmetric_gap2_lattice_sum_eq_zero`, and `matched_lower_upper_sum_nonpos` formalize the signed lattice kernel cancellation and matched lower/upper gap-2 domination.
  - **(ii) Frame comparison below `N`**: `pminus`, `pplus`, `crossChange_framePsi_of_lt`, `crossChange_framePsi_of_gt`, `crossChange_moveBy_le_pminus`, `activeLowerRows`, `cbarAt`, `rowBracket`, `activeCross_le_cbarAt`, and `rowGain_le_rowBracket` prove `rowGain j ≤ rowBracket eps pe w c N j` at any zero-padded tail row `j ≥ N ≥ pe`.
  - **(iii) Monotonicity in `j ≥ N` and discharging `hrow`**: `rowBase_of_ge`, `rowBase_mono`, `rowBase_strictMono_of_ge`, `cbarAt_antitone`, `rowBracket_antitone`, `rowGain_le_rowBracket_N`, `frame_tail_never_helps`, and `frame_tail_move_lt_zero` prove that row `N` is the worst case (`rowBracket eps pe w c N j ≤ rowBracket eps pe w c N N`) and discharge `hrow` in `tail_never_helps` / `tail_move_lt_zero`.
- **L♮ optimality criterion**: proved in `QOU/BraidKnot/LNaturalOptimality.lean` (`global_of_local_boxDiffDomain`, PR #8044, bean `qou-r9a6`).
- **PR**: https://github.com/litlfred/qou/pull/8153 (`95e28f261d9c08b118bd02c63a82c44dafe6174c`).

## 2026-11-22: where the work is (session_01Qmmkt8qREoAzcE1YKVx5nz)
The Round 47 Lean (rowBracket, frame_tail_never_helps, frame_tail_move_lt_zero, …) is NOT on main: main's XbotBottomEdgeLemmas.lean is still the 2026-10-11 version (commit 9bab779ee9; tail_never_helps / tail_move_lt_zero still take hrow as a hypothesis). It sits in open PR #8153 (labels ready-to-merge, release; a 6-bean batch also carrying qou-ckyw/x3u6/q621/amf8/g937). Merging is the coordinator's call; not re-verified here. Status unchanged.

## 2026-11-22: applicability review (owner instruction 21:27Z; session_01Qmmkt8qREoAzcE1YKVx5nz)
Verdict: APPLIES as mathematics (REV_n / M_n combinatorics, proton-pinned eps_m, no z, no word, no colour; hok7's 2026-09 discipline check already verified this cone). Its priority follows the NEEDS-OWNER verdict on qou-3e6w: the arc's stated purpose (q-Borel gate for qou-v2om) is stale because that resummation is already a scope-(a) negative. Open; not closed.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — Lean check on main 6fcf4f721e (milestone drain, batch D)
Done. `QOU/MassTheory/XbotBottomEdgeLemmas.lean` on main now carries (i) the gap-2 lattice cancellation, (ii) `rowGain_le_rowBracket`, and (iii) `rowBracket_antitone`, so `frame_tail_never_helps` and `frame_tail_move_lt_zero` discharge `hrow`. Compiled lean-direct: 40 theorems, all [propext, Classical.choice, Quot.sound], no sorry. The sign `rowBracket … N N < 0` stays a hypothesis by design (the numeric check M7 is never imported into the proof).
