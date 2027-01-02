In the [phase-transition boundary](#def:phase-transition-boundary), no Hecke extension class obstructs the liquid phase, so none can account for sublimation. There are no non-split extensions here to carry one. The symmetric and antisymmetric channels are the $q$- and $-q^{-1}$-eigenspaces of the braiding $\sigma$ ([The Iwahori--Hecke algebra $H_n(q)$ as a categorical quotient](#meqou-foundations:rem:hecke-algebra-from-braiding)), and the eigenprojections
$$
  e_{+} = \frac{\sigma + q^{-1}}{[2]_q},
  \qquad
  e_{-} = \frac{q - \sigma}{[2]_q}
$$
are orthogonal idempotents summing to $1$ whenever $[2]_q$ is invertible, which is the same condition the two critical temperatures of the definition already require, since they divide by it. So $V^{\otimes 2} = S^2 V \oplus \Lambda^2 V$ is a direct sum, not an extension. For general $n$ the conclusion follows instead from semisimplicity: at an :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} that is not a root of unity, $H_n(q)$ is semisimple ([Complete decomposition of the tensor tower](#meqou-foundations:prop:knot-eigenbasis-complete)(1)), so every short exact sequence of $H_n(q)$-modules splits and $\mathrm{Ext}^1_{H_n(q)}$ vanishes on every pair of modules.

Over the Laurent ring $\mathbb{Z}[q, q^{-1}]$, where $[2]_q$ is not invertible, extensions of the antisymmetric channel by the symmetric one are classified by $\mathbb{Z}[q, q^{-1}] / ([2]_q) \cong \mathbb{Z}[q, q^{-1}] / (q^2 + 1) \cong \mathbb{Z}[i]$. That group is supported on $q^2 = -1$, which no real $q$ meets, so the archimedean realisation never leaves the split case. What selects sublimation over a stable liquid phase is left open.
