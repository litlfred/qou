---
# qou-o7c0
$schema: bean/1.0.0
title: 'A2: G1 (Xbot(s) <= Xblock(s)) is OPEN — and no enumeration can ever settle it'
status: todo
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-10-10T07:03:49Z
updated_at: 2026-12-22T10:40:00Z
parent: qou-3e6w
---

Parent epic `qou-3e6w`.  Split out of `qou-hok7` on 2026-10-10 so the arc's one *unresolved
inequality* is a bean rather than a paragraph inside a 1,967-line ledger.

## The claim

`Xbot(s) ≤ Xblock(s)` for every `s`.  It is what licenses the `e_∞` join (#7335) to substitute
`Xbot := Xblock`.

## Status: OPEN — neither proved nor refuted

## 🛑 No enumeration can ever settle it

Every table in the arc is a maximum over a **capped** class, hence a **lower** bound on its own
supremum — and a lower bound can only **refute** an inequality, never prove it.  This is the single
most important fact about G1 and it is why the arc's strategy (task A1) is to **remove G1 from the
argument** rather than prove it.

## 🛑 Its only recorded supporting evidence was an ARTIFACT

An earlier entry read *"measured EQUAL for `s ≤ 12`; top higher by `0.01982` at `s = 13`"* and
treated the second clause as a data point in G1's favour.  **It is not one.**  `Xbot` is tabulated
by enumerating bottom profiles with a cap of `BMAX = 9` **rows**.  The bottom maximisers are **flat
and long** (≈ one row per unit of `s`) where the top's are **steep and short** — at `s = 8` the top
winner is `[3,2,1,1,1]` (5 rows) and the bottom winner `[1,1,1,1,2,1,1]` (7 rows), *worth exactly
the same to all 40 digits*.  So the bottom class exhausts its row budget first, and from there
`Xbot` understates its own supremum.  Vary the cap and the break point moves with it; at **every**
setting the winner at the break uses exactly `BMAX` rows.

Past `s = 16` the bottom winner is cap-saturated, so **`s ≥ 17` is undetermined**, not settled in
the top's favour.  `s ≤ 16` covers the certified join window's argmax `s_b = 8` comfortably; it
does **not** cover the full window `s_b ≤ 27`.

## 🛑 And the one-sided sweep nearly produced a FALSE refutation

At `BMAX = 12` the **bottom overtakes the top** — which is also not a refutation, for the mirror
reason.  The comparison G1 actually asks for is **symmetric** (equal caps on both classes), and
even an equal cap is not a *fair* cap, because the two classes spend rows at different rates.
Probe checks `G1f` (the symmetric comparison) and `G1g` (the row-count asymmetry) exist for this;
the witness field is deliberately named `agreement_widest_cap_ONE_SIDED` with a `_note` saying it
is **not** a G1 verdict, so the next agent cannot read the one-sided number as one.

## Structural context worth keeping

`staircase_beta(k, L)` is **two different environments glued at a wall**, and the bottom block
straddles the junction:

    rows i ≤ k :  b0 = k + L − 1 − 2i      an AP of GAP 2   (the top edge's world)
    rows i > k :  b0 = L − 1 − i           consecutive, GAP 1   (the bottom wall)

So the two edges are **not the same problem in different coordinates**, and their agreement at
small `s` is not a symmetry of the frame.  Read from the bottom with `j = 0` the last row:
`b0(j) = j` for `j < pe`, `2j − pe` for `j ≥ pe`; `lin_w(pe, j) = pe − j` for `j < pe` else 0.

The bottom edge also carries two terms the top edge simply does not have: a one-body
`fi(β) − fi(b0)` (identically **zero** for `ap_value`, since `β ~ 2k` saturates `F`) worth up to
`eps(1) = 1.6695` per unit of displacement at the wall, and a linear cost
`lin = Σ_{i>k}(i−k)u_i` worth `ln(q₀)·lin`, reaching `1.0434` over the enumerated class.  Against
an `Xbot` of ~2.16 neither is perturbative.

## What would actually settle it

An **upper** bound on `Xbot` compared against a **lower** bound on `Xblock` — i.e. task A1's
machinery, pointed at the inequality instead of at the window.  Which is why this bean is
**low priority**: A1 makes the arc not need it.

**Do not close this bean, and do not record a capped table as a G1 verdict.**

## Round 84 Progress (PR #8393)
- Branch: `feat/round84-colourdisc-fixedratio-comptrace-zeroslope-equidcap-43c1`
- Commit 1 (code + probe): `02a557115ca6d2779725ccfdca969ee6ef80dff4`
- Commit 2 (witness): `f21ac2e565e6a27158e92746366f1616c0d9fd98` (`scriptSha256 = 930736b7600cb1fb1ca87062021ff390088ea82549e2ac7bf6e2fad10cdf9749`)

## 2026-11-22: premise check (session_01Qmmkt8qREoAzcE1YKVx5nz)
The newest Round entries here cite a PR that is open and unmerged (#8393); its Lean is not on main 3c4c98fcc. Do not build on it until merged. Status unchanged.

## 2026-11-22: applicability review (owner instruction 21:27Z; session_01Qmmkt8qREoAzcE1YKVx5nz)
Verdict: APPLIES as mathematics (REV_n / M_n combinatorics, proton-pinned eps_m, no z, no word, no colour; hok7's 2026-09 discipline check already verified this cone). Its priority follows the NEEDS-OWNER verdict on qou-3e6w: the arc's stated purpose (q-Borel gate for qou-v2om) is stale because that resummation is already a scope-(a) negative. Open; not closed.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## claim 2026-12-22

Claimed by thread "Prove the 3D binding network conjectures" (drain lane D3, qou-10v9 part 2).

## Re-measured 2026-12-22: still open, left unstaffed (claim released)

No change on main. PR #8393 merged but adds only capped tables, which cannot prove G1 (see above). Parent `qou-3e6w` records the owner ruling of 2026-11-22 (owner-rulings.md row 503, "Keep as math, drop the link"): the REV_n arc is standalone combinatorics with no downstream row, "left unstaffed on purpose (low priority); revisit only if the owner asks". Drain lane D3 therefore releases the claim without work. Do not close.
