---
# qou-rz0p
$schema: bean/1.0.0
title: 'qou-values (Rust): atlas Jacobian still a binary-epsilon finite difference'
status: completed
type: task
priority: normal
tags:
    - precision
    - nonexact-compute
created_at: 2026-12-11T19:05:00Z
updated_at: 2026-12-22T18:11:12Z
parent: qou-sdx0
---

The Python atlas Jacobian (computations/master_atlas_jacobian_80dps.py) is certified to all 80 serialized digits on main (6a65264f3, bean qou-zl0p). The Rust port in crates/qou-values still takes its own difference with eps = 1e-31 / 1e-28 (solvers.rs ~L1185, witness.rs ~L95). Port the verified two-pass stencil, or read the certified entries from the witness.

Done when: the Rust Jacobian agrees with master-atlas-80dps.witness.json to its serialized width, or consumes it.

Filed 2026-12-11 by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe).

Claimed 2026-12-11T19:55:00Z by thread 'Drain the strangulation milestones' (session_01VQDpPg2RGjqg4fd6gi7hFe), branch `claude/sleepy-sagan-34c977`, via a background sibling. Owner: 'do all. launch sibling'.

- 2026-12-11T21:00:00Z (thread 'Drain the strangulation milestones'): Done on PR #13529 (sibling commit 41efb97211): crates/qou-values ports the verified two-pass 4th-order stencil (MPFR); all 21 atlas rows × 3 Jacobian entries string-identical to master-atlas-80dps.witness.json at 80 digits; q0_proton_sigma < 1e-79. Also ported the owner-ruled Q_β (per-state [2]³/3, covariant n–p unit, reading R2), fixing the atlas test that already failed on main. cargo test -p qou-values 4/4. Follow-up: per-observable-100x-status witness still holds the pre-2026-12-07 Q_β (its Q_beta/m_n/Delta_pn cross-check is dropped in Rust). Close when #13529 lands.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Clear stalled milestone items, part 1" (https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE), round-5 lane R5-F6a. Re-measuring on main.

## 2026-12-22 two red tests on main found and fixed locally (session_01Qmmkt8g4fxNdSNvS5gDFek)
`cargo test -p qou-values` failed on main: n_v_ew_at still used hbar_q^2 and the old loop sign (rulings 2026-12-18, 2026-12-19), and the 100x cross-check compared Form B with the canonical Form C row (card 2026-12-15). Fix passes 4/4; PR follows #17398.

## 2026-12-22 (PR #17401)
The Rust Jacobian port is on main (PR #13529). The crate's tests were red for two later reasons, fixed in #17401 (4 of 4 pass). Complete when it merges.
(thread "Clear stalled milestone items, part 1", session https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE)

2026-12-22: the qou-values fix is PR #17401 (another thread). It is the same fix as the one drafted here, so no second PR.

2026-12-22T18:07Z: done, PR #17401 merged (60552c08fd).
