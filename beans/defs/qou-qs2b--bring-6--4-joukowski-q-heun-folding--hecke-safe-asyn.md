---
# qou-qs2b
$schema: bean/1.0.0
title: 'Bring 6->4 Joukowski q-Heun folding, Hecke-safe asynchronous kite frontier and Lawvere causal quasimetric'
status: todo
type: task
priority: normal
parent: qou-spz0
created_at: 2026-12-08T19:02:38Z
updated_at: 2026-12-27T04:20:00Z
---

Scrubbed `qspacetime` Block B: formalize `QOU/BringsSurface/BringJoukowskiQHeun.lean` (`P_6(z)^2 = z^6 (W-2)(W+2)(W-W_1)^2(W-W_2)^2` + rank-2 cyclic elimination to Takemura `q`-Heun) and `QOU/Core/AsynchronousEventQuasimetric.lean` (parameterized over any strand-supported `R_N`-algebra `A` with far-commutativity so 3-row Hecke `H_n` baryons survive alongside `TL_n`; genuine weighted-DAG `WithTop Q` path-infimum triangle inequality, chiral asymmetry, and Cauchy-distributor gap); record open `Delta beta_1(H_v)` accessory-holonomy map.

Owner-approved scope & prior-art additions (2026-12-08):
- (a) Running $R[z, z^{-1}]$ Joukowski $W = z + z^{-1}$ worked `ex:*` block;
- (b) CRM Theorem A (`[CommRing R]` Askey–Wilson $AW(3) \to q$-Heun operator realization, `baseilhac-martin-vinet-zhedanov2019`);
- (c) Rostov/UNC/Arizona/BGU/CRM prior art: `karapetiants-samko2001`, `rabinovich1996`, `yudovich1991`, `tarasov-varchenko1997`, `felder-varchenko1996`, `cherednik1991`/`cherednik1992`/`cherednik1995`, `kim2005-motivic-siegel`, `livsic-kravitsky-markus-vinnikov1995`, `levi-winternitz2006`, `ridout-saint-aubin2014`, `adams-harnad-hurtubise1990`.

Additional verified outside literature & Stage-`T0`/`T2` anchors (2026-12-08):
- `baseilhac-tsujimoto-vinet-zhedanov2019` (`arXiv:1811.11407`, *AHP* 20:3091–3112 — Stage-`T2` `[CommRing R]` central $AW(3)$ Casimir trace map for $\Delta\beta_1(H_v)$);
- `takemura2017-qheun` / `takemura2019` (`arXiv:1903.02415`), `sakai2001`, `narasimhan-seshadri1965`;
- `nikolic2017` (`arXiv:1712.00560` — Stage-`T0` $(\mathrm{WithBot}\,\mathbb{Q}, \le, +)$ $(\sup,+)$ Lorentzian proper-time enrichment dual to $(\mathrm{WithTop}\,\mathbb{Q}, \ge, +)$), `grandis2026` (`arXiv:2605.18088`), `blanchard-frohlich-schubnel2016`;
- `ram2006`, `schwer2006`, and `kapovich-leeb-millson2008` ($\mathbb{Z}$-linear Weyl-chamber fusion cone filter).

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: math: gist formalisation. Verdict: open; math, goes on theme card G. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-19 narrowing (thread "Close Lean backing gaps and formalise gists")

Already on main in `QOU/Spacetime/OpenInterfaceClosures.lean` (T2, sorry-free): `bring_joukowski_bar_folding` (2 + 4 → 4 bar-quotient folding) and `takemura_q_heun_accessory_shift_and_bijection`, which gives the kite-head accessory shift Δβ₁(c₁, c₂) = −(q + q⁻¹)(c₁ + c₂), invertible when q + q⁻¹ is a unit. So the "open Δβ₁(H_v) accessory-holonomy map" is settled for the (2,1) kite head.
Still open: (a) the explicit factorisation P_6(z)² = z⁶(W−2)(W+2)(W−W₁)²(W−W₂)² and the rank-2 cyclic elimination to Takemura form; (b) `AsynchronousEventQuasimetric` (no file on main). The gist text was not fetchable from here (gist API is outside the session's repo scope), so (a) needs W₁, W₂ from the gist before it can be stated.

## 2026-12-19 — bean hygiene (qou-w3yy)

Front matter carried `id: qou-qs2b`, which beans does not read, in place of the `# qou-qs2b` line; replaced (no other change).

## 2026-12-27 premise found false (geometry audit, epic qou-geoc, item qou-geoq)

The factorisation `P_6 = z^6 (W−2)(W+2)(W−W_1)^2(W−W_2)^2` in this bean assumes ±1 are branch points. They are not: the discriminant of the colour cubic is −z³(16W³ + 24W² − 13W + 2) with W = z + 1/z, so the six points form three reciprocal pairs. Do not formalise it as written; the correction is in qou-geoq and waits for litlfred. The other parts of this bean are not affected.
