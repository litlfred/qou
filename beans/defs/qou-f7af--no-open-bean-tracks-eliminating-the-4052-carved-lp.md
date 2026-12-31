---
# qou-f7af
$schema: bean/1.0.0
title: No open bean tracks eliminating the 4,052 carved LP-dual float64s — qou-ftuv closed with route 2's solver half undone
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-08-23T07:36:54Z
updated_at: 2026-12-31T16:28:37Z
parent: qou-9nnz
---


Asked directly while working `qou/augu`: *what are the carved floats, and is
anything beaned to fix them?* Answer to the second half: **no.**

## What they are

Seven field names — `x_star`, `y_star`, `y0_star`, `u_lambda_star`,
`primal_obj`, `dual_obj`, `duality_gap` — raw LP/SDP solver output.
Measured 2026-08-22:

```
carved-name floats, live tree      4,246 in 45 witnesses
  of which SHADOWED (a *_str
  full-precision companion exists)   194 in  2 witnesses
  → genuinely excused               4,052 in 45 witnesses
```

(The two shadowed files are `binding-k-solver` and
`rho-prefactor-structural-verifier`; route 2's shadow rule skips those before
the carve-out counts them, which is exactly the arithmetic
`4,246 − 194 = 4,052` the audit reports.)

Concentration, top of the list:

```
1,066  pn-alpha-lp-dual              278  frobenius-repose
  812  a-K-via-lp-dual-full          227  ak-lp-dual-quotient-probe
  158  he4-binding-k-stage2          154  binding-k-solver
```

## Why they are excused, and by whom

`qou/ftuv` (closed 2026-08-11) laid out four routes and the **owner chose two
of them**: route 2 (the `*_str` shadow rule) and then route 3 (this carve-out).
The bean records both — *"route 2 taken (owner decision)"*, *"Owner took route
3 after route 2's audit half landed"* — so the `# owner decision 2026-08-11`
comment in `witness_raw_float64_audit.py` is accurate, not self-asserted.

**CORRECTED 2026-08-23.** This bean first repeated `ftuv`'s reason — *"scipy
and Clarabel are float64 solvers, so there is no source to carry from"* —
without checking it. **The second half is false.** This project uses a Clarabel
**fork with MPFR** (`README.md`: *"not on crates.io due to Clarabel fork + MPFR
system deps"*), and `clarabel-operator-selection-lp`, built here and run
against scipy, returns all six fields with `*_str` companions at ~52 digits.
Full correction in `qou/ftuv`.

What survives: `scipy.linprog` **is** f64, and `aK_via_lp_dual_full.py` passes
`backend="scipy"` explicitly — so the excused fields are f64 because of a
backend *choice*, not a solver limitation. And `to_dict()`'s objection stands:
56 producers do arithmetic on those values (`sum(r["y_star"] …)`,
`r["duality_gap"] < 1e-6`), so replacing them with strings would break readers
*silently* — which is why the `*_str` companion shape, not stringification, is
the route that works.

## The gap

The only route that would actually remove them is **route 2's solver half** —
build `clarabel-operator-selection-lp` and move onto an MPFR backend. `ftuv`
records it as *"Not taken, and no longer needed for the gate … Left undone
deliberately"*, then closed. So:

- the carve-out is permanent unless someone reopens the question;
- **nothing tracks reopening it**; and
- the ratchet reports the excused count every run, so the number grows quietly
  as new LP witnesses land. It went 3,661 → 4,052 in one afternoon of `augu`
  work — legitimately (duals that should always have been emitted), but with
  no ceiling and no owner looking at the total.

`ftuv` itself anticipated the shape: *"A carve-out that cannot be seen is
indistinguishable from a hole."* It is seen. What is missing is anyone
deciding whether it should ever close.

## Not claimed

That the carve-out is wrong. The reasoning behind it is sound and the
alternative was measured and rejected on evidence. This bean exists so the
*absence of a plan to retire it* is tracked rather than implied by a closed
bean's parenthesis.

## Next

- [ ] The premise question is settled — see `qou/ftuv`. The MPFR backend
      exists, builds, cross-checks against scipy, and already emits the `*_str`
      companions route 2's shadow rule recognises. **Retiring the carve-out on
      the LP path needs a default-backend switch, not new machinery.**
- [ ] Correct the premise in `witness_raw_float64_audit.py`'s carve-out
      comment. It states as fact something a sibling binary had already
      contradicted for ten days, and it is now the canonical source future
      readers will trust — the outcome `ftuv`'s own process note tried to
      prevent.
- [ ] Either way, consider a ceiling or a per-witness cap on the excused
      count, so growth is a decision rather than a side effect.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.



## 2026-12-15 — re-measured (milestone drain qou-sfms, round 2, batch compute-binding)
computations/witness_raw_float64_audit.py on main 088284e8f4: LP-dual carve-out excused = 254 fields in 19 witnesses (was 4,052 in 45 on 2026-08-22). The remaining fix is still route 2's solver half (MPFR Clarabel backend, *_str companions), a build-and-migrate project rather than a chore. Status unchanged; this bean is the tracker the title says was missing.


2026-12-15 progress (thread Reconcile the compute and accuracy backlog): PRs #14766 (merged), #14775, #14788, #14793, #14802, #14812, #14818, #14827 cover bond-graph, nucleus SDP, h2 LP, he3 pair-knot (verdict flip, bean qou-c76x), rho_k gg trajectory, gap-A1 (mpf print crash fixed), option-B proton chain + borromean axial (pyhecke provenance() now aliases SDP strings under LP names). Remaining: deuteron-real-sdp phase B (raw scipy-highs LP with equality rows, needs an exact equality-row LP; bean qou-ftuv) and deuteron-from-scratch-ledger S4 (f64 SDP); whitehead-saddle x_star=0.25 is a name false positive (not LP output); angle-structure LP probe copies borromean-axial duality_gap 0.0. Two probes (lpdual-active-set-vs-edge-set-negative, qbk2-reeb-vs-lp-dual-active-channel) crash on main because deuteron-real-sdp's LP now has all 11 channels active (was 4 inactive) since #14420; their premises need re-reading, not a float fix.


2026-12-15 later: #14812, #14818, #14827, #14835, #14849 (exact equality-row LP exact_lp.bounded_lp_min + deuteron phase B, owner card option A restated AppliedDeuteronRealSDP.lean prose), #14859 and #14905 merged. LP-dual migration backlog drained; remaining carve-out = 2 reviewed name collisions (LP_DUAL_NAME_COLLISIONS). Two probes that crash on the convention-D active set are bean qou-ncyx (content).


2026-12-15 later: q0-anchor follow-ups from this thread: #15032 (bpp stamp), #15036 (straddle audit pin-free fix, qou-dld9), #15039 + #15043 (qou-po7i ratchet and manifest regen). Logged in detail on qou-po7i.

## 2026-12-31 — Verified Closed

Verified closed on `origin/main` (`f5c90ea0fc0a`): PRs `#14812`, `#14818`, `#14827`, `#14835`, `#14849`, `#14859`, and `#14905` merged, and `computations/witness_raw_float64_audit.py:264` confirms `LP_DUAL_NAME_COLLISIONS = {}` (*Emptied with the carve-out (2026-12-22)*), draining the entire carved LP-dual float64 backlog to zero.
