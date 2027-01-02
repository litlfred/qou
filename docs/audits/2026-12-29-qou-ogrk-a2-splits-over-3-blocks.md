# qou-ogrk: the A2 covariance splits over the 3-blocks of S_n

**Date:** 2026-12-29. **Bean:** qou-ogrk (A2 leg of the covariance-kernel epic qou-x631).
**Probe:** [`computations/probes/covariance_kernel_a2_ln_ribbon_peeling_probe.py`](../../computations/probes/covariance_kernel_a2_ln_ribbon_peeling_probe.py).
Hypothesis H was committed in `1517cd13c7` before any run; H2 was committed after the H result
and before any H2 run; H3 (the range n = 41..60) was committed before any run past n = 40.
**Result:** H FAILS (scope a). H2 PASSES for n ≤ 40 and H3 PASSES for n = 41..60: on every
3-block of S_n, n ≤ 60, the block's share of the covariance is strictly negative. The weight-1
case is **proved** below for every n. Blocks of weight ≥ 2 are open. A2 stays open (rule 13a).

## The quantity and the identity

$\omega_3 = \sum_\square c(\square)^2 - \binom n2 = |C_3|\,\chi^\lambda(3\text{-cycle})/f^\lambda$, with
$|C_3| = n(n-1)(n-2)/3$. Under Plancherel measure $f_\lambda^2/n!$,

$$\mathrm{Cov}(\ln f, \omega_3) = \frac{|C_3|}{n!}\sum_{\lambda \vdash n} f_\lambda\,\chi^\lambda(3\text{-cycle})\,\ln f_\lambda .$$

Murnaghan–Nakayama gives $\chi^\lambda(3\text{-cycle}) = \sum (-1)^{\mathrm{ht}(\lambda/\mu)} f_\mu$ over the
$\mu$ with $\lambda/\mu$ a 3-ribbon. Every such $\mu$ has the same 3-core as $\lambda$. So the sum
splits by 3-core $\kappa$, that is by 3-block of $S_n$ (Nakayama's conjecture, James 1978):

$$\mathrm{Cov}(\ln f, \omega_3) = \frac{|C_3|}{n!}\sum_{\kappa} S(\kappa),\qquad
S(\kappa) = \sum_{\lambda \in B_\kappa} f_\lambda\,\chi^\lambda(3\text{-cycle})\,\ln f_\lambda .$$

Within one block $\sum_{\lambda\in B_\kappa} f_\lambda\chi^\lambda(3\text{-cycle}) = 0$ (block orthogonality:
the identity is 3-regular and a 3-cycle is 3-singular). So $S(\kappa)$ does not change when
$\ln f$ is shifted by a constant, and A2 follows from $S(\kappa)\le 0$ for every block.

The probe checks the identity against the corpus's $-A(n) = -\sum_v \nu_v\ln v$ at every
n = 6..20 (all agree).

## Exact evaluation

Every $f_\lambda$ divides $n!$, so $\ln f_\lambda = \sum_{p\le n} v_p(f_\lambda)\ln p$ and each
$S(\kappa)$ equals $\sum_p c_p \ln p$ with integer $c_p$. Its sign needs only rational enclosures
of $\ln p$ for the primes $p \le n$. $S(\kappa) = 0$ exactly iff every $c_p = 0$, since the
$\ln p$ are linearly independent over $\mathbb Q$. No float, no mpmath. A slower evaluator
(rational enclosures of each $\ln(f_\lambda/f_\mu)$) gives the same counts at every n ≤ 30.

## Results

| test | statement | result |
|---|---|---|
| H | $B(\mu) = \sum_{\lambda/\mu\ \text{3-ribbon}} (-1)^{\mathrm{ht}} f_\lambda \ln f_\lambda \le 0$ for every $\mu \vdash n-3$ | **FAIL**, first at $\mu = (3,2,1)$ (n = 9); 2217 of 21637 cores fail at n = 40 |
| H2 | $S(\kappa) \le 0$ for every 3-core $\kappa$, n ≤ 40 | **PASS**, every block strictly negative |
| H3 | the same for n = 41..60 | **PASS**, every block strictly negative; 59911 of 614154 cores fail H at n = 60 |

H fails exactly as predicted: route 4 of the 2026-11-24 synthesis (the same peeling with weights
$f_\lambda^2$) failed on the same core $(3,2,1)$. The per-core sign is wrong, but the
failures cancel inside each block, at every n tested.

As a by-product, A2 itself ($\mathrm{Cov} < 0$) is now checked exactly to n = 60 (it was to 48).

## Proof for blocks of weight 1

Let $\kappa$ be a 3-core and $B_\kappa$ the block of $S_{|\kappa|+3}$. It has three partitions,
$\kappa$ plus one 3-hook. **Their leg lengths are 0, 1 and 2, one each.** On the 3-abacus of $\kappa$
let runner $r$ carry $N_r$ beads. The hook added on runner $r$ moves its last bead down one
level, and its leg length counts the beads it passes: the runners $r'>r$ with $N_{r'}\ge N_r$ and
the runners $r'<r$ with $N_{r'}\ge N_r+1$. That is the number of runners above $r$ in the strict
order "more beads, ties broken by larger index", so the three leg lengths are 0, 1, 2. (James and
Kerber, Ch. 2, state the general case: the $p$ hooks have leg lengths $0,\dots,p-1$.)

So $\chi^{\lambda_\ell}(3\text{-cycle}) = (-1)^\ell f_\kappa$ for $\ell = 0,1,2$, and block
orthogonality gives $f_{\lambda_1} = f_{\lambda_0} + f_{\lambda_2}$. Writing $a = f_{\lambda_0}$,
$c = f_{\lambda_2}$:

$$S(\kappa) = f_\kappa\big(a\ln a + c\ln c - (a+c)\ln(a+c)\big)
= -f_\kappa\big(a\ln\tfrac{a+c}{a} + c\ln\tfrac{a+c}{c}\big) < 0 .$$

This is the binary entropy of the split $a : c$, times $-(a+c)f_\kappa$. Example: $\kappa=(4,2)$,
$n=9$: $f = 27, 216, 189$ with leg lengths 0, 1, 2, and $216 = 27 + 189$.

## What is open

Blocks of weight $w\ge 2$. The weight-1 proof uses that the block is a line of three
characters (its Brauer tree). For $w\ge2$ the per-core terms $B(\mu)$ have mixed signs and cancel
only in the block total. Two leads, neither tried here:

1. **Scopes / Chuang–Rouquier.** All 3-blocks of a given weight are derived equivalent, and
   Scopes' $[w:k]$-pairs give explicit bijections with the same decomposition matrix. If
   $S(\kappa)$ can be compared across a Scopes pair, the claim reduces to finitely many cores
   per weight. Not in `library/`.
2. **The 3-quotient.** Removing a 3-ribbon from $\lambda$ removes one box from one component of
   its 3-quotient. Writing $S(\kappa)$ over 3-quotients would turn it into a sum over
   $w$-box multipartitions, with signs from the abacus.

## Literature

Murnaghan–Nakayama and the abacus: `james1984representation` (James–Kerber). Blocks of $S_n$ by
$p$-cores: `james1978`. No held paper (library: arXiv 1105.0091, 0911.1038, 1402.4615, 1009.4034,
math/0305423) treats a covariance of $\ln f$ with a character, or a block decomposition of one;
the 2026-12-26 audit records that Bufetov 1001.4275 and Bogachev–Su treat $\ln f$ alone.

## Addendum (same day): every block is in concave order

Probe: `computations/probes/covariance_kernel_a2_block_dominance_probe.py`, with
H4 to H7 registered before each run. In a block write `w_λ = f_λ χ^λ(3-cycle)`, so
`Σ_block w_λ = 0` and `S(κ) = Σ w_λ ln f_λ`. The question was whether the sign of
`S(κ)` needs anything about `ln` beyond simple shape properties.

| test | what it would give | result |
|---|---|---|
| H4 separation: every `f` with `w > 0` is at most every `f` with `w < 0` | `S ≤ 0` for every increasing function | FAIL from `n = 6` (empty core) |
| H5/H6 first-order dominance: `Σ_{f_λ > t} w_λ ≤ 0` for all `t` | same | FAIL in 18 of 43 weight-2 blocks to `n = 40`; first at core (5,3,1,1), `n = 16` |
| H7 concave order: `Σ w_λ min(f_λ, t) ≤ 0` for all `t`, and `Σ w_λ f_λ ≤ 0` | `S ≤ 0` for every increasing **concave** function | **PASS**: every weight-2 block to `n = 60`, every block of every weight (1 to 13, 400 blocks) to `n = 40` |

Weight-1 blocks satisfy separation, which is why their proof needed nothing about `ln`.

What H7 says, in words: inside each 3-block, put the mass `w_λ⁺` and the mass
`w_λ⁻` (equal totals) on the dimension `f_λ`. The negative part second-order
stochastically dominates the positive part. That is exactly the condition for
`Σ w_λ φ(f_λ) ≤ 0` for every increasing concave `φ`. So `ln` is not special here:
on the evidence, `Cov_Planch(φ(f), ω₃) ≤ 0` for every increasing concave `φ`,
for example `φ(f) = f^α` with `0 < α ≤ 1`. The case `φ(f) = f` says
`Σ_block f_λ² χ^λ(3-cycle) ≤ 0` in every block.

Status: this is a finite check, not a proof. It reduces A2 to a per-block statement
that does not mention logarithms, which is the form a proof can aim at: for a block
of weight `w` there are `k(3, w)` partitions (9 at weight 2), and `f_λ / f_κ` is a
rational function of the abacus bead positions, so weight 2 becomes finitely many
inequalities between such functions. Bean `qou-ogrk` stays open.

## Addendum 2: weight 2 in closed form

Probe: `computations/probes/covariance_kernel_a2_weight2_closed_form_probe.py` (H8).

Telescoping the beta-set dimension formula over the abacus gives every weight-2 block
in closed form. A 3-core is fixed by two integers `x, y ≥ 1` with `x ≡ y (mod 3)` and
`3 ∤ x` (the gaps between the three runner tops); put `z = x + y`. Up to a factor common
to the block, the nine dimensions are `f_i = 1/P_i` with

| i | `P_i` | i | `P_i` | i | `P_i` |
|---|---|---|---|---|---|
| 0 | `18 x(x−3) z(z−3)` | 3 | `18 x(x+3) z(z+3)` | 6 | `9 y(x−3)(x+3) z` |
| 1 | `18 x y(x+3)(y−3)` | 4 | `18 x y(x−3)(y+3)` | 7 | `9 x y(z−3)(z+3)` |
| 2 | `18 y z(y+3)(z+3)` | 5 | `18 y z(y−3)(z−3)` | 8 | `9 x z(y−3)(y+3)` |

(absolute values), and the content sums differ by explicit quadratics `D_i`, so
`w_i = f_i²(D_i − D̄)` with `D̄` the `f²`-weighted mean. The form is the same for both
residue classes. It matches the exact dimensions and characters in all 43 weight-2
blocks with `n ≤ 40`.

The structure is that of the A₂ root system: `x, y, x + y` play the roles of the
positive roots, shifted by `0, ±3`. To leading order the nine points are three
coincident pairs with `f ∝ y², z², x²` and three mid-points with `f ∝ 2yz, 2xy, 2xz`, and
`D` is minus the sum of squares of the two labels.

H8: concave order holds at every admissible `(x, y)` with `x, y ≤ 2000` (exact arithmetic).
The thinnest margin is on the edge `x = 1` (and by symmetry `y = 1`), so a proof
splits into the generic region `x, y ≥ 4`, where the ordering of the `f_i` is
governed by polynomial inequalities, and the one-parameter edges `x` or `y ∈ {1, 2}`.
This is still a finite check; weight 2 is not proved.

## Addendum 3: weight-2 blocks are in concave order — proved, computer-assisted

Certificate: `computations/probes/covariance_kernel_a2_weight2_concave_order_certificate.py`
(needs `sympy`; exits non-zero if any step fails). It checks a proof and tests no
hypothesis. Its docstring has the full argument; in short:

1. **Closed form.** Telescoping `f = n!·Δ(β)/∏ βᵢ!` over the abacus of the 3-core gives
   the table of Addendum 2 exactly, for both residue classes, as a symbolic identity in
   the gaps (not only at sample points).
2. **Generic region `x, y ≥ 4`.** With `y ≥ x` (the other case is the mirror image):
   `w₁, w₄ ≤ 0` and every other weight is `≥ 0`; the dimensions are ordered
   `f₂, f₃, f₅, f₇, f₈ ≤ f₁ ≤ f₄ ≤ f₆`; `Σ w f ≤ 0`; and `G(f₀) ≤ 0`, where
   `G(t) = Σ wᵢ min(fᵢ, t)`. After substituting `x = 4 + u`, `y = x + s`, each of these
   is a polynomial in `u, s ≥ 0` whose coefficients are all non-negative, so it holds on
   the whole region. Together they give `G ≤ 0` everywhere. Below `f₁` only positive
   weights have passed, so `G` is decreasing. Above `f₄` only positive weights remain,
   so `G` is increasing up to `Σ w f ≤ 0`. On `[f₁, f₄]` the only member that can lie
   strictly inside is `f₀`, so an interior maximum can only sit there.
3. **Edges `x` or `y ∈ {1, 2}`.** These are one-variable families. From `y = 13`
   (`x = 1`) or `y = 17` (`x = 2`) on, and in the mirror cases, the order of the `fᵢ` and
   the signs of the `wᵢ` are fixed. Every order relation, sign and `G(f_j) ≤ 0` is then a
   polynomial in `y − Y₀` with non-negative coefficients.
4. **Small cases.** Everything else lies inside the exact check H8 (`x, y ≤ 2000`).

**Result.** Every 3-block of weight `≤ 2` is in concave order, so its block term is
`≤ 0`. Weight 0 gives 0 (`χ(3-cycle) = 0` on a 3-core). Weight 1 was proved earlier.
Hence `Cov_Planch(ln f, ω₃)` receives no positive contribution from blocks of weight
`≤ 2`, for every `n`.

**Still open (bean `qou-ogrk`).** Blocks of weight `≥ 3`. The weight-2 method
(closed form, then polynomial certificates) generalises in principle, with one
variable pair per core and `k(3, w)` members per block, but the number of order cells
grows. Scopes and Chuang–Rouquier equivalences were not needed for weight 2. They
match blocks of equal weight, so they might reduce weight `w` to finitely many
families. That has not been tried. A Lean version of the weight-2 certificate is
possible but not started: the certificates are polynomial-coefficient checks, which
`norm_num`/`positivity` can in principle replay.

## Addendum 4 — weights 3 and 4, and the large-gap model for every weight

Owner choice 2026-12-29: look for a general argument, literature first.

**Literature.** No prior result on this ordering was found. Searched: the ingested
library (`library/INDEX.md`, section and OCR text for abacus, 3-core, concave order,
stochastic domination, majorisation) and the web (Plancherel measure on blocks, cores
and quotients, Kerov's central limit theorem, core size under Plancherel). The nearest
items concern the size of the core of a Plancherel-random partition (arXiv 2111.05970)
and the Murnaghan–Nakayama rule for deflations (library `arxiv-1202.0067v3`); neither
addresses dimensions within one block.

**Weights 3 and 4 (exact closed form).** `covariance_kernel_a2_block_closed_form.py`
gives the closed form of a block of any weight. Weight 3 (22 members) matches the exact
data in all 45 blocks with `n ≤ 45` (V3). Concave order holds in every weight-3 block
with gaps `x, y ≤ 600` (H9) and every weight-4 block with `x, y ≤ 150` (H10). The
smallest slack is again on the edge `x = 1`. Negative weight sits on 3 to 5 members at
weight 3 and on 8 to 13 members (20 different sets) at weight 4. The order of the
dimensions against the signs takes 82 forms at weight 3, so the weight-2 certificate
does not carry over cell by cell.

**The large-gap model.** Put the runner tops at `s·(0, a, a + b)` and let `s → ∞`.
Every linear factor of the closed form is a runner distance, and to leading order

- `f ≈ binom(w; n) · f_{λ⁰} f_{λ¹} f_{λ²} · Π_r g_r^{n_r}`, with `g_r = 1/Π_{r'≠r} |p_r − p_{r'}|`;
- `D ≈ Σ_r n_r u_r`, with `u_r = (p_r − p̄)²`;

where `n_r = |λ^r|`. So the `f²`-weighted measure on the block becomes
`Multinomial(w; π)`, `π_r ∝ g_r²`, times an independent Plancherel measure on each
runner. This was checked against the closed form at `s = 10⁷` (relative error
`4.5·10⁻⁷`, weight 3). With `P(t) = Π_r (t − p_r)`, `1/g_r = |P'(p_r)| = |3u_r − e|`,
so the middle runner has the smallest `u` and the largest `g`, and the two outer
runners have `u` and `1/g` in the same order. In words, a bead that sits further from
the centre of the three runners both adds more to `D` and adds less to `f`.

- **Weight 1** of the model is then Chebyshev's sum inequality: `u` and `g` are
  oppositely ordered.
- **H11** (preregistered): concave order holds strictly in the model for every weight
  `1 ≤ w ≤ 8` and `a, b ≤ 15` (weight 9 was still running when this was written). On
  interior rays of the exact blocks the normalised slack falls like `1/s`. That decay is
  the near-tie of the lowest members inside one bead-count class, not a degenerate
  inequality.
- **H12** (preregistered) **FAILS.** Abel summation over the three runners reduces the
  model to two one-runner statements: (A) beads on the lowest-`g` runner covary
  negatively with `min(f, t)`, and (B) beads on the highest-`g` runner covary
  positively. Both held in every case up to weight 3. They fail at weight 4 (6 cases,
  gaps `(1, 11)` and `(1, 12)` and mirrors) and again at weight 8 with moderate gaps
  `(7, 6)` and `(9, 11)`. They also fail rarely for arbitrary, non-geometric `g`. So the
  inequality in the model depends on the `u` values themselves, not only on their
  order, and this split is not a proof route. The stronger orderings
  `c_lo ≤ c_mid ≤ c_hi` and "both outer runners `≤ 0`" fail more often (2.4 % and 13 %).

**Still open.** A proof of the model for every weight, which would settle every block
with both gaps large. The edges, where one gap stays bounded, form a separate limit (two
runners at a finite gap, the third far away) and carry the smallest slack, which falls
like `s^{−3w}` along `x = 1`. Probes: `covariance_kernel_a2_weight3_probe.py`,
`covariance_kernel_a2_large_gap_limit_probe.py`.

## Addendum 5 — an exact one-bead form of the large-gap model

Probe: `covariance_kernel_a2_model_stein_identity_probe.py` (H13, preregistered, PASS:
exact equality of rationals for `w ≤ 6`, `a, b ≤ 8`, every threshold).

- **Two identities from the runner geometry.** Put `P(t) = Π_r (t − p_r)`. Then
  `1/g_r = |P'(p_r)|`, `P'` is positive at the outer roots and negative at the middle one,
  and `Σ_r 1/P'(p_r) = 0` (partial fractions of `1/P`). So **`g_mid = g_a + g_b`**.
  Also `P'(p_r) = 3u_r − e`, so `D = (we + Y)/3` with `Y = n_a/g_a + n_b/g_b − n_mid/g_mid`.
- **One-bead step.** The model measure is "beads i.i.d. on the runners with
  `π_r ∝ g_r²`, then Plancherel growth on each runner". Size-biasing by one bead gives
  `G(t) = Z_w · w/(3S) · E_{s∼μ_{w−1}}[A_a(s) + A_b(s) − A_mid(s)]`, where
  `A_r(s) = Σ_L x_L · min(w f(s) x_L, t)` and `x_L = g_r · f_L / ((|λ^r|+1) f_{λ^r})`
  runs over the Plancherel growth step on runner `r`, so `Σ_L x_L = g_r`.

In words: **one Plancherel growth step on the middle runner must beat the two outer
runners together**, on average over the weight-`(w−1)` state, and the total masses are
equal because `g_mid = g_a + g_b`. Weight 1 is immediate, since each step has one
outcome.

**Why this is not yet a proof.** The map `x ↦ x · min(cx, t)` is superadditive, so
the inequality would hold state by state if the middle step's masses were always coarser
than the outer ones. They are not: an empty outer runner has one corner and a large
middle partition has many, which breaks it. In the exploratory run it also failed with
the bead counts held fixed, in about 5 to 7 % of (state, threshold) cells for
`w = 2..5`. So a proof must use the multinomial average over how the beads split between
runners, not only the Plancherel average. **Still open:** that averaging argument, and
the edge regime.

## Addendum 6 — weight 3: the edges are proved; the interior does not split into sectors

Certificate: `covariance_kernel_a2_weight3_edge_certificate.py` (prints `CERTIFICATE
PASSED`, under a minute, sympy).

- **Proved.** Every weight-3 block with one runner gap `x0 ∈ {1, 2, 4, 5}` is in concave
  order, whatever the other gap. For `y ≥ Y0` (`Y0 = 55, 134, 253, 179`) the order of the
  22 dimensions and the signs of the 22 weights are fixed, and every inequality needed is
  a polynomial in `t = y − Y0` with non-negative coefficients, as on the weight-2 edges.
  The cases below `Y0` are in the exact check H9.
- **So weight 3 now stands at:** concave order for every block with `min(x, y) ≤ 5` or
  `max(x, y) ≤ 600`. **Open:** both gaps at least 7 and one above 600.
- **Why the weight-2 method stops here.** For weight 2 one ordering held on each of two
  sectors, so two two-variable certificates sufficed. For weight 3:
  - at leading order (both gaps large, ratio `r = y/x` fixed) the 22 dimensions take only
    13 distinct values, and the order between them changes at about 32 directions `r`;
  - the ties are broken by lower-order terms, so a negative-weight member and a
    positive-weight member change order along curves, not rays. Along `y = c·x` (`--scan`,
    exact arithmetic) some pairs swap near a fixed `x` (13 to 16), which separate strips
    `x = x0` could handle, but members 7/19 and 13/17 swap near `x ≈ 8c`, that is on the
    parabola `y ≈ x²/8`;
  - a two-variable certificate on the sector `y ≥ 50x`, keeping only what `G` needs (the
    order of each negative member against each positive one, and free upper bounds for
    the positive members), fails on exactly those pairs.
  A complete certificate would need regions bounded by such curves, each with
  certificates carrying multipliers for the curve constraints, and many more of them in
  the middle cone. That is a large mechanical job with no new mathematics.
- **What would make it short:** the averaging argument of Addendum 5 for the large-gap
  model, plus an explicit error bound from the model to the exact block for large gaps.
