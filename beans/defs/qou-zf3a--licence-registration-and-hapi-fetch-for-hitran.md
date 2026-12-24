---
# qou-zf3a
$schema: bean/1.0.0
title: Licence, registration and HAPI fetch for HITRAN
status: todo
type: task
priority: normal
tags:
    - zero-fit-benchmarks
created_at: 2026-12-11T19:20:00Z
updated_at: 2026-12-23T16:00:40Z
parent: qou-zfe3
---

Process task. HITRANonline account (Carl's), HAPI download of H2O, H2, D2, CO, CO2, CH4, O2 lines to a local or private
store; commit only cited comparison tables. Record the citation policy in the preregistration.

Preregistration rule: see milestone qou-zfm0.


## Note 2026-12-19 (zfm0 drain), not run
Observable, pass bar and the missing input are fixed in computations/benchmarks/PREREGISTRATION_blocked_zfm0.md (commit 5789165b6, branch claude/project-thread-847z3v). Not run: the QOU input named there does not exist yet.

## Narrowed 2026-12-19
See docs/audits/2026-12-19-zfm0-blocked-narrowing.md (branch claude/project-thread-847z3v) for the literature and the narrowed blocker of this bean.

_2026-12-22T11:58:12Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — re-check (lane D2-10v9-part1, new queue; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
**Needs the owner, released.** The fetch needs a HITRANonline account, and the bean names it as the owner's (registration plus acceptance of the HITRAN terms of use are personal). An agent cannot sign up for it. Also, the 2026-12-19 note says the QOU input the comparison needs does not exist yet, so nothing is lost by waiting. Owner step: register at hitran.org and say where the HAPI line files may be stored.
Checked against qou `main` at `2a1c31ee84`.

_2026-12-22T15:17:15Z_ — Claimed by claude/project-thread-y44opg (drain round 4, lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg).

## 2026-12-22 — published tables in, fetch ready (lane D2-10v9-part1; https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
Owner tapped "Use published line tables". PR litlfred/qou#17345 (issue #17344), head 24024eb40f: CO2 and CH4 NIST WebBook fundamentals join the existing H2O/H2/D2/CO/O2 files; scripts/hitran-fetch.sh (HITRAN API v2, key from HITRAN_API_KEY or a hidden prompt, private store ~/space_cats/hitran-data, manifest with hashes); computations/benchmarks/hitran/README.md (plan, owner steps, citation HITRAN2024 + per-line sources + HAPI). D2 is not in HITRAN. **Stays open:** the owner's free account and one run of the script; then build cited comparison tables from the manifest's files.
Checked against qou `main` at `b8421f26e5`.

## 2026-12-22 — prep merged; stays open (https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
PR litlfred/qou#17345 merged 16:22Z: published NIST/Shimanouchi line constants for CO2 and CH4, scripts/hitran-fetch.{py,sh}, and computations/benchmarks/hitran/README.md. Remaining: the owner makes a free HITRAN account and runs ./scripts/hitran-fetch.sh with HITRAN_API_KEY set; then compare against the fetched lines.

## 2026-12-23 — parked by owner card (https://claude.ai/code/session_01Qmmkt7RJdYHrpgmKHJvLSg)
Owner card 15:58Z (cmsg_01H9cBvdoT3vcjHkS7QAyTqgPMbkz2dgYv8Z7VYVQMFA3s): "Keep tables, park the account". Published NIST/Shimanouchi tables stay in use; no HITRAN account for now. Reopen when a QOU route predicts molecular lines (watch qou-zf1e anharmonic ladder, qou-zf3f, qou-zf1d, qou-zf1f). Script scripts/hitran-fetch.sh is ready on main.
