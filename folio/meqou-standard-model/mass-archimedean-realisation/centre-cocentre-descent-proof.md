**Items 1–2.** Existence is the direct-sum decomposition. For uniqueness, apply $\pi_Z$ to $x = z + c$ with $z\in Z(A)$, $c\in[A,A]$: since $\pi_Z(z)=z$ and $\pi_Z(c)=0$, $\pi_Z(x)=z$ and then $c = x-z$. Idempotence holds because $\pi_Z(x)\in Z(A)$ is fixed by $\pi_Z$. For $z\in Z(A)$, $zx = z\,x^{\mathrm{desc}} + z\,x^{\mathrm{trans}}$; the first term is central, and $z[a,b]=[za,b]$, so $z[A,A]\subseteq[A,A]$. Uniqueness gives $\pi_Z(zx)=z\,\pi_Z(x)$.

**Item 3.** A trace vanishes on each $ab-ba$, hence on their span $[A,A]$; apply it to $x^{\mathrm{trans}}$.

**Item 4.** An automorphism or anti-automorphism $\theta$ maps $Z(A)$ onto $Z(A)$. It maps commutators to commutators: $\theta(ab-ba) = \theta a\,\theta b-\theta b\,\theta a$, or its negative for an anti-automorphism. So $\theta[A,A]\subseteq[A,A]$, and uniqueness applied to $\theta x = \theta x^{\mathrm{desc}}+\theta x^{\mathrm{trans}}$ gives $\pi_Z(\theta x)=\theta(\pi_Z x)$.

**Item 5.** $\pi_Z(\theta_Z x) = 2\pi_Z x-\pi_Z x = \pi_Z x$, so $\theta_Z(\theta_Z x) = 2\pi_Z x-(2\pi_Z x - x) = x$. On $Z(A)$, $\theta_Z=\mathrm{id}$; on $[A,A]$, $\theta_Z=-\mathrm{id}$.

**Item 6.** It suffices to treat one block $M_d(K)$ with $d\in K^\times$. Its centre is $K\cdot1$. Its commutator span is $\mathfrak{sl}_d$: commutators are traceless, and $E_{ij}=[E_{ii},E_{ij}]$ for $i\ne j$ and $E_{ii}-E_{jj}=[E_{ij},E_{ji}]$ span $\mathfrak{sl}_d$. The intersection is $0$ because $c\cdot 1$ traceless means $cd=0$. The sum is everything: $x = \frac{\mathrm{tr}\,x}{d}\cdot 1+(x-\frac{\mathrm{tr}\,x}{d}\cdot1)$. Summing over blocks gives the formula. A splitting is carried along an algebra isomorphism, because the isomorphism maps centre to centre and commutators to commutators; so the formula holds for every $A$ isomorphic to such a product. For $H_n(q)$, when $q$ and the sums $1 + q^2 + \dots + q^{2(k-1)}$, $2 \le k \le n$, are units, the isomorphism is part (ii) of [the semisimplicity criterion](#meqou-foundations:prop:hecke-semisimple-criterion): there is one block for each partition $\lambda$ of $n$, and $d_\lambda$ is the number of standard tableaux of shape $\lambda$. This is a positive integer, so it is a unit in every field of characteristic $0$; over a general ring its invertibility is part of the hypothesis. The Markov-trace line is item 3.

**Item 7.** Since $\mathfrak d\circ\ell=\mathrm{id}$, $\hat\tau_n\circ\ell=\ell$, so $g_1=\ell(g_1)$ lies in the image. It is not central, because it does not commute with $g_2$, which exists since $n + 1 \ge 3$. To see this, let $H_{n+1}(q)$ act on the free $K$-module with basis $\{e_w : w \in S_{n+1}\}$ by the regular representation of the Iwahori–Hecke algebra: with $Q = q^2$ and $T_i = q g_i$, $T_i e_w$ is $e_{ws_i}$ when this lengthens $w$, and $(Q-1)e_w + Q\,e_{ws_i}$ otherwise. Applied to $e_1$, the products $T_1T_2$ and $T_2T_1$ give $e_{s_2s_1}$ and $e_{s_1s_2}$. These are two different basis vectors, since the two permutations differ, and $K$ is not the zero ring. So $T_1T_2 \neq T_2T_1$, and as $q$ is a unit, $g_1g_2 \neq g_2g_1$.

For $n = 2$ the same is visible in a representation by $2 \times 2$ matrices: over any commutative ring with $q$ invertible,
$$
G_1=\begin{pmatrix}q&1\\0&-q^{-1}\end{pmatrix},\qquad G_2=\begin{pmatrix}-q^{-1}&0\\1&q\end{pmatrix}
$$
satisfy $G_i^2=(q-q^{-1})G_i+1$ and $G_1G_2G_1=G_2G_1G_2$, and the $(1,1)$ entry of $G_1G_2-G_2G_1$ is $1$.

Items 1–5 hold over every commutative ring, and item 7 over every nontrivial one. The splitting hypothesis is not vacuous: it holds, for instance, for every commutative algebra. $\blacksquare$
