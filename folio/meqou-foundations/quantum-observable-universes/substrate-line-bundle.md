Let $(\mathbf{C}, A, \tau)$ be a [model of a quantum universe](#def:quantum-universe-model) over a commutative ring $R$, equipped with [weight decomposition](#def:weight-decomposition) $(\pi_H, \pi_V)$ and [Reeb derivation](#def:categorical-reeb) $\xi$.

The **:defterm[aether line bundle]{#aether-line-bundle}** is the trivial $\mathbb{G}_m$-torsor

$$
  \mathcal{Q}
  = 
  \mathrm{End}(\emptystrand) \otimes_\mathbb{Z} \mathbb{G}_m
   \to 
  \mathrm{Spec}R,
$$

with fibre $\mathbb{G}_m(R) = R^\times$ over each $R$-point. A **:refterm[aether]{#meqou-annexes:aether} section** is a global section $q \colon \mathrm{Spec}R \to \mathcal{Q}$, that is, an element $q \in R^\times$.

Over $\mathbb{G}_m = \mathrm{Spec}\mathbb{Z}[q, q^{-1}]$, the **universal aether differential** is

$$
  \mathbf{d}
  = 
  q^{-1}d + (1 - q^{-1})\pi_V \circ d
   \in 
  \mathrm{Hom}_{\mathbb{Z}[q,q^{-1}]}\!
  \bigl(\Omega^k(A), \Omega^{k+1}(A)\bigr).
$$
