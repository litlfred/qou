**Evaluation procedure.** The [unified iterative correction](#prop:unified-iterative-correction) is evaluated as follows. For each $k \le K_{\max}$ and each $\lambda \vdash k$,
form the $q$-hook product $H_q(\lambda) = \prod_{x \in \lambda} [h_x]_q$, the
number $d_\lambda$ of standard tableaux of shape $\lambda$, the weight
$w_\lambda = \dim_q(\lambda)^2/[k]_q!$, the excess
$y_\lambda = w_\lambda/d_\lambda - 1/[k]_q!$, and the Young seminormal matrices
of $\sigma_1, \ldots, \sigma_{k-1}$ on $V_\lambda$. At each step $1, \ldots, A$,
multiply $\mathbf{M}_\lambda$ by the crossing factors $c\,\sigma_g + d$ of the
crossings added at that step, and add the increment
$m_e\, H_q(\lambda)\, y_\lambda \bigl(\ln\lvert\mathrm{tr}\,\mathbf{M}_\lambda\rvert - L_\lambda\bigr)$,
where $L_\lambda$ is the value of $\ln\lvert\mathrm{tr}\,\mathbf{M}_\lambda\rvert$ at
the previous step. The total is the sum over $\lambda$ of the accumulated
increments. The procedure is the same for every $A \ge 1$, with no special cases.

**Comparison with measurement** (binding energy at $k = 5$, MeV):

See [Table](https://github.com/litlfred/qou/blob/cat/cat-harness/fsh-guts/fsh-guts/retired-blocks/mass-theory/unified-iterative-correction-table-data.md).

Only the $\mathrm{BW}(k{=}5)$ column of that comparison agrees with
experiment ($^3\mathrm{H} \to {}^3\mathrm{He}$: $0.018228$ against
$0.01861$ measured). The NF-trace $Q$-values are not confirmed: their
recorded tolerances were set just above each discrepancy, and a bound
sized to its own miss is a fit.

The unified path uses **one** symbolic algorithm with **zero**
fitted parameters and **no special-case branches**.  The
discrepancy between the unified and the dedicated paths quantifies the residual that
the LP-dual accumulator over $k \leq K_{\max}$ does not absorb;
extending $K_{\max}$ above $6$ adds further partitions, with
shadow prices and $q$-hooks computed by the same formulas.

