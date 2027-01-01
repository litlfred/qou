Let $R$ be a nonzero commutative ring and $V = R^N$ with $N \ge 1$. A *form* in $a$ vectors and $b$ covectors is a map $t(v_1, \dots, v_a; \varphi_1, \dots, \varphi_b)$ that is linear in each $v_k \in V$ and each $\varphi_l \in V^*$. It has values over every commutative $R$-algebra $S$, through its coefficients. It is *invariant* if
$$
  t(g v_1, \dots, g v_a;\ \varphi_1 g^{-1}, \dots, \varphi_b g^{-1}) = t(v_1, \dots, v_a;\ \varphi_1, \dots, \varphi_b)
$$
for every $S$ and every automorphism $g$ of $S^N$ acting trivially on the top exterior power $\Lambda^N(S^N)$.

1. *A nonzero invariant form in $a$ vectors and $b$ covectors exists if and only if $a \equiv b \pmod N$.*
2. *The same holds for the forms over $R = \mathbb{C}$ that are invariant under the group $\mathrm{SU}(N)$.*

An invariant form is a map $V^{\otimes a} \otimes (V^*)^{\otimes b} \to \mathbf{1}$, and an invariant tensor $\mathbf{1} \to V^{\otimes a} \otimes (V^*)^{\otimes b}$ is an invariant form in $b$ vectors and $a$ covectors. The condition is symmetric in $a$ and $b$. So $a$ triples and $b$ antitriples of $\mathrm{SU}(3)$ contain a singlet exactly if $a \equiv b \pmod 3$. This is the standard criterion \cite{fulton-harris1991}; the ring $R$ here is arbitrary, and the representations need not be sums of irreducible ones.
