Let $\mathcal{C}$ be a small category with an automorphism $\zeta$ of its identity functor, $R$ a commutative ring and $q \in R$ a unit. A [$\mathcal{D}_q$-module](#def:dq-module-bun-g) on $(\mathcal{C}, \zeta)$ is a functor $F$ from $\mathcal{C}$ to $R$-modules such that every $F(\zeta_x)$ is multiplication by $q$.

1. *(Loops of finite order.) Let $x$ be an object with $\zeta_x^n = 1$ for an integer $n$. Then $q^n$ acts as $1$ on $F(x)$ for every $\mathcal{D}_q$-module $F$. If $q^n - 1$ is a unit, then $F(x) = 0$.*
2. *(One open point.) Let $o$ be an object with these properties: the endomorphisms of $o$ are the powers of $\zeta_o$, and these are all different; every object that receives a map from $o$ is isomorphic to $o$; every object $y$ that is not isomorphic to $o$ has an integer $n$ with $\zeta_y^n = 1$ and $q^n - 1$ a unit. Then $F \mapsto F(o)$ is an equivalence from the $\mathcal{D}_q$-modules to the $R$-modules.*
3. *(The value at $q = 1$.) Let $\bar{\mathcal{C}}$ be the category $\mathcal{C}$ with every $\zeta_x$ made equal to $1$. For $q = 1$ the $\mathcal{D}_q$-modules on $(\mathcal{C}, \zeta)$ are all the functors from $\bar{\mathcal{C}}$ to $R$-modules.*

**Application to bundles.** Let $\mathcal{L}$ be a line bundle of level $\kappa$ on $\mathrm{Bun}_G(X)$.

- *Where a $\mathcal{D}_q$-module vanishes.* Let $\mathbb{G}_m$ act on a bundle $P$ by automorphisms, with weight $n$ on the fibre $\mathcal{L}_P$. Then the $n$-th power of the loop around zero can be contracted in $\mathcal{L}^\times$ over the point $P$. By item 1 every $\mathcal{D}_q$-module has stalk zero at $P$ if $q^n - 1$ is a unit. In particular this holds for a bundle induced from a $T$-bundle of degree $\lambda$ as soon as $q^{\kappa(\lambda, \mu)} - 1$ is a unit for some $\mu$.
- *Tori.* For $G = T$ every bundle of degree $\lambda$ has the automorphisms $T$, and nilpotence says that the sheaf is locally constant. So the $\mathcal{D}_q$-modules are exactly the automorphic side of the [correspondence for a torus](#thm:q-gl-betti-torus).
- *The classical case.* For $q = 1$ a $\mathcal{D}_q$-module is a sheaf on $\mathrm{Bun}_G(X)$ with nilpotent singular support. This is the automorphic side of the classical correspondence in its topological form \cite{benzvi-nadler2016-betti}.
- *The projective line.* Let $X = \mathbb{P}^1$, let $\kappa$ be non-degenerate, and let $q^n - 1$ be a unit for every $n \geq 1$, for example $q$ not a root of unity in a field. Then for every connected reductive $G$ the stalk at the trivial bundle is an equivalence
$$
  \mathcal{D}_q\text{-}\mathrm{mod}(\mathrm{Bun}_G(\mathbb{P}^1)) \xrightarrow{\ \sim\ } R\text{-}\mathrm{mod} .
$$
  At $q = 1$ all bundles contribute, and there are infinitely many if $G$ is not trivial.
