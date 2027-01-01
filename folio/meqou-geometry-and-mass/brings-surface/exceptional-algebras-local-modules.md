This finds all modules over the algebras of [type $E_6$ and $E_8$](#prop:exceptional-algebras-level-k), and which of them are local. The hypotheses are the same: $R$ is a commutative ring, $k = 10$ or $k = 28$, and $q, \iota \in R$ with $q$ invertible, $\iota^2 = -1$ and $\delta = q^2 + q^{-2}$. The quantum integers $[1], \dots, [k+1]$ and the number $2(k+2)$ are invertible, $[k+2] = 0$, and $(-q^2)^{k+2} = -1$. Let $A$ be the algebra $V_0 \oplus V_6$ for $k = 10$ and $V_0 \oplus V_{10} \oplus V_{18} \oplus V_{28}$ for $k = 28$, and let $\Gamma$ be the Dynkin diagram $E_6$ or $E_8$. An $A$-module $M$ is *local* when the action $A \otimes M \to M$ does not change after a full turn of $A$ around $M$, that is, after the double braiding.

1. **All modules.** There is one $A$-module $M_c$ for every vertex $c$ of $\Gamma$. The endomorphisms of $M_c$ are the scalars $R$, and there are no nonzero morphisms between $M_c$ and $M_d$ for $c \neq d$. Every $A$-module is a direct summand of a finite direct sum of modules $M_c$.
2. **Local modules for $E_6$.** The modules of the three end vertices are
$$V_0 \oplus V_6 = A, \qquad V_4 \oplus V_{10}, \qquad V_3 \oplus V_7.$$
They are local, and every local module is a direct summand of a finite direct sum of these three.
3. **Local modules for $E_8$.** The modules of the ends of the two longest arms are
$$V_0 \oplus V_{10} \oplus V_{18} \oplus V_{28} = A, \qquad V_6 \oplus V_{12} \oplus V_{16} \oplus V_{22}.$$
They are local, and every local module is a direct summand of a finite direct sum of these two.

If $R \neq 0$, no other $M_c$ is local. Whenever $(0)$ is a maximal ideal of $R$, part 1 says that the $M_c$ are the simple $A$-modules, and parts 2 and 3 list the simple local ones. Over the complex numbers this is a theorem of Kirillov and Ostrik \cite{kirillov-ostrik2002}.
