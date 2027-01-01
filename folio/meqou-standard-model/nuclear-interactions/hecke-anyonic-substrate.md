*Let $K$ be a closed braid representing a QOU particle. Let $T_w \in H_n(R, q)$ be its :refterm[Hecke normal form]{#meqou-foundations:hecke-normal-form} at a generic deformation parameter $q$. The topological statistics of $K$ are governed by the :refterm[braid group]{#meqou-foundations:braid-group} $B_n$ acting on $T_w$ through the surjection $R[B_n] \twoheadrightarrow H_n(R, q)$, $\sigma_i \mapsto \sigma_i$, of [the braid-generator proposition](#prop:hecke-braid-generators-generate), modulo the Hecke quadratic relation:*

$$
  (\sigma_i - q)(\sigma_i + q^{-1}) = 0.
$$

*Every particle in the :refterm[aether]{#meqou-annexes:aether} is an anyon \cite{kitaev2006, nayak2008}. Exchanging two particles multiplies the wavefunction by a topological braiding matrix rather than a $\pm 1$ permutation sign. Bosonic and fermionic statistics are not fundamental. They emerge as the image of anyonic braiding under the observation functor $\tau$.*

**Algorithmic role.**
*The reduction engine processes every transition as a braid-group element acting on $H_n(R, q)$ via $\sigma_i \mapsto \sigma_i$. No $\pm 1$ shortcuts exist at intermediate steps. At generic $q$, the braid matrices accumulate geometric information. Only the final trace under $\tau$ collapses this data onto a $\pm 1$ statistic.*

**Conjectural status.**
*The Schur–Weyl identification of $H_n(q)$-modules with anyon Hilbert spaces is classical. The conjecture is that the entire particle spectrum of the aether realizes exactly as $H_n(R, q)$-modules. No particle escapes the anyonic aether prior to observation. Proving exhaustion requires the cyclotomic Hecke--KLR isomorphism \cite{brundankleshchev2009} for the KLR algebras of \cite{khovanovlauda2009}.*
