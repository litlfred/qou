---
# qou-b86f
$schema: bean/1.0.0
title: 'Divided-power translation: move ℝ / ℚ-field statements to a commutative ring R'
status: scrapped
type: epic
parent: qou-ifwe
priority: high
tags:
    - constructive
    - divided-powers
created_at: 2026-11-29T14:24:07Z
updated_at: 2026-12-02T10:49:17Z
---

Owner request (litlfred, 2026-11-29, verbatim): "also plan to see what this lets us move from \R real, \Q k field to R comm ring. it is another stranflation milestone with worktiems i want under beans dashboard show". Earlier the same day: "for reader should often put divided powers then exp() version so they are more comfortable" and "move as much as possible to commm ring R pre archmedian".

Sibling of milestone qou-dk7p (analytic / transcendental stratification). That one replaces analytic arguments. This one replaces factorial denominators: a statement over ℚ or ℝ that holds because 1/n! exists is restated over any commutative ring A with a divided-power ideal (Mathlib DividedPowers), with a bridge lemma showing it is the exp() statement over a ℚ-algebra.

Toolkit (landed on PR #10335, MathlibExt/RingTheory/DividedPowers/ExpLog.lean, no sorry): dpSeries, dpSeries_mul (binomial convolution), derivative_dpSeries, dpSeries_eq_egf and exp_eq_rescale_exp (ℚ bridge), moment_cumulant_ode, involution_ode, todd_mul_oneSubExpNeg, pdLog_ode, mul_oneSubExpNeg_sq_eq_iff (muon carrier cleared). Earlier: MathlibExt/DividedPowerHurwitzRing.lean (qou-dfrg).

Survey: /mnt/project-files/lepton-ratio-2026-11-29/divided-powers/dp-survey.md. Baseline (2026-11-29, lean tree): 57 Lean files divide by n!; about 20 are formal-series statements that can move to R. Out of scope: Plancherel weights (f^λ)²/n! (finite ratios), growth and Stirling bounds, Laplace integrals, Li₂ / Vol (archimedean). BASELINE: re-measure before quoting.

Nothing here is a ruling on content. Each child that edits an existing file waits on the owner's go (ASK-FIRST rule 2026-09-07). The presentation convention (divided powers first, then exp) was stated by the owner 2026-11-29 and still needs a row in docs/coordination/owner-rulings.md.


## 2026-12-01 (`17:07 EST`) — Consolidated into `qou-ifwe`
Per owner directive (*"combine the two milestones: Constructive strata ... / Divided-power translation ... / prioritize to work on gaps"*), all 12 child epics/tasks (['qou-w8fg', 'qou-g48s', 'qou-wka6', 'qou-a2ea', 'qou-vipn', 'qou-xd62', 'qou-n730', 'qou-yn6b', 'qou-5h99', 'qou-u1xy', 'qou-gp24', 'qou-dfrg']) were re-parented onto **`qou-ifwe`** (*Constructive strata & divided-power translation — isolate choice, Zorn, EM & noncomputable defs and move R/Q statements to CommRing R*), and `qou-b86f` is marked `scrapped` so `/en/beans/` displays a single unified milestone.

Hierarchy cleanup (2026-12-02T10:49:17Z): demoted from top-level `type: milestone` to `type: epic` with `parent: qou-ifwe` (`status: scrapped`; all active divided-power children already consolidated onto `qou-ifwe`) so it no longer renders as a duplicate top-level milestone.
