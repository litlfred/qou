Let $\mathcal{C}_k$ be the level-$k$ semisimplified Temperley–Lieb category at a primitive $2(k+2)$-th root of unity $q$, with simple objects $L_0, \dots, L_k$, where $L_j$ has spin $j/2$. The twist of $L_j$ is $\theta_j = e^{2\pi i h_j}$ with conformal weight
$$
  h_j = \frac{j(j+2)}{4(k+2)},
$$
and only the exponent $h_j \in \mathbb{Q}$ enters below. Kirillov and Ostrik \cite{kirillov-ostrik2002} classify the connected commutative separable algebras in $\mathcal{C}_k$: they are $L_0$ at every level, $L_0 \oplus L_k$ when $4 \mid k$ (type $D_{2n}$), $L_0 \oplus L_6$ at $k = 10$ (type $E_6$), and $L_0 \oplus L_{10} \oplus L_{18} \oplus L_{28}$ at $k = 28$ (type $E_8$). These algebras are the "finite subgroups" of quantum $SU(2)$ at roots of unity, the $q$-analogue of McKay's correspondence \cite{mckay1980graphs}. The exact content proved here is the following.

1. Every summand of such an algebra has $h_j \in \mathbb{Z}$. At $k = 28$ the labels with integer weight are exactly $0, 10, 18, 28$, the summands of the $E_8$ algebra. At $k = 16$, the Coxeter level of $E_7$, they are only $0$ and $16$. So the $E_7$ level carries the $D_{10}$ algebra and no algebra of $E_7$ shape.

2. The second local module of the $E_8$ algebra, $L_6 \oplus L_{12} \oplus L_{16} \oplus L_{22}$, has weights $\tfrac25, \tfrac25 + 1, \tfrac25 + 2, \tfrac25 + 4$. All of them are $\equiv \tfrac25 \pmod 1$, and the central charge $c = 3k/(k+2)$ is $\tfrac{14}{5}$. These are the twist and central charge of the Fibonacci category. At level $3$, $L_2$ has the same weight $\tfrac25$: this is the Fibonacci object that appears at a primitive fifth root of unity.

3. The dimensions $d = (1, 2, 3, 4, 5, 6, 4, 2, 3)$ of the irreducible representations of the binary icosahedral group $2I$ satisfy $\tilde E_8\, d = 2d$ for the adjacency matrix of the affine $E_8$ graph. They also give $\sum_i d_i^2 = 120 = |2I|$ and $\sum_i d_i = 30 = 28 + 2$. So the double cover of the icosahedral $A_5$ of [Klein's bridge](#conj:klein-bring-icosahedral-bridge) \cite{klein1888} fixes the level $k = 28$.

4. The integer-weight test is necessary but not sufficient. At $k = 13$ the label $10$ has integer weight, yet $L_0 \oplus L_{10}$ fails the positivity that modular invariance forces on $S$-matrix row sums, $\sin(\pi n/15) + \sin(11\pi n/15) \ge 0$ for $n = 1, \dots, 14$.

Statements 1 to 4 are exact computations over $\mathbb{N}$, $\mathbb{Z}$ and $\mathbb{Q}$, together with the sign of a sine at rational multiples of $\pi$. The same Lean library proves three further facts. In the $D$ series, $L_k$ has quantum dimension $[k+1]_q = 1$ at every level, its $S$-row is $(-1)^j$ times the vacuum row, and its twist is trivial exactly when $4 \mid k$. Over any commutative ring, $q^8 P_{E_8}(q + q^{-1}) = \Phi_{60}(q)$, where $P_{E_8}$ is the characteristic polynomial of the $E_8$ graph; the analogous identities hold for $E_6$ and $E_7$. Up to level $120$, $L_0 \oplus L_j$ passes both tests only for type $D_{2n}$ and $E_6$.

Read together with the deformation result that the icosahedral symmetry of Bring's curve survives $q$-deformation only at special $q$, this places that symmetry at $q = e^{\pi i/30}$, as the $E_8$ algebra. Its local modules give the Fibonacci category, the same category that the pentagon admits only at a root of unity.
