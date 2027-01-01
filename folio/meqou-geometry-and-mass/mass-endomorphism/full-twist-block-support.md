*Let $R$ be a non-zero commutative ring and $q$ a unit of $R$ such that $q^{2k} - 1$ is invertible for every integer $k \neq 0$ (as over $\mathbb{Q}(q)$; this is what Hoefsmit's scalars require). Let $\Phi = (\Phi_\mu)_\mu$ be an element of a product of seminormal modules $S^\mu$, $\mu \vdash n$, with Hoefsmit's scalars, and let $\kappa_\mu$ be the total content of $\mu$ (the sum over its cells of column minus row). Then*

$$
  \Delta_n^2 \, \Phi = \Phi
  \quad\Longleftrightarrow\quad
  \Phi_\mu = 0 \ \text{ for every } \mu \text{ with } \kappa_\mu \neq 0 .
$$

*On two strands more is true: in any $R$-algebra with $\sigma^2 = h\sigma + 1$ for a scalar $h \in R$ such that $h x = 0$ forces $x = 0$, the only element fixed by $\Delta_2^2 = \sigma^2$ is $0$.*

For the [saturated-shell conjecture](#conj:categorical-neutrality-saturated-shells) this means the following. Whenever $q$ and the quantum integers $[1]_q, \dots, [n]_q$ are units of $R$, $H_n(R, q)$ is split separable and decomposes as the product of the endomorphism blocks $\mathrm{End}_R(S^\mu)$ ([the separability theorem](#meqou-foundations:prop:hecke-separable-quantum-integers); cf. \cite{mathas1999}). So if $\Phi_n$ lies in the image of $H_n(R, q)$, the conjecture says exactly that $\Phi_n$ is supported on the blocks of content sum zero, among the blocks that survive in that image. Every self-conjugate shape has content sum zero, but the converse fails from $n = 15$ on: at the magic number $n = 20$, the shapes $(6,4,4,3,3)$ and $(5,5,5,3,1,1)$ have $\kappa = 0$ and are not self-conjugate. At the magic number $n = 2$ the two shapes have $\kappa = \pm 1$, so the conjecture there says $\Phi_2 = 0$.
