*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the Borel regulator--Bloch--Wigner proportionality theorem](#meqou-geometry-and-mass:thm:borel-regulator-equals-bloch-wigner); this annex entry preserves the original cross-reference target and annex context.

Let $D(z) = \operatorname{Im} \mathrm{Li}_2(z) + \log|z| \, \arg(1 - z)$ be the Bloch–Wigner function. For a commutative ring $R$ with many units and a ring homomorphism $\sigma \colon R \to \mathbb{C}$ let $D_\sigma \colon B(R) \otimes \mathbb{Q} \to \mathbb{R}$ be the linear map given by $[u] \mapsto D(\sigma(u))$. It is defined because $D$ satisfies the five-term relation. Let $\beta$ be the isomorphism of [Suslin's theorem](#thm:suslin-bloch-group) from $K_3(R) \otimes \mathbb{Q}$ modulo symbols onto $B(R) \otimes \mathbb{Q}$, and write $\beta$ also for the maps to $B(R) \otimes \mathbb{Q}$ that it gives on $K_3(R) \otimes \mathbb{Q}$ and on $H_3(\mathrm{GL}_N(R); \mathbb{Q})$.

On the positive definite hermitian $N \times N$ matrices, the form $\operatorname{Im} \operatorname{tr}\bigl( (x^{-1} dx)^3 \bigr)$ is closed and invariant under $x \mapsto g x g^*$. Integrated over straight simplices, it gives a linear map $\omega_\sigma \colon H_3(\mathrm{GL}_N(R); \mathbb{Q}) \to \mathbb{R}$. *Borel's regulator* on $K_3$ at a complex place of a number field is the class of this form in group cohomology, restricted to $K_3$.

There is one real number $c \neq 0$ with the following properties.

1. For every commutative ring $R$ with many units, every $\sigma \colon R \to \mathbb{C}$ and every $N$, one has $\omega_\sigma(x) = c\, D_\sigma(\beta(x))$ for all $x \in H_3(\mathrm{GL}_N(R); \mathbb{Q})$.
2. Let $K$ be a number field, and let $R \subseteq K$ be a subring that is finitely generated as a $\mathbb{Z}$-module and has $K$ as its field of fractions, for example the ring of integers. For every $x \in K_3(R) \otimes \mathbb{Q}$ and every complex place $\sigma$ of $K$, Borel's regulator of $x$ at $\sigma$ is $c\, D_\sigma(\beta(x_K))$, where $x_K$ is the image of $x$ in $K_3(K) \otimes \mathbb{Q}$.

Let $K$ be a number field with $r_2$ complex places. The maps $D_\sigma$ at these places together give isomorphisms of real vector spaces

$$
B(K) \otimes \mathbb{R} \;\cong\; \mathbb{R}^{r_2}, \qquad K_3^{\mathrm{ind}}(K) \otimes \mathbb{R} \;\cong\; \mathbb{R}^{r_2},
$$

where $K_3^{\mathrm{ind}}(K) \otimes \mathbb{Q}$ is $K_3(K) \otimes \mathbb{Q}$ modulo symbols. In particular an element of $B(K) \otimes \mathbb{Q}$ is zero when $D_\sigma$ vanishes on it at every complex place. The relation between the regulator and the dilogarithm goes back to Bloch and Suslin \cite{bloch2000, suslin1991}.
