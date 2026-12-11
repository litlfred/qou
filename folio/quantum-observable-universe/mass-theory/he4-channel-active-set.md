## Setup

The $^4\mathrm{He}$ bound state admits three primary compositional channels summing to $A = 4$ nucleons: $\mathrm{D} \oplus \mathrm{D}$ with constituents $(1,1) + (1,1)$, $\mathrm{T} \oplus p$ with $(1,2) + (1,0)$, and ${}^3\mathrm{He} \oplus n$ with $(2,1) + (0,1)$.

The **channel binding residual** of channel $i$ is the excess binding beyond its free constituents:
$$
  t_i \;:=\; \Delta_\mathrm{cat}({}^4\mathrm{He}) \;-\; \sum_{j \in \mathrm{channel}\, i} \Delta_\mathrm{cat}(j).
$$
It measures the binding that the magic-shell coupling must explain beyond the free constituents. In this remark the three residuals $t_{\mathrm{DD}}, t_{\mathrm{T}p}, t_{{}^3\mathrm{He}n}$ and the binding target $n$ are symbols; no value is assumed.

## LP formulation

Apply the [Knot operator selection as linear program with LP duality](#prop:operator-selection-lp) canonical form with $G = I_3$, because the channels are orthogonal at leading order. The primal problem is
$$
  \min\; t_{\mathrm{DD}} x_{\mathrm{DD}} + t_{\mathrm{T}p} x_{\mathrm{T}p} + t_{{}^3\mathrm{He}n} x_{{}^3\mathrm{He}n}
  \quad\text{subject to}\quad x \ge 0,\;\; x_{\mathrm{DD}} + x_{\mathrm{T}p} + x_{{}^3\mathrm{He}n} \ge n,
$$
and its dual is to maximise $n\,y_0$ over $y_0 \ge 0$ and shadow prices $y_i \ge 0$ with $t_i = y_0 + y_i$ for each channel. The binding target is $n = \Delta_\mathrm{coupling}(2, 2) = \Delta_\mathrm{cat}({}^4\mathrm{He}) - 2\,\Delta_\mathrm{cat}({}^3\mathrm{He})$.

## Statement

*Suppose $n > 0$ and $0 < t_{\mathrm{T}p} < t_{{}^3\mathrm{He}n} < t_{\mathrm{DD}}$. Then:*
1. ***Unique primal optimum:** $x^\star = (0, n, 0)$, so the $\mathrm{T} \oplus p$ channel saturates the constraint and is the only optimal decomposition.*
2. ***Unique dual optimum and zero gap:** $y_0^\star = t_{\mathrm{T}p}$ and $y^\star = (t_{\mathrm{DD}} - t_{\mathrm{T}p},\; 0,\; t_{{}^3\mathrm{He}n} - t_{\mathrm{T}p})$; both objectives equal $n\,t_{\mathrm{T}p}$.*
3. ***Active set:** the constraints with positive shadow price are $\mathcal{A}({}^4\mathrm{He}) = \{\,\mathrm{D} \oplus \mathrm{D},\; {}^3\mathrm{He} \oplus n\,\}$.*
4. ***Dual ordering:** $y^\star_{\mathrm{D} \oplus \mathrm{D}} > y^\star_{{}^3\mathrm{He} \oplus n} > y^\star_{\mathrm{T} \oplus p} = 0$.*

## Why it holds

The whole argument rests on one rearrangement of the cost. For any $x$,
$$
  t \cdot x - n\,t_{\mathrm{T}p}
  = t_{\mathrm{T}p}\Bigl(\textstyle\sum_i x_i - n\Bigr)
  + (t_{\mathrm{DD}} - t_{\mathrm{T}p})\,x_{\mathrm{DD}}
  + (t_{{}^3\mathrm{He}n} - t_{\mathrm{T}p})\,x_{{}^3\mathrm{He}n}.
$$
On a feasible $x$ each of the three terms is a product of two nonnegative factors, so no feasible point costs less than $n\,t_{\mathrm{T}p}$, and $(0, n, 0)$ attains that cost. If a feasible point also attains it, all three terms vanish; the first factor in each is strictly positive under the hypotheses, so $x_{\mathrm{DD}} = x_{{}^3\mathrm{He}n} = 0$ and $\sum_i x_i = n$, which leaves $x = (0, n, 0)$. In words: $\mathrm{T} \oplus p$ is the cheapest channel per unit of binding, and every unit put on another channel costs strictly more.

On the dual side, the constraint $t_{\mathrm{T}p} = y_0 + y_{\mathrm{T}p}$ with $y_{\mathrm{T}p} \ge 0$ caps the common price at $y_0 \le t_{\mathrm{T}p}$, so the dual value is at most $n\,t_{\mathrm{T}p}$. Taking $y_0 = t_{\mathrm{T}p}$ meets the cap, and the equations $t_i = y_0 + y_i$ then fix each shadow price as $y_i = t_i - t_{\mathrm{T}p}$; since $n > 0$, any dual optimum must take $y_0 = t_{\mathrm{T}p}$, so this certificate is the only one. Its value equals the primal optimum, so the gap is zero. The shadow prices inherit the order of the residuals: $y_{\mathrm{T}p} = 0$, and $y_{{}^3\mathrm{He}n} = t_{{}^3\mathrm{He}n} - t_{\mathrm{T}p}$ and $y_{\mathrm{DD}} = t_{\mathrm{DD}} - t_{\mathrm{T}p}$ are positive and ordered as $t_{{}^3\mathrm{He}n} < t_{\mathrm{DD}}$. The positive ones form the active set.

The argument uses only addition, multiplication and order, so it holds over any linearly ordered commutative ring.

## Interpretation

The LP selects the $\mathrm{T} \oplus p$ decomposition to satisfy the binding constraint because it has the smallest residual. The shadow prices, however, identify $\mathrm{D} \oplus \mathrm{D}$ as the most binding-receptive sub-braid: a unit perturbation of the deuteron-pairing channel changes the primal binding cost by $t_{\mathrm{DD}} - t_{\mathrm{T}p}$, the largest of the three prices.

This two-tier fingerprint mirrors the Wedderburn-block fingerprint of [Two-row stratum carries $\ge 80\%$ of $\mathrm{tr}_M(\beta_{^4\mathrm{He}})$ at $q_0$](#prop:he4-two-row-dominance). Both identify a $q$-symmetric deuteron-pairing structure as the load-bearing geometry of the magic-shell coupling. The $\mathrm{T} \oplus p$ channel provides the energetic accounting.

Whether the measured residuals satisfy the ordering hypothesis, and the numbers that result, are recorded separately in the [measured comparison for the $^4\mathrm{He}$ channel LP](#rem:he4-channel-active-set-measured-comparison).
