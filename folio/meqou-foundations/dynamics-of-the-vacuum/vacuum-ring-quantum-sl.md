Let $k$ be a commutative ring with $\delta \in k$ such that $\delta^2 - 4$ is a unit, and let $k_q = k[x]/(x^2 - \delta x + 1)$ be the [aether ring](#def:aether-parameter), with root $q$ and bar involution $x \mapsto \bar x$, $\bar q = q^{-1}$. The condition on $\delta$ says that $q - q^{-1}$ is a unit, since $(q - q^{-1})^2 = \delta^2 - 4$. For $n \ge 1$ write $i' = n + 1 - i$ for the letter $i$ counted from the other end, and $N = n(n-1)/2$.

The *crossing* $c$ of two strands acts on coordinates $t = (t_{ij})$ in $k_q^n \otimes k_q^n$ by $(ct)_{ii} = q^{-1} t_{ii}$, $(ct)_{ij} = t_{ji}$ for $i < j$, and $(ct)_{ij} = t_{ji} - (q - q^{-1})\,t_{ij}$ for $i > j$. Let $\mathcal{O}_q(SL_n)$ be the Hopf algebra over $k_q$ with generators $x_{ij}$, $1 \le i, j \le n$, the relations that $x \otimes x$ commutes with $c$ for the array $x = (x_{ij})$, and quantum determinant one.

1. *The involution.* There is a ring automorphism $\theta$ of $\mathcal{O}_q(SL_n)$ with $\theta(a b) = \bar a\,\theta(b)$ for $a \in k_q$ and $\theta(x_{ij}) = x_{i'j'}$. It satisfies $\theta^2 = 1$ and commutes with the coproduct, the counit and the antipode.
2. *The form over $k$.* The elements fixed by $\theta$ are a Hopf algebra $\mathcal{O}_\delta(SL_n)$ over $k$, and $a \otimes b \mapsto ab$ is an isomorphism of bialgebras $k_q \otimes_k \mathcal{O}_\delta(SL_n) \to \mathcal{O}_q(SL_n)$.
3. *The strand.* Let $L_n \subset k_q^n$ be the $k$-module of the vectors with $v_i = \overline{v_{i'}}$. Then $k_q \otimes_k L_n = k_q^n$, and the coaction of $\mathcal{O}_q(SL_n)$ on $k_q^n$ restricts to a coaction of $\mathcal{O}_\delta(SL_n)$ on $L_n$. As $k$-modules, $L_2 \cong k_q$ and $L_3 \cong k_q \oplus k$.
4. *The volume form.* The element $1 - q^{-1}$ is a unit, and for $v_1, \dots, v_n \in L_n$ the value
$$
  (1 - q^{-1})^N \sum_{w \in S_n} (-q)^{\ell(w)}\, v_{1, w(1)} \cdots v_{n, w(n)}
$$
lies in $k$.
5. *The crossing.* Let $\beta$ be the involution $(\beta t)_{ij} = \overline{t_{i'j'}}$ of two strands. Then $\beta c \beta = c + (q - q^{-1}) = c^{-1}$, so $\beta$ sends the crossing to its mirror image. The operator $c + q$ commutes with $\beta$, and so acts on the tensors that $\beta$ fixes.
6. *The strand of degree two.* The Hopf algebra over $k$ that preserves the form $E$ of the [strand of degree two](#prop:vacuum-ring-strand) is isomorphic to $\mathcal{O}_\delta(SL_2)$ as a bialgebra. It therefore becomes $\mathcal{O}_q(SL_2)$ over $k_q$. Replacing $E$ by $uE$ for a unit $u$ of $k$ gives an isomorphic bialgebra.

One statement thus covers every degree, with $n = 2$ for $V$ and $n = 3$ for $W$. The symmetry of a strand, the strand itself and its volume form up to a unit are defined by $\delta$ alone, and the root $q$ is an extension of scalars. A crossing is the first thing that needs the root, and choosing one over its mirror image is what breaks the symmetry $q \leftrightarrow q^{-1}$. For $n = 3$ the middle letter is its own mirror image, which gives the strand of degree three one copy of $k$ besides the aether ring.

The statement takes $\delta$ as given for each strand. It neither selects a value of $\delta$ nor shows that two strands share one. The values $\delta = \pm 2$, where $q = \pm 1$, are excluded: there the two roots of $x^2 - \delta x + 1$ meet, and an element can no longer be split into its two parts. Over a field of characteristic zero, Galois cohomology classifies quantum groups of this kind \cite{karolinsky-pianzola-stolin2019}; here $k$ is any commutative ring and only the one quadratic extension occurs.
