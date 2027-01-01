---
# qcz14
$schema: bean/1.0.0
title: 'q-Collatz on ℤ[q^{±1}]: convergence of domain-stable orbits (the finite Lean gaps are all closed)'
status: todo
type: epic
priority: medium
created_at: 2026-07-25T03:10:00Z
updated_at: 2027-01-01T05:22:00Z
parent: qou-spec
targets:
    - 'conj:q-collatz'
---

**State on main 636d864766 (2026-12-27).**

**Proved: all five gaps that this epic listed** (files under `QOU/Observations/`).
- B3 and B5, the domain-stable cone and descent: `DomainStableOrbit` (`collatz_syracuse_lift.lean`) and `reaches_of_descent_of_forward` (`QCollatz.lean`).
- B4, the odd branch: `qTwoDvd_oddBranch` and `qcollatz_vTwo_increases_on_odd_branch`.
- B7, period 3: `qcollatz_period3_EEO`, `qcollatz_period3_EOO`.
- B6, no cycle up to period N: replaced by a stronger theorem for every period. `laurent_cycle_classification` (`collatz_cycle_classification.lean`) shows that every periodic orbit on `ℤ[q^{±1}]` starts at `0`, `-q^{-2}`, `q^{-1}` or `1 + q^{-1}`, with no positivity assumption.

**Proved about convergence.** Evaluation at `q = 1` sends a domain-stable orbit to the classical Syracuse orbit with the same parity word (`syracuse_of_step`). `qCollatzConvergence_of_syracuseNoDivergence` shows that `QCollatzConvergence` follows from the classical statement that no Syracuse orbit diverges. An orbit in a bounded window reaches a cycle (`reaches_cycle_of_bounded_window`). The `[2]_q`-adic valuation is not a descent measure (`vTwo_not_descent_measure`).

**What is open.** `QCollatzConvergence` (a definition, not assumed anywhere): every domain-stable orbit reaches one of the cycles above. This is `conj:q-collatz`.

**Done when** `QCollatzConvergence` is proved, or a domain-stable orbit that never reaches a cycle is given.

**Bookkeeping.**
- `qcz16` (B6) can be closed: `laurent_cycle_classification` covers every period, not only small ones.
- `cj317` can be closed or merged into `qcz7`: the class `QCollatz` that it tracks was retired on 2026-12-07.
- `qcz6` has only its convergence half left, which is `qcz7`.
- `conj:q-collatz` names three completed items in its `tracking` field (`qou-4atn`, `qou-btil`, `qou-4ocd`). It should name `qcz7`.

## Earlier description and history (superseded by the text above)

Achievable Lean chips (real work, no research breakthrough needed). Follow-up
to merged PRs #3996 + #4180. Attack in this order:
- B5 (start): bridge pos_domain_stable <-> reaches_cycle_of_descent. Cleanest via
  a generic reaches_of_descent_of_forward over any forward-invariant predicate S,
  then specialize to the domain-stable cone (forward-invariance FREE).
- B3: formalize D-infinity = domain-stable cone as a Lean predicate
  (inDomain P := qi2 | P or qi2 | P+1; domainStable P := forall k, inDomain(C^[k]P));
  prove domainStable is forward-invariant.
- B4: odd-branch valuation lemma (v_[2] of ([3]P+1)/[2]) complementing
  qTwoValuation_mul_qplus_one.
- B6: census -> Lean bridge "no positive cycle <= period N" for small N.
- B7: period-3 mixed-word exclusion (low marginal value vs the exact census).
Anti-fabrication holds: no faked mu, no faked instance.

B3+B5 DONE: QCollatz.inDomain + QCollatz.domainStable (D-infinity) formalized; domainStable_forward (forward-invariance) PROVED; reaches_of_descent_of_forward (generic, cone-abstracted) + reaches_cycle_of_descent_domainStable (hclosed discharged for free over D-infinity). All sorry-free. Remaining Tier B: B4 odd-branch valuation, B6 census->Lean, B7 period-3.

B4 DONE: qTwoDvd_oddBranch — [2]_q | ([3]_q P + 1) for q-odd P (odd branch stays in ℤ[q]), via [3]P+1 = q[2]P+(P+1). Sorry-free. Remaining: B6 census->Lean, B7 period-3 (low value).

B7 DONE: qcollatz_period3_EEO/EOO — no nontrivial period-3 cycle. EEO forces q(q^2+2q+2)P2=1, EOO forces q(q^3+q^2-1)P1=-(q^2+2q+2); both non-unit coeffs in Z[q^pm1] (units are only +-q^n), so no solution. linear_combination over generic [CommRing R] (section 7c), sorry-free (lean-direct exit 0). Periods 1-3 now ALL closed by explicit word-elimination. Remaining Tier B: only B6 census->Lean (qcz16, low marginal value). Status snapshot + reasonable-stopping-point + next-steps written into docs/audits/2026-07-18-collatz-no-cycles-multiplicative-shadow-gap.md for future agents.

STALE-REFRESH 2026-08-29. The three items this bean listed as remaining are all landed or superseded:
- B4 (odd-branch valuation) LANDED twice over: QCollatz.qTwoDvd_oddBranch (the divisibility) and collatz_vtwo_obstruction.qcollatz_vTwo_increases_on_odd_branch (the valuation direction, v_[2] increases).
- B7 (period-3) LANDED: QCollatz.qcollatz_period3_EEO and qcollatz_period3_EOO.
- B6 (census -> Lean) SUPERSEDED in substance: collatz_period4.lean covers period 4 exactly, and collatz_one_odd_family.lean proves two INFINITE families, which is strictly stronger than the 'no cycle <= period N' stamp B6 asked for. qcz16 (the B6 task) stays low/optional.
Tier B is effectively drained. The live successor is the general-word forcing (qou-gwrd).



## Reorganisation 2026-10-04

Now the epic for P2.QCOLL under UMBRELLA: open conjectures (formal mathematics only).

## Claim reset 2026-11-15

Was in-progress with no bean update since October 2026. Reset to todo by the owner-approved bean triage (same rule as the 2026-10-04 reset). Nothing in the work was judged. Re-claim it if you pick it up.


## Round 70 Update (2026-11-18T12:11:25Z)
- Addressed in PR `litlfred/qou#8466` (HEAD `57eaba11f749480e8b98e9c5a6020b79b2d5a529`, C1 `ac0018f69fff5e2dec418784b19d5c431d4ed5f3`).

## 2026-11-22T21:58:00Z: applicability review — APPLIES

Owner instruction 2026-11-22 ("reviewed for applicability ... critical analysis"). Checked against docs/coordination/owner-rulings.md on origin/main, git log since the bean's last update, and the state of every PR it cites. Tier-B parent. B1/B2 are subsumed by #8846 (see qcz19). "Census" here is the Collatz cycle census, used as negative evidence only, not the retired knot-census selection. #8466 open, unmerged.


## 2026-12-03 — tracker drain (thread "Drain the bean tracker", session https://claude.ai/code/session_0151ZZJypLeTKo9DvKHHZBmx)

Epic status in-progress -> todo. Epic itself not updated since before 2026-11-25, and after this drain it has no in-progress child (qou-n4r9's only one, qou-kb8t, was closed in the same drain). Its open children are unchanged and still open. Set back to in-progress when someone picks the epic up.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `scrapped` (preserved/merged into `b9cj`). All 5 finite Lean gaps proved under `QOU/Observations/`; remaining Collatz-level open conjectures deprecated per owner Option B (2027-01-01) with full digest preserved in `b9cj` and `folio/speculative-open-problems/`.

## Moved to Speculative Milestone `qou-spec` (2027-01-01)

Restored to `todo` and separated out of core `b9cj` into dedicated 8th milestone `qou-spec` (*Speculative & Off-Core Open Problems*, mirroring `folio/speculative-open-problems/`) per owner directive.
