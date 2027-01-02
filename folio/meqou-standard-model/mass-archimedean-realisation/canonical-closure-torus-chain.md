*Let $W$ be the canonical nuclear word of the
[interface composition](#def:canonical-braid-interface-composition) of the
[atomic braid](#def:atomic-braid) on $3A$ strands, $A \ge 1$, and resolve all
of its averaged letters to the same crossing sign (the $\sigma$ branch or the
$\sigma^{-1}$ branch). By the [chain decomposition](#prop:canonical-closure-nucleon-chain)
its closure is a connected sum $L = N_0 \# N_1 \# \cdots \# N_{A-1}$ of the
closures of its nucleon blocks. On the $\sigma$ branch a proton block closes to
the hyperbolic link $L9n10$ and a neutron block to $L11a252$; on the
$\sigma^{-1}$ branch to $L9a21$ and $L11n202$. Each $N_k$ has bridge number
$3$, and*

$$
  b(L) \;\ge\; 2A+1 .
$$

The [upper bound](#prop:canonical-closure-bridge-upper-bound) $b(L) \le 2A+1$ is proved, so the conjecture is equivalent to
$$
  b(L) = 2A+1,
  \qquad \inf_{\text{isotopy class}} \int \kappa\, ds \;=\; 2\pi\,(2A+1),
$$
the second by [Milnor's theorem](#meqou-geometry-and-mass:prop:milnor-total-curvature-bridge-number).

**The nucleon pieces**

A nucleon block has eleven letters on generators $3k, 3k+1$, its first six
the confinement core $(\sigma_0\sigma_1^{-1})^3$; two of them are averaged.

| block | $\sigma$ branch | $\sigma^{-1}$ branch |
|---|---|---|
| proton $\sigma_0\sigma_1^{-1}\sigma_0\sigma_1^{-1}\sigma_0\sigma_1^{-1}\,\sigma_0\,\bar\sigma_0\,\bar\sigma_1\,\sigma_0^2$ | $L9n10$ (non-alternating) | $L9a21$ (determinant $50$) |
| neutron $\sigma_0\sigma_1^{-1}\sigma_0\sigma_1^{-1}\sigma_0\sigma_1^{-1}\,\bar\sigma_0^2\,\sigma_1^{-1}\,\sigma_0^2$ | $L11a252$ (determinant $124$) | $L11n202$ (non-alternating) |

Here $\bar\sigma$ is an averaged letter. All four links are hyperbolic, with
two components. Because the core interleaves $\sigma_0$ and $\sigma_1$, a
block is not a power of a single generator, and its closure is not a
$2$-strand torus link.

**Scope**

The statement is per uniform branch. The canonical Hecke element is not a
link: its $2A+1$ averaged letters have no crossing sign, and a statement about
the un-resolved object does not exist. On a mixed branch the bridge count can
fail: resolving the proton's two averaged letters to $\sigma^{-1}, \sigma$
gives the two-bridge link $L7a6$. Nothing here connects curvature to binding.
