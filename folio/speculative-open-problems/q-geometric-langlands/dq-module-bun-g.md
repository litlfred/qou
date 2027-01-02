Let $X$ be a smooth projective curve over $\mathbb{C}$ and $G$ a connected reductive group with maximal torus $T$ and cocharacter lattice $\Lambda$. Let $\mathrm{Bun}_G(X)$ be the stack of $G$-bundles on $X$.

**Level.** Let $\mathcal{L}$ be a line bundle on $\mathrm{Bun}_G(X)$ and $\kappa$ a symmetric bilinear form on $\Lambda$ with integer values. The line bundle has *level* $\kappa$ if the following holds for all $\lambda, \mu \in \Lambda$. Let $P$ be a $G$-bundle induced from a $T$-bundle of degree $\lambda$. Then $\mu$ gives automorphisms $\mathbb{G}_m \to \mathrm{Aut}(P)$, and they act on the fibre $\mathcal{L}_P$ with weight $\kappa(\lambda, \mu)$. For example, the determinant of the cohomology of the adjoint bundle $\mathfrak{g}_P$ has, up to sign, the level $\kappa(\lambda, \mu) = \mathrm{tr}_{\mathfrak{g}}(\lambda\mu)$.

Let $\mathcal{L}^\times \to \mathrm{Bun}_G(X)$ be the complement of the zero section. Its fibres are copies of $\mathbb{C}^\times$, and each has the loop that goes once around zero.

**Definition.** Let $R$ be a commutative ring and $q \in R$ a unit. A **:defterm[$\mathcal{D}_q$-module on $\mathrm{Bun}_G(X)$]{#dq-module-bun-g}** at level $\mathcal{L}$ is a sheaf of $R$-modules on $\mathcal{L}^\times$ with two properties.

1. *Twist.* It is locally constant along the fibres of $\mathcal{L}^\times \to \mathrm{Bun}_G(X)$, and the loop around zero acts on its stalks as multiplication by $q$.
2. *Nilpotence.* Its singular support is nilpotent, that is, it lies over the cone of nilpotent Higgs fields in $T^*\mathrm{Bun}_G(X)$.

A map of $\mathcal{D}_q$-modules is a map of sheaves. The category is written $\mathcal{D}_q\text{-}\mathrm{mod}(\mathrm{Bun}_G(X))$. This is the category of $q$-monodromic nilpotent sheaves of Ben-Zvi and Nadler \cite[§4.10]{benzvi-nadler2016-betti}, here as an ordinary category and not a derived one.

**Why these are called $\mathcal{D}$-modules.** Over $R = \mathbb{C}$ take a number $c$ with $q = \exp(2\pi i c)$. The $\mathcal{D}$-modules on $\mathrm{Bun}_G(X)$ twisted by the power $\mathcal{L}^c$ correspond, on the regular holonomic side, to the sheaves that satisfy the twist condition. Another choice of $c$ differs by an integer $n$, and the tensor product with $\mathcal{L}^n$ identifies the two kinds of twisted $\mathcal{D}$-modules. So only $q$ matters. The sheaf form needs no exponential, and it makes sense over every commutative ring.

**In terms of paths.** A sheaf that is locally constant on the strata of a stratification is a functor on the category of exit paths: a point goes to the stalk, and a path that leaves a stratum for a larger one goes to the map between the stalks. The loop around zero is an automorphism $\zeta_x$ of every point $x$ of $\mathcal{L}^\times$, and it commutes with every path. So the twist condition reads as follows. For a category $\mathcal{C}$ with an automorphism $\zeta$ of its identity functor, a *$\mathcal{D}_q$-module on $(\mathcal{C}, \zeta)$* is a functor $F$ from $\mathcal{C}$ to $R$-modules such that $F(\zeta_x)$ is multiplication by $q$ for every object $x$.
