---
# qou-dglp
$schema: bean/1.0.0
title: 'Degenerate LP optima reported as unique (active set / argmin / dual not invariant)'
status: in-progress
type: bug
priority: normal
tags:
    - exact-solutions
    - claim-status
created_at: 2026-12-11T21:00:00Z
updated_at: 2026-12-22T16:06:12Z
parent: qou-sdx0
---

Found 2026-12-11 by the qou-lpdr sibling (thread 'Drain the strangulation milestones', session_01VQDpPg2RGjqg4fd6gi7hFe). When HiGHS is replaced by an exact certified simplex, some probes report a different, equally certified optimal point. That means the claimed point was never unique:
- computations/compound_shift_nf.py: triton x* and objective identical; active set {0,1,2,3,4} (HiGHS) vs {0,1,2,3,5} (exact); the witness calls the active set a "DISCRETE invariant".
- computations/probes/k_versus_selected_operator_probe.py: A=2 x* support {γ,σ₀,e⁻} vs {γ,σ₀,L₋}; objective and assertion unchanged.
- phase_b_lr_branching_constraint_probe: "dual pinned by the cost alone" picks the y0 = 0 point of a one-parameter family of duals.
- computations/pn_alpha_lp_dual.py: box-LP optimum 0 on a degenerate face, mirror vertex (L₋ vs L₊); landed on PR #13529 (owner card 'Land all').

Owner card 2026-12-11, 'Bean + audit (Recommended)': write an audit listing every degenerate-LP claim with both certified vertices; no content edits until the owner rules.

Done when: the audit (docs/audits/2026-12-11-degenerate-lp-optima.md) lists each case with its certified alternative and a proposed wording, and the owner has ruled on the wording.

- 2026-12-11T21:45:00Z (thread 'Drain the strangulation milestones'): audit written, docs/audits/2026-12-11-degenerate-lp-optima.md (commit d9a6c97fd5 on local worktree branch worktree-agent-ab29bbee6fd0c6c1f, base 0a58f09e9a; held until #13529 merges, then a new PR). Literature section marked unverified. Findings: compound_shift_nf dual active set depends on working precision (both certified); k_versus A=2 support non-unique (A4 holds at all optima); phase_b dual is a line (A6 holds only at y0=0); pn_alpha has 20-22 certified optimal vertices per alpha, only gamma always tight; NEW: positive_sector_operator_selection A=3 T/3He separation unanswered in exact arithmetic (216-variable exact solve > 20 min; float sampling finds shared supports within 1e-16). Owner rulings needed: wording, canonical object (optimal partition vs analytic centre), whether the separation stays cited.

- 2026-12-11T21:55:00Z: owner rulings, 'Optimal partition (Recommended)' and 'Mark conjectural (Recommended)'. Rows committed with the audit (worktree branch, held for a PR after #13529). Next: a math PR, offered on a card, rewording the 4 claims to the optimal partition and computing it exactly. The re-test is bean qou-sprt.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.
