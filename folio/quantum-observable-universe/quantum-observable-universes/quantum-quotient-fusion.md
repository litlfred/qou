Let $R$ be a commutative ring and $q \in R^\times$, and let $q^4 - 1$ and $q^6 - 1$ be units of $R$. Let $V$ be a free $R$-module with basis $e_0, e_1$, let $\pi \colon \mathcal{O}_q(\mathrm{SU}(2)) \to H$ be a homomorphism of $R$-algebras, and let $T = \pi(u)$ be the image of the matrix of generators. The algebra $H$ coacts by
$$
  V \to V \otimes H, \quad e_j \mapsto \sum_i e_i \otimes T_{ij}, \qquad V \otimes V \to V \otimes V \otimes H, \quad e_k \otimes e_l \mapsto \sum_{i,j} e_i \otimes e_j \otimes T_{ik}T_{jl} .
$$
An endomorphism of $V$ or of $V \otimes V$ for $H$ is an $R$-linear map that commutes with this coaction. Put $v = e_0 \otimes e_1 - q\,e_1 \otimes e_0$, and let $E$ be the map $V \otimes V \to V \otimes V$ that sends $e_0 \otimes e_1$ to $v$, $e_1 \otimes e_0$ to $-q\,v$, and $e_0 \otimes e_0$ and $e_1 \otimes e_1$ to $0$.

If the only endomorphisms of $V$ for $H$ are the scalars, then the endomorphisms of $V \otimes V$ for $H$ are the maps $s \cdot \mathrm{id} + t\,E$ with $s, t \in R$, and $(s, t)$ is determined by the map.

So a quotient of quantum $\mathrm{SL}_2$ that keeps $V$ simple cannot split $V \otimes V$ further than quantum $\mathrm{SL}_2$ does. For compact quantum groups this follows from the classification by Podleś of the quantum subgroups of $\mathrm{SU}_q(2)$ \cite{podles1995}. Here $H$ is any algebra over any commutative ring in which the two elements are units. A coproduct on $H$ is not needed. At $q = 1$ the statement fails: over the complex numbers the binary dihedral groups, among them the quaternion group of order $8$, act irreducibly on $V$, and $V \otimes V$ has more than two summands.
