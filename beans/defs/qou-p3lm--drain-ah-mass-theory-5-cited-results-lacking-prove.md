---
# qou-p3lm
$schema: bean/1.0.0
title: 'Drain a–h mass-theory: 5 cited results lacking provedIn, proof or Lean'
status: completed
type: task
priority: normal
tags:
    - needs-worker
created_at: 2026-12-07T23:30:26Z
updated_at: 2026-12-24T01:40:35Z
parent: qou-lpep
---

Claimed by session cse_01Qmmkt6GDuj7Rv61te1Yp3G, thread 'Drain mass-theory proofs, blocks a–h' (claude.ai/code/session_01Qmmkt6GDuj7Rv61te1Yp3G), 2026-12-07T23:45Z. Scope: mass-theory blocks a–h in docs/audits/result-completeness-baseline.json (structural). Excluded: blocks touched by open PRs #13027, #13061, #13189.

Blocks:
- closed-braid-connected-sum (no-lean,cites-but-no-provedIn)
- coloured-jones-q-holonomic (no-lean,cites-but-no-provedIn)
- connected-sum-multiplicativity (no-lean,cites-but-no-provedIn)
- frakD-energy-decomposition (no-narrative-proof,cites-but-no-provedIn)
- habiro-tail-cyclotomic-iff-n-le-5 (no-lean,cites-but-no-provedIn)

Done when: each block above leaves the baseline (result-completeness-ratchet --update) or carries a recorded reason it cannot, and the PR is handed to the merge steward.

## 2026-12-07 triage
- coloured-jones-q-holonomic: provedIn { cite: garoufalidis-le-2005, locator: "Thm 1" } (Geom. Topol. 9 (2005), Thm 1 is exactly this). provedIn passes through the proposition builder (checked with bun).
- habiro-tail-cyclotomic-iff-n-le-5: the statement is the finite range 2 ≤ n ≤ 9, and QOU.Mass.CyclotomicBoundaryCertified covers n ≤ 20; candidate lean.ref, check the certified theorem's exact form.
- frakD-energy-decomposition: has Lean (FrakD.even_add_odd); needs only a narrative proof (even/odd split).
- closed-braid-connected-sum (birman1974), connected-sum-multiplicativity (lickorish1997, jones1987): classical; need verified locators before provedIn, else Lean on braid-closure types (beans yhwl, 7vxl).
- Waiting on the owner's card (thread 'Drain mass-theory proofs, blocks a–h') before any content PR. Restored Lean cache lacks the newer QOU/Transcendental modules; a cone build is needed for any Lean edit there.

2026-12-24, reread against main 6dec31ca1a8 (thread "Clear the stabilization platform chores"): the work recorded above is on main, so nothing here waits for a pull request. Next: the cited results listed above still need a checked locator, a narrative proof or Lean. Paper text needs a card.

2026-12-24 closed (thread Clear stalled milestone items, part 2), checked on main: closed_braid_connected_sum, connected_sum_multiplicativity and the coloured Jones q-holonomic theorem are proved in Lean with no citation; frakD-energy-decomposition has a narrative proof and Lean; habiro-tail-cyclotomic-iff-n-le-5 has Lean. None of the five is left in docs/audits/result-completeness-baseline.json.
