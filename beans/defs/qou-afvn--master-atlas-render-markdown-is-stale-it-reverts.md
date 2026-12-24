---
# qou-afvn
$schema: bean/1.0.0
title: 'master_atlas --render-markdown is stale: it reverts owner-ruled Annex A table text (aether, muon/tau rows)'
status: completed
type: bug
priority: high
tags:
    - stability
    - annex-a
created_at: 2026-12-11T18:10:00Z
updated_at: 2026-12-22T18:11:12Z
parent: qou-5vkl
---

Found 2026-12-11 by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe) while working qou-zl0p.

`python3 computations/master_atlas_jacobian_80dps.py --render-markdown` rewrites the five Annex A tables (`folio/quantum-observable-universe/appendix-knot-periodic-table/master-atlas-{particles,hadrons,decays,nuclides-summary,molecules}.md`) from templates that main has since edited by hand. Running it on main d3a3c08 / f42d66e reverts owner-ruled content, for example:
- "aether" goes back to "substrate" (owner ruling: *aether*, not substrate);
- the `:refterm[...]` links are lost;
- the muon row goes back to "Cinquefoil T(2,5) carrier" from sigma_0^4 sigma_1^-1 / T(2,4);
- the tau row goes back to *Open* from the Koide derived row;
- the electron goes back to "2W scale" from "2(W ⊗ sgn)".
24 lines change across the 5 files. Nobody should run `--render-markdown` until this is fixed. The witness path (no flag) is safe.

Fix: either port the hand edits back into `render_annex_a_tables` / `scrub_registry_markdown`, or retire the renderer to fsh-guts and let the tables read only `:val[...]` values (they already do for the numbers). This is the owner's call: put it on a card.

Done when: `--render-markdown` on main produces no diff, or the flag is retired.

Claimed 2026-12-11T19:55:00Z by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe), branch `claude/sleepy-sagan-34c977`, via a background sibling. Owner: 'do all. launch sibling'.

- 2026-12-11T21:00:00Z (thread 'Drain the strangulation milestones'): Done on PR #13529: sibling commit 95d542e309 ports main's hand edits into render_annex_a_tables (aether, :refterm links, muon/tau/electron rows, A.5 split sigma); commit b5b9574d24 regenerates the 8 stale cells and computes the two labels from the witness (fails ×1.023, residual −18.35 ppm), owner card 'Regenerate + fix labels (Recommended)'. --render-markdown on the branch now gives zero diff. KG PASS. Close when #13529 lands.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22: zero diff again (PR #17401)
The tau row had drifted after the 2026-12-18 ruling. With #17401 --render-markdown gives no diff under folio/. Complete when it merges.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)

2026-12-22T18:07Z: done, PR #17401 merged (60552c08fd).
