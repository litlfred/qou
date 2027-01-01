Let $X$ be a smooth projective curve of genus $g$ over $\mathbb{C}$. Let $T$ be a torus with cocharacter lattice $\Lambda$ and dual torus $\check T$, and let $\kappa$ be an even symmetric bilinear form on $\Lambda$, the *level*. Put $L = H_1(X, \mathbb{Z}) \otimes \Lambda$ and let $\omega$ be the tensor product of the intersection form with $\kappa$. Let $R$ be a commutative ring and $q \in R$ a unit.

**The automorphic side.** The level gives a line bundle on $\mathrm{Bun}_T(X)$. The objects are the local systems of $R$-modules on the complement of its zero section that have monodromy $q$ along the fibre \cite{benzvi-nadler2016-betti}. Both sides are taken as ordinary categories, not derived ones. The components of $\mathrm{Bun}_T(X)$ are indexed by the degree $\lambda \in \Lambda$, and each is, up to homotopy, a torus with fundamental group $L$ times $BT$. So an object is a family of $R$-modules $M_\lambda$ with two properties.

- *The group $E$ acts on $M_\lambda$, and its central element $1 \in \mathbb{Z}$ acts as $q$.* Here $E$ is the central extension of $L$ by $\mathbb{Z}$ with commutator $\omega$, the fundamental group of the complement of the zero section over the torus.
- *For every $\mu \in \Lambda$ the scalar $q^{\kappa(\lambda, \mu)}$ acts on $M_\lambda$ as $1$.* This is the condition from $BT$, because the line bundle has weight $\kappa(\lambda, \cdot)$ there in degree $\lambda$.

**The spectral side.** Fix a bilinear form $c$ on $L$ with $c(v, w) - c(w, v) = \omega(v, w)$. The *quantum torus* $\mathcal{O}_q$ is the free $R$-module on $X_v$, $v \in L$, with
$$
  X_v\,X_w = q^{c(v, w)}\,X_{v + w} .
$$
The objects are the $\Lambda$-graded $\mathcal{O}_q$-modules on which $q^{\kappa(\lambda, \mu)}$ acts as $1$ in degree $\lambda$, for all $\mu$. The grading is the action of $\check T$, and the condition says that the quantum moment map is trivial.

1. *(The correspondence.) The two sides are equivalent, for every unit $q$. If $q^{\kappa(\lambda_0, \mu)} = 1$ for all $\mu$, the equivalence takes the shift of the degree by $\lambda_0$, a Hecke operator, to the tensor product with the character $\lambda_0$ of $\check T$.*
2. *(The value at $q = 1$.) At $q = 1$ the condition on the degrees is empty, and $\mathcal{O}_1$ is the group ring $R[L]$, the ring of functions on $\mathrm{Hom}(H_1(X, \mathbb{Z}), \check T)$. So the spectral side is the category of quasi-coherent sheaves on $\mathrm{Hom}(H_1(X, \mathbb{Z}), \check T) \times B\check T$, the classical stack of $\check T$-local systems on $X$.*
3. *(What a limit can reach.) Let $R$ be a domain, and let $M$ be an object whose $M_\lambda$ have no $R$-torsion. Then $M_\lambda = 0$ for every $\lambda$ with $q^{\kappa(\lambda, \mu)} \neq 1$ for some $\mu$.*

The construction commutes with ring homomorphisms $R \to R'$. So over $R = \mathbb{Z}[q, q^{-1}]$ it is one family, and its value at $q = 1$ is an equivalence. By item 3 the family is not constant in a strong sense. If $\kappa$ is non-degenerate and $q$ is not a root of unity in a domain $R$, only the degree $0$ remains. All other degrees appear only over roots of unity, and at $q = 1$ all of them are present. An object at $q = 1$ of degree $\lambda \neq 0$ is therefore not the limit of a torsion-free family.
