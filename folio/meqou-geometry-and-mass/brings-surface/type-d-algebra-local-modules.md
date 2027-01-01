This finds all modules over the algebras of [type $D$](#prop:type-d-algebra-level-k), which of them are local, and which of the two exceptional ones are dual to each other. Let $m \geq 2$ be even and $k = 2m$. Let $R$ be a commutative ring and $q, \iota \in R$ with $q$ invertible, $\iota^2 = -1$ and $\delta = q^2 + q^{-2}$. The quantum integers $[1], \dots, [k+1]$ and the number $2(k+2)$ are invertible, $[k+2] = 0$, and $(-q^2)^{k+2} = -1$. Let $\Gamma$ be the diagram $D_{m+2}$: an arm with the vertices $0, 1, \dots, m-1$, and two more vertices $m$ and $m+1$, both joined to $m-1$. An $A$-module $M$ is *local* when the action $A \otimes M \to M$ does not change after a full turn of $A$ around $M$, that is, after the double braiding.

There is a commutative separable algebra $A$ on the object $V_0 \oplus V_k$ with the following modules.

1. **All modules.** There is one $A$-module $M_c$ for every vertex $c$ of $\Gamma$, and $M_0 = A$. The endomorphisms of $M_c$ are the scalars $R$, and there are no nonzero morphisms between $M_c$ and $M_d$ for $c \neq d$. Every $A$-module is a direct summand of a finite direct sum of modules $M_c$.
2. **Local modules.** For even $c < m$ the module $M_c$ is $V_c \oplus V_{k-c}$ as an object. The modules $M_m$ and $M_{m+1}$ are two different modules on the same object $V_m$. All of these are local, and every local module is a direct summand of a finite direct sum of them. If $R \neq 0$, no other $M_c$ is local.
3. **Duality of the two modules on $V_m$.** Call $N$ dual to $M$ when there is a perfect pairing $p : M \otimes N \to \emptystrand$ that is invariant, $p(am, n) = p(m, an)$, where $a \in A$ is moved past $m$ by the braiding.
   * If $4 \mid m$, each of $M_m$ and $M_{m+1}$ is its own dual, and for $R \neq 0$ neither is dual to the other.
   * If $m \equiv 2 \pmod 4$, they are dual to each other, and for $R \neq 0$ neither is its own dual.

Whenever $(0)$ is a maximal ideal of $R$, part 1 says that the $M_c$ are the simple $A$-modules, and part 2 lists the simple local ones. Over the complex numbers these two parts are a theorem of Kirillov and Ostrik \cite{kirillov-ostrik2002}.
