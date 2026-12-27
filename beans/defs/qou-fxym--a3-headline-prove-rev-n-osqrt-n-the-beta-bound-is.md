---
# qou-fxym
$schema: bean/1.0.0
title: 'A3 (headline): prove REV_n = O(sqrt n) — the beta-bound is the weak step, not the (l,W) reduction'
status: todo
type: task
priority: high
tags:
    - reorg-2026-10-04
created_at: 2026-10-10T07:03:49Z
updated_at: 2026-12-15T05:30:00Z
parent: qou-3e6w
---

Parent epic `qou-3e6w`.  **This is the arc's headline problem**, and it has been untouched by every
tranche since 2026-09-13 — each of which says so explicitly in `qou-hok7`.  Split out on
2026-10-10 so it stops being a closing caveat on other people's work.

## The claim to prove

`REV_n = O(√n)` — equivalently, `M_n ≤ e_∞·√(2n) + o(√n)`, with `e_∞` the certified constant of
#7335/#7349.  `REV_n` is the **free energy over partition shapes**: energy = excess hook length,
entropy = shape multiplicity.

## What is established

- The `Θ(√n)` **coefficient is identified**: `A√2` with `A = e_∞` (#7294).
- `e_∞` has a **value** and, since #7349, is a **maximum over a proved window** rather than a
  search result: `2.43929645512078402706542884314` at `(s_t, s_b) = (8,8)`, window `s ≤ 27`.
- `deg Z_n` is **derived in closed form** (2026-09-07), and the exact divisor is `q^{deg_n}`,
  computable cheaply at any `n` by the max-plus route.
- `log p(n) ~ π√(2n/3) = 2.5651√n` is itself `Θ(√n)`, measured to `n = 4000`.
- **The `(ℓ,W)` reduction is TIGHT** (#7081) — Jensen is optimal per distance class and the
  inter-class coupling factor *shrinks* with `ℓ` (1.208 at `ℓ=8` → 1.072 at `ℓ=60`; 1.128 at the
  maximiser's `ℓ=22`, i.e. 8.2 % of `B` against a ~3× gap).

## 🛑 The honest status of the bound itself

**Sub-linearity is MEASURED over `n ≤ 44`, not proved.**  Nothing in the arc proves it.

**And I diagnosed the weak step backwards once; the correction is the finding.**  The `(ℓ,W)`
reduction being tight means the loss is *not* there — so the **β-bound of #7070 is itself the weak
step**.  The reduction is a faithful instrument, and what it faithfully reports is that the thing
feeding it is loose.

## 🛑 The data cannot distinguish `√n` from `n^{3/4}` (2026-09-07)

Measured, with a control I ran because the inference was tempting: with `α = 1/8`, `C·α = 0.771`
far exceeds what the composition allows — **and `n ≤ 40` sits below the peak of the very statistic
being read**, so the exponent read off it is not the asymptotic exponent.  I refused that
inference; do not re-draw it.

The discriminator is the sibling bean **`qou-0ie7`** (the dropped `Σβ = n + ℓ(ℓ−1)/2` constraint),
which is the one remaining relaxation of size and is a *fresh formulation*, not another bound on
the same object.

## Four routes already tried, all through MOMENTS, all failed

Recorded in `qou-hok7` (2026-09-06, "Four routes to REV closed").  **The suggested attack is to
stop going through moments.**  Three further conjectures of mine on the Jensen step were refuted
in #7093, and the reformulation that survived is worth reusing: write the `β`'s by their partial
gap sums, which makes the object the **ground state of a one-dimensional repulsive gas with hard
walls**.  That is what to bound.

## Formalize-first note

Per the repo's §"Formalize-first probe discipline": this is exactly a *wide/expensive search over
a hypothesis class*, so find the invariant the whole class must satisfy before scanning again.
The `e_∞` leg's own history is the precedent — the concave-relaxation + supergradient certificate
replaced an unenumerable 1e10-block search with a 27-wide proved window.

**Do not close this bean** — its subject is an open conjecture.  And do not report a measured
exponent as a proved one.


## 2026-10-11 — the SHARP COEFFICIENT is proved as an upper bound: `M_n ≤ A√(2n) + O(n^{1/4})`

### 🛑 First, this bean's title and claim are stale and garbled — read before acting on them

- **`REV_n = O(√n)` is already a theorem.** #7185 (2026-09-11, `qou-0ie7`;
  `HookSumRowTangentBound.lean`, sorry-free) proved `M_n ≤ (C + L/2)√(2n) + C²/(2L) − C` and
  hence `REV_n ≤ 11.37√n + 176.3`. This bean was split out on 2026-10-10 from `qou-hok7`'s
  2026-09-07 text and carried the pre-#7185 framing forward. The open item was never "O(√n)" after
  2026-09-11; it was the **coefficient** of the upper bound.
- **"`M_n ≤ e_∞·√(2n)`, with `A = e_∞`" conflates two constants.** `A = Σ_j ε(2j−1) = 3.6034` is
  the coefficient (`lim M_n/√(2n) = A`, measured #7294); `e_∞ = 2.43930` is the **additive**
  excess over the staircase in the conjectured `M_n = A√(2n+1/4) − A/2 − B − C + e_∞ + o(1)`
  (hok7, 2026-09-13). `e_∞·√(2n)` is neither. The same conflation is in epic `qou-3e6w`'s
  "settled" list ("`e_∞ = A` is a k-free constant"). Not edited there — flagged here.

### What is now PROVED (modulo one numerically-verified attainment, below)

    M_n  ≤  A√(2n) + (A + c)(2n)^{1/4} + K₀          for every n ≥ 1,

    c  = Σ_k |ε'(2k)|√(2k) = 1.531799066065797,   |ε'(x)| = 2L/(q₀^{2x} − 1)
    K₀ = S₂ + c²/(2L) + c/2 + (A + c/2)²/L = 201.636,   S₂ = Σ_k k ε(2k) = 6.662469

**Consequence: `limsup M_n/√(2n) ≤ A`.** With the staircase (`V(δ_k) = Ak − B − F(n) + rem_k`,
exact) this is `lim M_n/√(2n) = A` along triangular `n` — the coefficient #7294 measured is now
proved on both sides there. The `[A√2, C√2]` bracket of #7286 is closed at its lower end.

**The argument (no moments, no Jensen, no `(ℓ,W)` summary).** In β-coordinates with
`t_i = β_i − m_i`, `m_i = ℓ + ½ − 2i`:

1. **Tangent lines per neighbour order.** `β_i − β_{i+k} − 2k = t_i − t_{i+k}`, so convexity of ε
   at `2k` gives `P ≥ Σ_{k<ℓ}(ℓ−k)ε(2k) − Σ_k |ε'(2k)|Δ_k(t)`, `Δ_k(v) = Σ_i (v_i − v_{i+k})`.
   With `F(β_i) ≤ C`: `Σ_c ε(h) ≤ ℓA + S₂ + Σ_k|ε'(2k)|Δ_k(t)`. This is #7185's step with the
   pair term **kept** instead of discarded.
2. **The hard-wall reference — this is the one-dimensional repulsive gas with walls the bean asked
   for.** An ℓ-row partition is `t ≥ w`, `w_i = i + ½` (the wall `β_ℓ ≥ 1`), `Σt = n + ℓ²/2`, and
   `2H = Σt² − Σm²` (#7294). Its ground state over the reals is the water-filling
   `p_i = max(τ, w_i)`. Three facts: **(Pythagoras)** `Σt² ≥ Σp² + ‖t−p‖²`; **(monotone)** `p`
   is nondecreasing so `Δ_k(p) ≤ 0` — the ground state widens no mean neighbour distance and loses
   nothing on the pair term; **(rounding)** rounding `p`'s flat part to the half-integer grid is a
   feasible ℓ-row partition, so `2(H − H_ℓ^min) ≥ max(0, ‖t−p‖² − ℓ/4)`.
   Then `Δ_k(t) ≤ Δ_k(t−p) ≤ √(2k)‖t−p‖` (Cauchy–Schwarz) and the pair-term loss is `≤ c·y`,
   `y = ‖t−p‖`, **paid by the within-row-count energy**: `sup_y [cy − (L/2)max(0,y²−ℓ/4)] ≤
   (c/2)√ℓ + c²/(2L)`.
3. **Row count.** For `ℓ ≤ √(2n)`, `ℓA ≤ A√(2n)` with no energy at all. For `ℓ > √(2n)`, #7185's
   `2(H_ℓ^min − H_min) ≥ (ℓ−k)² − r` with `r ≤ k` costs `A√k + A²/L`.

**Why the error is `O(n^{1/4})` and not `O(1)`, and why the earlier routes stalled.** The only
Θ(ℓ) quantity left is the integrality defect `ℓ/4` of rounding the water-fill to the half-integer
grid; through the trade-off it costs `√ℓ ~ n^{1/4}`. #7185's `r/2` defect is the same object one
level up and costs `A√r` here instead of `Lr/2`. The four moment routes and #7070's `(ℓ,W)` route
bounded the energy without the hard wall. The wall-free completed-square floor (my computation,
this session) is `Q(ℓ) = n²/ℓ + nℓ − ℓ³/12 + ℓ/12`, which has ZERO curvature at `ℓ = √(2n)` and
falls cubically past it — the same kind of failure as #7081's `Ĥ` ("negative energy no shape
has"), though `Ĥ` is a different Cauchy–Schwarz and I have not checked they coincide. The wall is what makes the reference monotone,
and monotonicity is what makes the pair-term loss vanish at the reference.

### Evidence

- Probe `computations/deltalambda/rev_sharp_coefficient_upper_bound_probe.py`, **8/8**, 31.6 s;
  witness `computations/rev-sharp-coefficient-upper-bound.witness.json`. Every step checked on
  **all 28,628 partitions with n ≤ 30**, exact rationals for (b), (d1)–(d4), (e): 0 violations each;
  the rounding excess reaches its bound `ℓ/4` exactly (so the `ℓ/4` is tight, not slack). The
  tangent pair bound has min slack exactly 0 (on staircases). The per-shape assembled chain holds
  on all 28,628 shapes; exact `M_n ≤ U(n) ≤` closed form for n = 1..40 (full scan, 37,338 shapes at
  n = 40, `M_40 = 19.7497` matching the arc's recorded value).
- Rate of the proved bound `U(n)` (closed form, no enumeration):
  `U/√(2n)` = 8.62, 5.23, 4.15, 3.81, 3.70, 3.66, 3.63, 3.62, **3.614** at n = 1e2..1e10, → `A =
  3.6034`. **The approach is slow** (+0.30 % at 1e10), as an `n^{−1/4}` correction must be. At
  reachable `n` it is far above the truth (U(40) = 103.5 vs M_40 = 19.7; #7185's bound there is
  232.0) — it is an asymptotic statement, not a numerical tool.
- Lean `folio/quantum-observable-universe/lean/QOU/BraidKnot/HardWallProjection.lean`, 4
  declarations, 0 sorry, `lean -DautoImplicit=false -s 65536` exit 0, `#print axioms` =
  `[propext, Classical.choice, Quot.sound]` on all four: `waterfill_pythagoras`,
  `shiftDiff_nonpos_of_monotone`, `shiftDiff_le_of_reference`, `linear_sub_excess_le`. Generic
  ordered ring/field (§7c). Imports Mathlib only; wired into `QOU.BraidKnot`.

### What is NOT established — scope it exactly

- **The assembly is not in Lean.** The four lemmas are the non-trivial order-theoretic steps; the
  composition (tangent-line pair bound on ε, the β/t bookkeeping, the water-fill's explicit form
  and rounding feasibility) is verified per shape by the probe, not formalised.
- **Attainment `H(λ⁺) = P_k + r(k+1)`** — inherited from #7185's step (e); only `H_min(n) ≤ H(λ⁺)`
  is used, which is attainment by `λ⁺`. Verified exactly for n ≤ 30 here and in #7185, not in Lean.
- **The lower half at non-triangular `n`.** `liminf M_n/√(2n) ≥ A` is proved along triangular `n`
  only (staircase). For general `n` it follows from `H(λ⁺) = H_min(n)` exactly (verified, not
  proved); from the tangent bound alone `λ⁺`'s energy is only `≤ Lr/2`.
- **NOT `e_∞`.** The conjecture `M_n = A√(2n+1/4) + κ + o(1)` (κ = −10.72317, i.e. `e_n → e_∞`
  and the excess BOUNDED) needs the error `O(1)`; this argument gives `O(n^{1/4})`. Boundedness of
  `e_n` remains MEASURED (to n = 3916, #7294), not proved.
- **REV_n's coefficient.** `REV_n ≤ M_n + log p(n)` now gives `REV_n ≤ (A√2 + π√(2/3))√n + o(√n)
  = 7.661√n + o(√n)` (was 11.37); the entropy term is not sharp, so this is not REV's coefficient.

### Next step (judgement, not finding)

The O(1) target is now a precise statement about **one** defect: the `y`-trade-off charges the
pair loss linearly in `y` against an energy with a `ℓ/4` integer floor. To reach O(1), replace
`c·y` by the **integer** loss — at the rounded water-fill `q` (not `p`), `Δ_k(q) ≤ 0` still holds
(`q` is monotone), and `Σt² − Σq²` is the true excess over `H_ℓ^min`; what fails is Pythagoras at
`q` (it is not a projection). A discrete Pythagoras on the half-integer lattice (an L♮-convex
quadratic, where the integer minimiser does satisfy a local-optimality certificate — Murota 2003
Ch. 7, the same machinery as #7669's `Xbot` certificate) is the natural candidate. If it holds with
an O(1) defect, the argument gives `M_n ≤ A√(2n) + O(1)`, i.e. `e_n` BOUNDED — the headline that
`e_∞` presupposes.

**Do not close this bean** — the O(1) (bounded-excess) statement is still a conjecture, and this
bean's own title is superseded rather than settled by this entry.

## 2026-10-11 (later) — the excess is BOUNDED ABOVE: `M_n ≤ A√(2n) + K₂` for every `n ≥ 1`

**Claim.** `e_n := M_n − A√(2n) ≤ K₂ = S₂ + K₁ + J − ε(1) = 85.36625301668` for every `n ≥ 1`. The
constants are explicit convergent sums in `q₀`, and nothing is fitted:

| constant | value |
|---|---|
| `c₀ = Σ_k ∣ε'(2k)∣` | 0.77707 |
| `c₁ = 2Σ_k k∣ε'(2k)∣` | 3.45865 |
| `K₁ = c₁ + c₀c₁/(2L)` | 16.3377 |
| `J = (A + L/2)²/(2L)` | 64.0356 |
| `S₂ = Σ_k k·ε(2k)` | 6.66247 |

This is what the previous entry called the next step. Both sources of its `O(n^{1/4})` turned out
to be slack in the argument, and each one is removed by one discrete statement.

1. **Integrality defect (the ℓ/4).**
   - Compare `t` with the **rounded** water-fill `q`, not with the continuous `p`. Here
     `q = max(w, c)`, where `c` takes values in `{a, a+1}`, sorted ascending.
   - **Is `q` a valid reference?** Yes. `q` is nondecreasing with steps of at most 1, so it is a
     genuine ℓ-row partition, and `Δ_k(q) ≤ 0`.
   - **What the exchange inequality gives.**
     - Every ℓ-row `t` with the same sum has `tᵢ < qᵢ` only where `qᵢ ≤ a+1`, and `a ≤ q`
       holds everywhere.
     - From this: `Σt² ≥ Σq² + Σdᵢ² − Σ∣dᵢ∣`, where `d = t − q` is an integer vector.
   - **Where the Lean result comes in.** This is the discrete Pythagoras, proved as Lean
     `rounded_pythagoras` (stated with no projection and no integrality).
   - It also proves that `q` attains `H_ℓ^min`.
   - **The loss is separable.**
     - `Δ_k(d)` reduces to the first `m_k` coordinates minus the last `m_k`, with
       `m_k = min(k, ℓ−k)`, because the middle cancels.
     - So the loss is at most `Σᵢ ωᵢ∣dᵢ∣`, with `Σωᵢ ≤ c₁` and `ωᵢ ≤ c₀`.
   - **The trade-off per coordinate.** On the integer grid, `ωx − (L/2)(x² − x) ≤ ω + ω²/(2L)`
     (Lean `int_tradeoff`). Summed over coordinates this is `K₁`, so no `√ℓ` survives.
2. **Row-count slack (the `−r`).**
   - **The key identity.** `H(λ) = Σ_{(i,j)∈λ}(i+j−1)`, i.e. `n(λ) + n(λ') + n`. So `H` is linear
     in the anti-diagonal counts `a_d`.
   - **Diagonal exchange** (Lean `diagonal_exchange`):
     `Σ(a_d − o_d)d ≥ Σ_{d≥k+2} a_d(d−k−1)`, measured against the greedy fill `o`.
   - **What it gives for ℓ-row shapes.** An ℓ-row shape has a cell on every diagonal `d ≤ ℓ` (its
     first column). Hence `H − H_min ≥ T_{ℓ−k−1}`. This replaces #7185's `(ℓ−k)² − r`, which let ℓ
     run `√r` rows past `k` at no cost.
   - **The extra-rows cap.** Lean `extra_rows_tradeoff` bounds `jA − (L/2)j(j−1)` by `J`.
   - **A side benefit.** The same exchange (with ℓ arbitrary) **proves** the formula
     `H_min(n) = P_k + r(k+1)` together with its attainment by `δ_k` plus `r` outer corners. That
     closes the attainment caveat carried since #7185, modulo the classical hook-sum identity.

**How the pieces combine.**
- Per shape: `Ψ(λ) ≤ ℓA + S₂ − F(n) + Σᵢ[ωᵢ∣dᵢ∣ − (L/2)(dᵢ² − ∣dᵢ∣)] − L·T_{ℓ−k−1}`.
- Applying `int_tradeoff` and `extra_rows_tradeoff`: `Ψ(λ) ≤ Ak + S₂ − F(n) + K₁ + J`.
- Finally `k < √(2n)` and `F(n) ≥ ε(1)`, which gives `K₂`.

**Evidence.**
- **Lean.** `QOU/BraidKnot/RoundedWaterfillExchange.lean` holds 4 theorems, sorry-free, over a
  generic ordered ring/field (§7c). It passes lean-direct with `-DautoImplicit=false -s 65536`,
  exit 0, and the axioms are propext / Classical.choice / Quot.sound.
- **Probe.** `computations/deltalambda/rev_bounded_excess_upper_bound_probe.py` passes **7/7** in
  33 s, with mpmath at 60 dps and exact Fractions:
  - (A)–(D) and the per-shape chain hold exactly on all 28,628 shapes with `n ≤ 30`. The minimum
    chain slack is 5.63.
  - `M_n ≤ U₂(n) ≤ Ak + const` and `e_n ≤ K₂` hold for `n ≤ 40`.
  - The witness is `computations/rev-bounded-excess-upper-bound.witness.json`.
- **Measured** `e_n` sits in [−12.83, −5.10] for `n ≤ 40`, with `e_40 = −12.48`.

**What is NOT established — scope it exactly.**
- **Upper bound only.** No `O(1)` lower bound on `e_n` for general `n` is proved.
  - The staircase gives the lower half only at triangular `n`.
  - A crude corner-adding argument loses `O(r)`.
- **Not the value, not convergence.**
  - `K₂ = 85.37` is a bound, against measured values near −12.5 and #7294's conjectured
    `κ = −10.72317` (where `M_n = A√(2n+1/4) + κ + o(1)`).
  - `e_n → κ` remains MEASURED.
  - **Do not compare `K₂` with qou-as81's `e_∞ = 2.4393`.** That constant belongs to a different
    normalisation. The bean title's "`e_∞·√(2n)`" conflates the two, as recorded in the previous
    entry.
- **The assembly is not in Lean.** Four steps are verified per shape but not formalised:
  - the tangent-line pair bound;
  - the hook-sum = cell-weight identity;
  - the explicit construction of `q` and its properties;
  - the `Δ_k` middle cancellation.

**Is this the bean's headline?** For the gate this arc serves, yes in substance:
- It gives an `O(√n)` upper bound on `M_n` with sharp coefficient and `O(1)` error, which is what
  the q-Borel convergence in `qou-v2om` needs.
- **I am still not closing the bean.** The two-sided `e_n = O(1)` and the limit `κ` are still open
  conjectures in its scope (directive 13a).

**Next step (judgement).**
- The cheap target is the lower half: `M_n ≥ A√(2n) − O(1)` at non-triangular `n`.
  - Try a shape that interpolates between `δ_k` and `δ_{k+1}` with `O(1)` pair-term cost, rather
    than adding corners one at a time.
- After that, formalise the assembly, starting with the hook-sum = cell-weight identity.

## 2026-10-12 — the excess is BOUNDED BELOW too: `e_n ≥ −K₃ = −21.955` for every `n ≥ 1`

(Stream 4 of #7735, session_01PmZzY27QHceKGXwNivRt64; owner said "go" after #7731.)

**Claim.** `e_n = M_n − A√(2n) ≥ −K₃`, with `K₃ = 3A/2 + 2B + C = 21.95521059677760`,
where `B = Σ_{m≥0} m·ε(2m+1) = 5.18936914405934`, `C = Σ ε(m) = 6.17140572007914`. With #7731:

    −21.955 ≤ e_n ≤ 85.366     for every n ≥ 1,

i.e. **`M_n = A√(2n) + O(1)` two-sided.** Measured `e_n ∈ [−12.83, −5.10]` for `n ≤ 40` sits inside.

**The shape.** For `n = T_k + r` take `λ_{k,r}` = `δ_k` with one outer corner on each of its
**top `r` rows** = `δ_{k+1}` with row `r+1` deleted. Its β-set is the odd block
`{1,3,…,2m−1}` (`m = k−r`) plus the even block `{2m+2,…,2k}`.

**Why one corner at a time fails, and why this doesn't.** A single corner costs
`2(A−E₂) − ε(1) = 0.4012`, so corners added independently lose `O(r)`. On the top `r` rows
each pair of corners creates one doubly-shifted cell, whose loss is short of the two single
losses by a second difference of ε; summed over gaps,
`Σ_g [ε(2g−1) − 2ε(2g) + ε(2g+1)] = 2(A−E₂) − ε(1)` **exactly** — the loss is repaid.

**The identity (exact).** From the β-set form `Σ_c ε(h) = Σ F(β_i) − Σ_{i<j} ε(β_i−β_j)` and the
staircase hook multiset (Lean `staircase_hookSum`) twice:

    Σ_c ε(h(λ_{k,r})) = A·k − 2B + rem_m + rem_r + X_{k,r},
    rem_j = Σ_{m≥j}(m−j)ε(2m+1) ≥ 0,   X_{k,r} = Σ_{j=1}^r Σ_{s=j}^{m+j} ε(2s) ≥ 0.

`λ_{k,r}` = `δ_k` + r outer corners attains `H_min(n)` (#7731 (A)), so `Ψ(λ_{k,r}) = Σε − F(n)
≥ A·k − 2B − C`, and `2n ≤ k² + 3k < (k+3/2)²` gives the claim.

**Evidence.** `computations/deltalambda/rev_bounded_excess_lower_bound_probe.py`, **6/6**, 12.6 s,
mpmath 60 dps + exact integers; witness `computations/rev-bounded-excess-lower-bound.witness.json`.
Closed form vs brute-force hooks on all 860 shapes `k ≤ 40, r ≤ k`: worst 4e-59. Bound checked by
closed form for `n ≤ 20000` (min `−21.935`) and against exact `M_n` (full scan) for `n ≤ 40`.
`λ_{k,r}` is within **1.02** of the true maximiser for every `n ≤ 40` (largest gap at `n = 34`).

**What is NOT established.**
- Not in Lean: the β-set closed form for `λ_{k,r}` (the staircase step it rests on is Lean).
- Not the limit: `e_n → κ = −10.72317` remains MEASURED; only `−21.955 ≤ e_n ≤ 85.366` is proved.
- Both constants are bounds, not values.

**Status stays `todo`** per §13a: the convergence of `e_n` (the conjectured `κ`) is still open.

**Lean (same day): the combinatorial step IS formalised.** `QOU/BraidKnot/StaircaseRowDeletedHook.lean`,
sorry-free, `lean -DautoImplicit=false -s 65536` exit 0, axioms `[propext, Classical.choice,
Quot.sound]`. `rowDeletedYD k r` (sublevel set `i+j<k ∨ (i<r ∧ i+j=k)`) and

    rowDeleted_hookSum : Σ_{c∈λ_{k,r}} g(h(c)) = Σ_{δ_{k−r}} g(h) + Σ_{δ_r} g(h) + Σ_{i<r} Σ_{j≤k−r} g(2(k−i−j))

for any `AddCommMonoid`: the hooks are a copy of `δ_{k−r}`, a copy of `δ_r`, and an `r × (k−r+1)`
rectangle of EVEN hooks. This is the direct-hook form of the β-set identity above (rectangle =
`X_{k,r}`). The ε-valued assembly (`rem ≥ 0`, `F ≤ C`, `√(2n) < k + 3/2`) stays in the probe.
Issue #7745.

## 2026-11-15 — independent confirmation (#7802), two lemmas ported

#7802 (session `01RDZSaansT3gCHtnzymkVL7`, 2026-10-17) derived the same lower bound
independently: the same family (δ_k plus its r top outer corners), the same hook split
`hooks δ_r + hooks δ_{k−r} + 2·hooks(r × (k−r+1))`, and the same constant
`K3 = 3A/2 + 2B + C = 21.955`. Its probe measured the family's worst deficit at −15.01, inside
−K3. So the result here now has two independent derivations.

On the owner's ruling (option B), #7802 is closed as superseded by #7750, with its branch kept.
Its two lemmas that `main` lacked are ported into `StaircaseRowDeletedHook.lean` in this file's
(k, r) form:
- `rowDeleted_hookSum_ge`: for g ≥ 0, the two staircase hook sums are ≤ the shape's hook sum.
- `rowDeletedYD_card`: the cell count is `T_{k−r} + T_r + r(k−r+1)`.

The ε-valued assembly is still not in Lean, in either derivation. This bean stays open.

## 2026-11-15 (Round 44, PR #8044, commit `704fca1db0eda5cb6a4a400ce4fd936a3248f86e`) — 4 Lean assembly steps formalised

Per owner ruling `Q-3E6W-2 = 1` (session `session_012EE90758AE4945AC814D43`), created `folio/quantum-observable-universe/lean/QOU/BraidKnot/RevBoundedExcessAssembly.lean` (wired into `QOU/BraidKnot.lean`) proving all four assembly steps over a generic ordered ring/field (sorry-free, 0 warnings, standard axioms `[propext, Classical.choice, Quot.sound]`, 0 findings on all 4 vacuity audits):
- **(a) Tangent-line pair bound & `S₂` tail inequality:** `pair_sum_ge_of_tangent`, `even_tail_le_weighted_sum`, and `oneBody_sub_pair_le_of_tangent` — proves `L · E₂ − Σ_{k<L} (L − k) ε(2k) ≤ S₂` and bounds `(Σ_i oneBody_i) − (Σ_{k,i} pairTerm_{k,i})` by `L · A + S₂ + Σ_k slope_k · Δ_k(t)`.
- **(b) Telescoping middle cancellation of `Δ_k(d)`:** `sum_shiftDiff_eq_Ico`, `sum_shiftDiff_eq_head_sub_tail`, and `abs_sum_shiftDiff_le` — telescopes `Σ_{i < L−k} (d_i − d_{i+k})` to the first `m_k = min(k, L − k)` coordinates minus the last `m_k` coordinates, cancelling the middle overlap.
- **(c) Explicit rounded water-fill `q_i = max(w_i, c_i)` admissibility:** `roundedWaterfill`, `roundedWaterfill_monotone`, `shiftDiff_roundedWaterfill_nonpos`, `shiftDiff_le_of_roundedWaterfill`, `roundedWaterfill_ge_floor`, `roundedWaterfill_le_of_lt`, and `roundedWaterfill_pythagoras` — discharges both order hypotheses of `RoundedWaterfillExchange.rounded_pythagoras` from `w ≤ t` and `a ≤ c ≤ a + 1`.
- **(d) Two-sided `O(1)` excess assembly:** `coord_tradeoff_sum_le`, `rev_upper_bound_assembly`, `rev_lower_bound_assembly`, and `rev_two_sided_excess_bracket` — combines `int_tradeoff` + `extra_rows_tradeoff` into `Ψ ≤ A√(2n) + K₂` and the row-deleted staircase decomposition (`rowDeleted_hookSum_ge` + `rem ≥ 0` + `F(n) ≤ C`) into `Ψ(λ_{k,r}) ≥ A√(2n) − K₃`, yielding `−K₃ ≤ M_n − A√(2n) ≤ K₂`.
- **Bean stays `in-progress` (not closed):** convergence `e_n → κ` and concrete series evaluation past the archimedean wall remain open.

## 2026-11-22: applicability review (owner instruction 21:27Z; session_01Qmmkt8qREoAzcE1YKVx5nz)
Verdict: APPLIES as mathematics (REV_n / M_n combinatorics, proton-pinned eps_m, no z, no word, no colour; hok7's 2026-09 discipline check already verified this cone). Its priority follows the NEEDS-OWNER verdict on qou-3e6w: the arc's stated purpose (q-Borel gate for qou-v2om) is stale because that resummation is already a scope-(a) negative. Open; not closed.

## 2026-11-28: the kappa conjecture fails off the triangular numbers (session_01Qmmkt8qREoAzcE1YKVx5nz)

**Claim.** The conjecture `M_n = A√(2n+1/4) + κ + o(1)` with `κ = −10.72317` is false as a statement about ALL n. Along `n = T_k + 14` and `n = T_k + 21` the excess `e_n := M_n − A√(2n+1/4)` stays above κ by 2.1 and 2.7.

**Witness shapes (explicit, no search in the bound).** Gap sequence of the β-set, top to bottom, with a bulk of 2-gaps of any length:
- `3,3,2,3,2, 2^bulk, 1,2,2,1,2,1,2` gives n = T_k + 14, H − H_min(n) = 8;
- `3,3,2,3,2,2,3,2, 2^bulk, 2,2,2,1,2,2,1,2,1,2` gives n = T_k + 21, H − H_min(n) = 15.
For each family, `Ψ(λ) − L(H − H_min) − A(k+1/2)` (with `Ψ = Σ_c ε(h) − F(n)`) is independent of k to 15 digits at k = 109, 209, 409 and 115, 215, 415: **−8.61162632203045** and **−7.99685760615951**. Since `√(2n+1/4) − (k+1/2) → 0` at fixed offset, `liminf e_{T_k+14} ≥ −8.6116` and `liminf e_{T_k+21} ≥ −7.9969`, against κ = −10.7232.

**What it rests on.** H_min(n) = H(δ_k + r outer corners), proved by `diagonal_exchange` (#7731; see the 2026-10-11 entry above). ε at the proton pin q0 (one-term, `q_at(70)`). mpmath, 30 dps search and evaluation; the β-form evaluator agrees with a direct hook count to 2e-28 on the n = 449 member. Scratch code: `/mnt/project-files/qou-bean-drain/wave2/rev-kappa-probe/` (osc.py, ext.py, lim.py). Not yet a committed probe or witness.

**Scope.** This is a refutation by explicit construction of the conjunction "e_∞ = 2.4393 is the triangular limit AND e_n → κ for every n". At least one is false. Which one is open: either e_n has no limit (its limit points include κ_tri and ≥ −7.997), or the triangular maximum is larger than the e_∞ shape class found. Nothing is wrong with the proved two-sided bracket −21.955 ≤ e_n ≤ 85.366, and no physics number moves (this arc gates nothing since the 2026-11-22 ruling).

**Mechanism (reading, not proof).** At triangular n the e_∞ optimum carries an interior run (Xrun(16) = −1.49) to balance the two edge blocks' cell counts. Off the triangular numbers the extra r cells let the edge blocks sit with no run, and larger blocks become available as r grows. Local search at k = 20 and 30 shows the same hump inside each period (mid-period about 0.6 above the triangular value at those k), with the run visible in the r = 0 optimum and absent at r = 14.

**Next.** Find sup over r of the fixed-offset limits L(r) (local search at k = 40, 50 running), then decide whether to state the correct conjecture as a limit-point set. Bean stays open (13a).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — Lean check on main 6fcf4f721e (milestone drain, batch D)
Not closable: the headline O(sqrt n) bound is still open. HookSumRowTangentBound, HardWallProjection and RoundedWaterfillExchange are on main under `lean/BraidKnotOctonion/` (moved from `QOU/BraidKnot/`).

## 2026-12-19 — the 11-28 counterexample is reproduced and extended to every offset r = 4..51 (thread "Finish flavour mass PRs", session_0151ZZJyiRTckgRP7mWhuznd)

The 11-28 scratch code was lost (the /mnt path no longer exists). Rebuilt as a committed,
preregistered probe on branch `claude/rev-excess-off-triangular-2026-12-19`:
`computations/deltalambda/rev_excess_off_triangular_limit_points_probe.py` (predictions committed in
375fe91750 before the first run), witness `computations/rev-excess-off-triangular-limit-points.witness.json`.
mpmath 60 dps, 4/4 pass, 2 s.

- P1: both 11-28 families reproduce to all 16 digits recorded (V = −8.6116263220305, −7.9968576061595),
  with the β-form evaluator agreeing with a direct hook count to 2e-59. Gap convention: top to bottom,
  ending at β = 0.
- P2: 52 explicit edge shapes, one per offset r = 0..51, are bulk-independent (bulk 200 vs 400: 7e-37).
  So each gives liminf_k e_{T_k+r} ≥ V(r).
- P3: V(r) > κ = −10.72317 at every r = 4..51.
- P4: the largest is V(37) = −7.24253, 3.48 above κ. V rises from r ≈ 4 to a plateau near −7.25..−7.4
  for r ≈ 28..47, then falls (edge-length cap of the search).

Scope (a). Lower bounds from a LOCAL float64 scratch search, evaluated exactly. Not the limits, not the
sup over r. The r = 0..3 shapes sit below κ only because the search did not reach the triangular
optimum (which needs an interior run); they are not claimed below κ. If the triangular limit is κ
(qou-as81 certification), e_n has no limit. The values climbing with r while the search's edge cap binds
suggest the right object is a scaling r ~ c·k profile, not fixed-offset limits — reading, not finding.

Status stays todo (13a). PR waits on the owner (math PR rule).

## 2026-12-27 scratch follow-on (no PR): scaled offsets r = c·k
Float64 local search over whole beta-sets at n = T_k + r, k = 30..160, r/k in [0,1] (scratch /tmp/fx/full.py, ranking only, not committed). Findings:
- r = 0 values sit at about -10.72 at every k (k = 60, 80), matching kappa = -10.7232; so the triangular offsets look consistent with e -> kappa along r = 0.
- Mid-period values are higher (about -8.0 to -8.9 at k = 120, 160), but they are BELOW the fixed-r shape limits already in PR 19906 (max V(37) = -7.24). The local search under-finds the PR's top/bottom shapes, so it adds no new lower bound.
- Scope (a): this search does not improve the liminf bounds; it supports only that the gap between r = 0 and mid-period is of order 2-3 and does not shrink with k up to 160.
Next honest step (not started): bound sup over r of the fixed-r limits V(r) for r > 51 by extending the PR's TABLE shapes, to see whether limsup e_n is finite and what it is.

## 2026-12-27 fixed-offset shapes past r = 51 (scratch, no PR)
Re-ran the PR 19906 shape search (/tmp/fx/search3.py: top/bottom length cap 20 -> 45, bulk 140, seeded with the r = 30..47 table shapes, 3 seeds, r = 44..95). Result: inconclusive. The longer search did not even reproduce the table's own values at r = 36..47 (e.g. r = 37: -7.47 vs the table's -7.24), and its values fall steadily past r ~ 50. So the drop is a search artefact, not evidence that the offset limits V(r) decrease. What the table does show: V(r) rises from -11.6 (r = 0) to a plateau of about -7.3 for r = 28..47 (max -7.24 at r = 37).
Next honest step: replace the random local search with an exact optimiser. eps(x) decays like q0^{-2x}, so pair terms between gaps more than a window w apart are below a fixed tolerance; a dynamic program over gap sequences with window w (state = the last w gaps) would give the optimal top/bottom shape per r with an explicit truncation error, and so a rigorous-in-the-window sup over r. Not started.
