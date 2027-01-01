---
# qou-hrom
$schema: bean/1.0.0
title: 'NEXT (bridge x new infra): (1) wire MagnitudeTraceCommutator.trace_comp_conjOp -> the bridge''s haltsObserved_of_halts converse-failure (obs=tr_M conjugation-invariant => observed-halting can''t separate conjugate states = the lossy shadow, the ALGEBRAIC reason observable easy/halting hard). (2) The shared descent measure mu on the Skein len-filtration is the JOINT q-Collatz + q-NS wall (regular_and_halts_of_len_orbit_descent); P-vs-NP = same descent + poly rate. Formalize a candidate mu ([2]_q-adic valuation) as the one-missing-lemma for both legs. Honest: don''t conflate q-NS(magnitude) with P-vs-NP(quantifier).'
status: todo
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-01T15:42:49Z
updated_at: 2027-01-01T05:22:00Z
parent: qcz14
---


## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-08-01 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.


## Round 69 Update (2026-11-18T11:37:12Z)
- Addressed in PR `litlfred/qou#8454` (HEAD `23a754272622fa31774e4f5d1455018224c86d36`, C1 `bcdf148ad3ef8ce5d5b1c640e65680b5b11b62b6`).

## Claim reset and applicability review 2026-11-22T21:40:00Z

Reset in-progress -> todo on owner card 2026-11-22 ("Do all three", analytic-conjectures drain thread). No bean update or main commit was carrying this claim. Re-claim with `bun run beans:claim` if you pick it up.

Applicability check against the rulings in force on 2026-11-22 (docs/coordination/owner-rulings.md): strand colour states, the rescaled generator b = -qX, convention D, photon norm 1, block-level U(1)_em charge, the photon/electron words. Verdict: Still applies, with two corrections. (1) The 2026-11-18 note citing PR #8454 is void: it closed unmerged. (2) Item (2)'s joint q-Collatz + q-NS wall is restated: the q-NS side means regularity at fixed q > 1 only (2026-11-21 ruling), so one descent measure would not give a classical NS result. The named decls exist on main (QOU/Information/Skein*.lean). The skein length filtration is a word length, so b = -qX does not change it.

## 2026-11-22T21:58:00Z: applicability review — RESCOPE

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. See the reset note: q-NS side is fixed-q regularity only; #8454 note void.


Correction 2026-11-22T22:00:00Z: the reset note above lists "photon norm 1" among the rulings checked. That wording was wrong: the 2026-11-22 ruling keeps the photon as 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1 with its fixed constant term 1, not a norm-one definition. No verdict here depended on it.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Item (1) is done on main: `haltsObserved_relabel_iff`, `obs_iterate_relabel` and `trace_obs_collapses_conj` (`QOU/InformationTheory/SkeinShadowConjInvariance.lean`), recompiled today, standard axioms at most. Only item (2), a descent measure on the length filtration, is left; it is open mathematics.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `b9cj`). Deprecated with parent `qcz14` (q-Collatz) per owner Option B (2027-01-01); conjecture summary preserved in `b9cj` and `folio/speculative-open-problems/`.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Restored to `todo` and separated out of core `b9cj` into dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*, mirroring `folio/speculative-open-problems/`) per owner directive.
