The comparison table on light atoms
([jet-brane reformulation of the mass tower](#meqou-standard-model:rem:mass-endomorphism-jet-tower), all-pairs vs adjacent error)
shows that the all-pairs sum at jet level $0$ leaves a sub-1%
residual to AME2020 \cite{ame2020,ame2020tables} — e.g., $0.57\%$ for $^6\mathrm{Li}$, $0.86\%$
for $^{16}\mathrm{O}$. The [lemma](#meqou-standard-model:lem:tower-pair-equality-fixed-level) shows that **this residual is not
a sharpness gap in the level-$0$ pair formula** (the formula is
exact at level $0$); rather, the residual is the **level-$\ge 1$
contribution** of the brane tower, which the level-$0$
truncation omits.

This is consistent with the jet-tower formula
([the jet-tower mass expansion](#meqou-standard-model:rem:mass-endomorphism-jet-tower)):

$$
  \mathfrak{m}(\varrho)
  \;=\;
  \underbrace{\bigl|\textstyle\prod_i \hat V_i^{(0)}\bigr|}_{\text{descended (level 0)}}
  - \sum_{n=0}^{N}
      \Bigl(
        \underbrace{\textstyle\sum_i \mathrm{Li}_2^q(-|\hat V_i^{(n)}|)}_{\text{singletons}_n}
        + \underbrace{z^2 \textstyle\sum_{(i, j) \in \mathcal{P}_n}
            \mathrm{Li}_2^q(-|\hat V_i^{(n)} \hat V_j^{(n)}|)}_{\text{pairs}_n}
      \Bigr).
$$

Each term is exact at its level; the truncation error at level $N$
is bounded by
[Geometric-series tail bound for the $\hbar_q^2$ brane-tower sum](#meqou-standard-model:prop:jet-tower-convergence) at
$\le \Delta_{\max}\,\hbar_q^{2(N+1)} / (1 - \hbar_q^2)$ once the
uniform $\Delta_{\max}$ bound is established; that bound is not proved.
