**Proof** (in the case of a cell with a central factorisation, hypotheses 1 and 2 of the statement). The idea is that, on such a cell, the braid group acts trivially: conjugation cannot move a central element. Both composites then reduce to the Galois image alone, and they agree because the Galois image is again central. **Step 1 (decompose the :refterm[bi-filtration]{#hq-bi-filtration} cell).**  By hypothesis 1, every element
$\alpha \in \mathcal{H}_q^{(n, K)}$ factors as:

$$
  \alpha \;=\; e_{\lambda_K} \cdot g(z_K)
$$

where $e_{\lambda_K} \in Z(H_{n_K}(q))$ is the central primitive
idempotent of the dominant cell
([Explicit central primitive idempotents $e_\lambda$ via Jucys–Murphy elements](#prop:explicit-central-idempotent))
and $g(z_K)$ is a depth-$n$ grouplike at the shape parameter $z_K \in F^\times$.

By centrality of $e_{\lambda_K}$ in $H_{n_K}(q)$, the action of
$\beta \in B_{n_K}$ via the standard representation factors as

$$
  \beta \cdot \alpha \cdot \beta^{-1}
  \;=\;
  (\beta \cdot e_{\lambda_K} \cdot \beta^{-1}) \cdot g(z_K)
  \;=\;
  e_{\lambda_K} \cdot g(z_K)
  \;=\; \alpha.
$$

**The braid-group action is trivial on $\mathcal{H}_q^{(n, K)}$**
— it fixes both factors (centrality + grouplike-as-scalar).

**Step 2 (Galois action on the cell factorisation).**  The action of
$G_{\mathrm{mot}}$ on a factorised element is part of hypothesis 1:

$$
  g_{\mathrm{mot}}(\alpha)
  \;=\;
  e_{\lambda_K'} \cdot g(g_{\mathrm{mot}}(z_K)).
$$

Only one property of the right-hand side is used below: its idempotent
factor $e_{\lambda_K'}$ is again central, so the Galois image is again a
central element times a blockwise scalar. Which central idempotent appears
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
      \quad\text{(centrality of } e_{\lambda_K'}\text{).}
  \end{aligned}
$$

Both expressions equal $e_{\lambda_K'} \cdot g(g_{\mathrm{mot}}(z_K))$.
Joint commutativity holds. $\square$

The Lean theorem `centralCell_galois_braid_commute` checks Steps 1 to 3 over any commutative ring $R$ and $R$-algebra $H$, with Step 1 as `braidConjAct_central_smul`.

Both hypotheses are used: without the central factorisation, centrality of $e_{\lambda_K}$ alone does not make the braid action trivial, and without the conjugation hypothesis the computation in Step 1 is not the action in the statement.
