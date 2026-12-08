**Proof** (in the case of a cell with a central factorisation, hypotheses 1 and 2 of the statement). The idea is that, on such a cell, the braid group acts trivially: conjugation cannot move a central element. Both composites then reduce to the Galois image alone, and they agree because the Galois image is again central.

**Step 1 (decompose the :refterm[bi-filtration]{#hq-bi-filtration} cell).**  By hypothesis 1, every element
$\alpha \in \mathcal{H}_q^{(n, K)}$ factors as:

$$
  \alpha \;=\; e_{\lambda_K} \cdot g(z_K)
$$

where $e_{\lambda_K} \in Z(H_{n_K}(q))$ is the central primitive
idempotent of the dominant cell
([Explicit central primitive idempotents $e_\lambda$ via Jucys–Murphy elements](#prop:explicit-central-idempotent))
and $g(z_K)$ acts by a scalar on each block. In the semisimple algebra $H_{n_K}(q)$ an element that acts by a scalar on each block is a linear combination of central primitive idempotents, so $g(z_K)$ is central as well.

By hypothesis 2, $\beta \in B_{n_K}$ acts by conjugation through its image in $H_{n_K}(q)$, and conjugation fixes both central factors:

$$
  \beta \cdot \alpha \cdot \beta^{-1}
  \;=\;
  (\beta e_{\lambda_K} \beta^{-1})\,(\beta\, g(z_K)\, \beta^{-1})
  \;=\;
  e_{\lambda_K} \cdot g(z_K)
  \;=\; \alpha.
$$

**The braid-group action is trivial on $\mathcal{H}_q^{(n, K)}$**
because it fixes both central factors.

**Step 2 (Galois action on the cell factorisation).**  The action of
$G_{\mathrm{mot}}$ on a factorised element is part of hypothesis 1:

$$
  g_{\mathrm{mot}}(\alpha)
  \;=\;
  e_{\lambda_K'} \cdot g(g_{\mathrm{mot}}(z_K)).
$$

Only one property of the right-hand side is used below: it has the same shape as $\alpha$, a central idempotent $e_{\lambda_K'}$ times a factor $g(g_{\mathrm{mot}}(z_K))$ that acts by a scalar on each block, so it is central. Which central idempotent appears
does not matter for the argument.

**Step 3 (joint composition).**  Compute the two composites:

$$
  \begin{aligned}
    g_{\mathrm{mot}}(\beta \cdot \alpha)
    & \;=\; g_{\mathrm{mot}}(\alpha)
      \quad\text{(Step 1: braid trivial)} \\
    & \;=\; e_{\lambda_K'} \cdot g(g_{\mathrm{mot}}(z_K))
      \quad\text{(Step 2)} \\[4pt]
    \beta \cdot g_{\mathrm{mot}}(\alpha)
    & \;=\; \beta \cdot e_{\lambda_K'} \cdot g(g_{\mathrm{mot}}(z_K)) \cdot \beta^{-1} \\
    & \;=\; e_{\lambda_K'} \cdot g(g_{\mathrm{mot}}(z_K))
      \quad\text{(both factors central).}
  \end{aligned}
$$

Both expressions equal $e_{\lambda_K'} \cdot g(g_{\mathrm{mot}}(z_K))$.
Joint commutativity holds. $\square$

The Lean theorem `centralCell_galois_braid_commute` checks Steps 1 to 3 over any commutative ring $R$ and $R$-algebra $H$, with Step 1 as `braidConjAct_central_smul`.

Both hypotheses are used: without the central factorisation, centrality of $e_{\lambda_K}$ alone does not make the braid action trivial, and without the conjugation hypothesis the computation in Step 1 is not the action in the statement.
