---
# qou-b56c
$schema: bean/1.0.0
title: 'bpp-a-dependence-bound: 4 assertions fail on main'
status: completed
type: bug
priority: normal
tags:
    - stabilization
created_at: 2026-12-22T21:40:00Z
updated_at: 2026-12-24T11:41:00Z
parent: qou-agvb
---

computations/probes/bpp_a_dependence_bound_probe.py exits 1. kappa_A3 is 16.91, not the committed 3.45, and the two constructions are 372% apart, not 3.6%. allPassed is false. The witness was already stale at the history root (705609d9ac2), so no commit in history moves it. Decide whether the probe or its old conclusion is wrong.

Found while tracing moved values for qou-agvb; details are in /mnt/project-files/moved-results-2026-12-22/README.md (section 3). Do not refresh the witness until the producer is fixed.

- **2026-12-23T10:07:00Z (antigravity swarm):** Claimed (`todo -> in-progress`) by Worker 5 (branch `antigravity/b56c-bpp-a-dependence-bound-2026-12-23`): diagnose `computations/probes/bpp_a_dependence_bound_probe.py` (`kappa_A3 = 16.91` vs committed `3.45`, 372% vs 3.6%) and determine whether the producer has a bug or the old conclusion was superseded by production changes.

## 2026-12-23T10:10:00Z — Forensic Root Cause (Antigravity Swarm Worker 5) — Genuine Upstream Ruling Refutation (NOT a producer bug); releasing claim for owner ruling

- **Root cause:** `computations/probes/bpp_a_dependence_bound_probe.py` (2026-09-03) reads `B_trace = computations/charge-coulomb-tn3he-derived.witness.json["data"]["B_pp_strong_MeV"]` and compares it against the Sec. 10a chain log-bond `B_chain = -alpha * ln(z) = 2.0507096923814336856 MeV`.
- **Owner ruling `qou-hu1f`** (2026-09-05, `7db032fb482`, documented in `computations/charge_coulomb_tn3he_derived.py:87-91` and `docs/audits/2026-12-15-bpp-rebaseline-ruled-ordering.md`) changed `atom_braid_word_3A` from `intra_order="grouped"` (`sigma_0^3 sigma_1^-3`) to `intra_order="borromean"` (`(sigma_0 sigma_1^-1)^3`). Refreshing `charge-coulomb-tn3he-derived.witness.json` on 2026-12-16 (`8c9c1828398`) shifted the difference-form `B_pp_strong_MeV` by an exact factor of **4.8991x**:
  - Pre-ruling (`grouped`): `B_pp_strong_MeV = 2.128360945757083 MeV` -> `rel = 3.648%`, `kappa_A3 = 3.45165`, `kappa(A>=7) in [1.7380, 2.4983]`, `drop = 27.62%`
  - Post-ruling (`borromean`): `B_pp_strong_MeV = 0.434439378944358 MeV` -> `rel = 372.036%`, `kappa_A3 = 16.909978` (`3.45165 * 4.8991`), `kappa(A>=7) in [8.5146, 12.2395]`, `drop = 27.62%` (unchanged)
- **Already explicitly superseded** by the 2026-12-15 `qou-gcmn` owner rulings (`docs/audits/2026-12-15-bpp-rebaseline-ruled-ordering.md` #14922, `docs/audits/2026-12-15-kappa-ratio-form-markov.md`, `computations/probes/bpp_higher_a_sparse_probe.py`, `computations/probes/bpp_log_ratio_markov_probe.py` — which proved the log-ratio bond is exact & ordering-independent while withdrawing the first branch of `bpp_a_dependence_bound_probe.py`).
- **Citations:** `0` blocks in `folio/` cite `bpp-a-dependence-bound` or `bpp_a_dependence_bound_probe.py`; only `docs/audits/2026-12-15-kappa-ratio-form-markov.md:23` (unchanged chain bond), `docs/coordination/owner-rulings.md:1836`, and 3 successor probes in `computations/`.
- **Action taken:** Left producer & witness unmodified (zero assertion weakening). Released `in-progress -> todo` pending owner decision: **(a)** retire `bpp_a_dependence_bound_probe.py` to `fsh-guts` as superseded by `bpp_higher_a_sparse_probe.py` + `bpp_log_ratio_markov_probe.py`, or **(b)** re-baseline it to compare against the ordering-independent log-ratio bond.



## 2026-12-24 01:27Z owner answer, claimed
litlfred chose "Retire it" on the card in 'Derive the strong binding terms', and that thread is doing the work. Do not reassign.

## 2026-12-24 11:41Z — closed post-merge (qou-bstl audit)
Verified landed on `origin/main` (`c02fe860a7a`) via merged PR #18621 (`eb1151d72a5`, closes #18620): per owner ruling ('Retire it'), `computations/probes/bpp_a_dependence_bound_probe.py` and its witness are retired to `fsh-guts/deprecated/computations/probes/` and absent from `origin/main`.
