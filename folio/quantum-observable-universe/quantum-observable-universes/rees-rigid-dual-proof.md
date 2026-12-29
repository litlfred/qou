The Rees algebra is a family of algebras over the line with coordinate $t$: its fibre at every unit is $A$, and its fibre at $0$ is $\mathrm{gr}\,A$. It is finitely generated and projective over $R[t]$, so its dual restricts to the dual of every fibre. This is the content of items 1 and 2. Items 3 and 4 change the base ring from $R[t]$ to $R$. The line has dimension one over $R$, and this accounts for the shift by one.

**Item 1.** *Splitting the filtration.* The union of the $F_n$ is $A$ and $A$ is finitely generated, so $F_N = A$ for some $N$. The quotient $F_{n+1}/F_n$ is projective, so there is a linear retraction of $F_{n+1}$ onto $F_n$. Composing these from $N$ downwards, one gets linear maps $e_n \colon A \to A$ with image in $F_n$, equal to the identity on $F_n$, and with $e_n = 1$ for $n \ge N$. The $F_n$ are projective by induction on $n$, hence so is $A$. Let $q_0 = e_0$ and $q_i = e_i - e_{i-1}$. Then $\sum_{i \le N} q_i = 1$, the image of $q_i$ is in $F_i$, and $q_i$ is zero on $F_n$ for $n < i$.

*The Rees algebra is projective.* Let $a_1, \dots, a_k \in A$ and $a^1, \dots, a^k \in A^*$ satisfy $a = \sum_j a^j(a)\,a_j$ for all $a$. For $0 \le i \le N$ and $1 \le j \le k$, put
$$
E_{ij} = e_i(a_j)\,t^i \in \tilde A, \qquad E^{ij}\Bigl(\sum_n x_n t^n\Bigr) = \sum_{n \ge i} a^j(q_i(x_n))\,t^{n-i} \in R[t].
$$
The map $E^{ij}$ is linear over $R[t]$, because the terms with $n < i$ that it leaves out are zero. For $x = \sum x_n t^n$ in $\tilde A$ the coefficient of $t^n$ in $\sum_{i,j} E^{ij}(x)\,E_{ij}$ is $\sum_i e_i(q_i(x_n)) = \sum_i q_i(x_n) = x_n$. So $x = \sum_{i,j} E^{ij}(x)\,E_{ij}$, and $\tilde A$ is a direct summand of a finitely generated free $R[t]$-module.

*The fibres.* Let $u$ be a unit. If $a \in F_n$, then $u^{-n} a\,t^n$ is an element of $\tilde A$ with value $a$ at $u$. Let $x = \sum x_n t^n$ have value $0$ at $u$, and let $s_n = \sum_{k \le n} u^k x_k$. This is an element of $F_n$, and it is zero for large $n$. Then $y = -\sum_n u^{-n-1} s_n\,t^n$ is in $\tilde A$ and $x = (t - u)\,y$. The projection $\tilde A \to \mathrm{gr}\,A$ sends $\sum x_n t^n$ to the sum of the classes of the $x_n$. Its kernel consists of the $x$ with $x_n \in F_{n-1}$ for all $n$, and these are the multiples of $t$. Since $\tilde A$ is finitely generated and projective over $R[t]$, the fibre $\mathrm{gr}\,A$ is finitely generated and projective over $R$.

**Item 2.** Let $S \to S/c$ be the quotient of a commutative ring by one element, $L$ an $S$-algebra that is finitely generated and projective, and $\pi \colon L \to L/cL$ the projection. A form $f \in \mathrm{Hom}_S(L, S)$ gives a form $\bar f$ on $L/cL$ over $S/c$ with $\bar f(\pi(a)) = \overline{f(a)}$. The map $f \mapsto \bar f$ respects the two actions.

Let $e_1, \dots, e_n \in L$ and $e^1, \dots, e^n$ be a finite dual basis of $L$ over $S$. A form $h$ on $L/cL$ is $\sum_i h(\pi(e_i))\,\overline{e^i}$, so $f \mapsto \bar f$ is onto. If $\bar f = 0$, then $f(e_i) = c\,r_i$ for some $r_i \in S$, and $f = \sum_i f(e_i)\,e^i = c \sum_i r_i e^i$. So the kernel is $c\,\mathrm{Hom}_S(L, S)$.

For the rigidifying isomorphisms, recall that $\rho_0(f)$ is the bilinear form $(a, b) \mapsto f(ab)$. Its reduction is $(\pi(a), \pi(b)) \mapsto \bar f(\pi(a)\pi(b))$, which is $\rho_0(\bar f)$. Item 2 is the case $S = R[t]$, $L = \tilde A$, with $c = t - u$ and $c = t$.

**Item 3.** Let $P = R[t]$ and $Q = P \otimes_R P$, and let $\delta = t \otimes 1 - 1 \otimes t \in Q$. Then $Q$ is a polynomial ring in two variables, $\delta$ is not a zero divisor, and $Q/\delta = P$ by multiplication.

*The dual over $Q$.* The algebra $E = \tilde A^e$ is an algebra over $Q$. It is finitely generated and projective: if $e_i, e^i$ is a dual basis of $\tilde A$ over $P$, then $e_i \otimes e_j$ and $e^i \otimes e^j$ form one of $E$ over $Q$. The same dual bases show that $f \otimes g \mapsto (a \otimes b \mapsto f(a) \otimes g(b))$ is an isomorphism
$$
\tilde\omega \otimes_R \tilde\omega \;\cong\; \mathrm{Hom}_Q(E, Q) =: \Omega
$$
of left $E$-modules for the outer action. The inner action of $x$ from the left and $y$ from the right becomes right multiplication by $y \otimes x$ on $\Omega$.

*Ext over $E$.* By item 1 of [the theorem on the dual](#thm:dual-rigid-bimodule), for the $Q$-algebra $E$, homomorphisms from an $E$-module $M$ to $\Omega$ are the $Q$-linear forms $M \to Q$, and $\mathrm{Ext}^i_E(M, \Omega) = 0$ for $i > 0$ if $M$ is projective over $Q$. The $E$-module $\tilde A$ is not projective over $Q$, because $\delta$ acts on it as zero. It is projective over $P = Q/\delta$. Let $0 \to K \to G \to \tilde A \to 0$ be exact with $G$ a free $E$-module, and write $\pi$ for the map $G \to \tilde A$.

A form $\tilde A \to Q$ takes values killed by $\delta$, so it is zero, and there are no homomorphisms $\tilde A \to \Omega$. Since $\tilde A$ is a direct summand of a free module over $Q/\delta$, it has projective dimension at most one over $Q$. So $K$ is projective over $Q$, and $\mathrm{Ext}^{i+1}_E(\tilde A, \Omega) \cong \mathrm{Ext}^i_E(K, \Omega) = 0$ for $i \ge 1$.

The group $\mathrm{Ext}^1_E(\tilde A, \Omega)$ is the group of forms $h \colon K \to Q$ modulo those that extend to $G$. One compares it with the forms $f \colon \tilde A \to P$. Given $f$, lift $f \circ \pi$ to a form $g \colon G \to Q$. On $K$ the values of $g$ are multiples of $\delta$, so $g = \delta h$ on $K$ for one form $h$. One sends $f$ to the class of $h$.

- *Well defined and additive.* Another lift of $f \circ \pi$ differs from $g$ by $\delta g'$ with $g' \colon G \to Q$, and $h$ changes by the restriction of $g'$. The construction is additive in $f$.
- *Injective.* If $h$ is the restriction of a form $h'$ on $G$, then $g - \delta h'$ vanishes on $K$. For $y \in G$ one has $\delta y \in K$, so $\delta\,(g - \delta h')(y) = 0$ and $g(y) = \delta h'(y)$. Hence $f \circ \pi = 0$ and $f = 0$.
- *Surjective.* Given $h$, let $g(y) = h(\delta y)$. On $K$ this is $\delta h$, so $g$ modulo $\delta$ factors through $\tilde A$ and gives $f$.

A $Q$-linear map $\tilde A \to P$ is the same as a $P$-linear one, so $\mathrm{Ext}^1_E(\tilde A, \Omega) \cong \tilde\omega$. Let $c = y \otimes x \in E$. If $g$ and $h$ belong to $f$, then $g(c\,\cdot)$ and $h(c\,\cdot)$ belong to $f(c\,\cdot)$. Here $f(c\,\cdot)$ is $m \mapsto f(y\,m\,x)$, which is $x \cdot f \cdot y$, and $h \mapsto h(c\,\cdot)$ is right multiplication by $c$ on $\Omega$, which is the inner action. So the isomorphism is one of bimodules.

*Ext over $\tilde A$.* Let $M$ be a left $\tilde A$-module that is projective over $R$. The sequence of $P$-modules
$$
0 \to P \otimes_R M \xrightarrow{\;t \otimes 1 - 1 \otimes t\;} P \otimes_R M \to M \to 0
$$
is exact; the divided difference $t^n \otimes m \mapsto \sum_{i<n} t^i \otimes t^{n-1-i} m$ splits it over $R$. So $M$ has projective dimension at most one over $P$. If $0 \to K \to G \to M \to 0$ is exact with $G$ a free $\tilde A$-module, then $K$ is projective over $P$, and $\mathrm{Ext}^{i+1}_{\tilde A}(M, \tilde\omega) \cong \mathrm{Ext}^i_{\tilde A}(K, \tilde\omega) = 0$ for $i \ge 1$, by the theorem on the dual over $P$.

**Item 4.** *Finite injective dimension.* One shows that $\tilde\omega$ has finite injective dimension over $\tilde A$ if and only if it does over $R$. The way from $\tilde A$ to $R$ holds for every module, because $\tilde A$ is projective over $R[t]$, hence over $R$: for an $R$-module $M$ and $i > 0$ the group $\mathrm{Ext}^i_{\tilde A}(\tilde A \otimes_R M, \tilde\omega)$ is zero exactly when $\mathrm{Ext}^i_R(M, \tilde\omega)$ is, by step 1 of the proof of [the theorem on two rigid dualizing complexes](#thm:rigid-dualizing-examples).

For the way back one goes from $R$ to $P$ and from $P$ to $\tilde A$. Let $\mathrm{Ext}^i_R(M, \tilde\omega) = 0$ for all $M$ and all $i > n$. By the same step 1 for the algebra $P$ over $R$, $\mathrm{Ext}^i_P(P \otimes_R M, \tilde\omega) = 0$ for $i > n$. The short exact sequence in the proof of item 3 exists for every $P$-module $M$, and it gives $\mathrm{Ext}^i_P(M, \tilde\omega) = 0$ for $i > n + 1$. So $\tilde\omega$ has finite injective dimension over $P$. It is the dual of the algebra $\tilde A$, which is finitely generated and projective over $P$, so by step 5 of the same proof, with $P$ in place of $R$, it has finite injective dimension over $\tilde A$.

The opposite algebra satisfies the same hypotheses, and its dual is the same module with the sides exchanged. So the statement holds for the right module $\tilde\omega$ too. If $R$ has finite global dimension, then every $R$-module has finite injective dimension.

*Rigidity.* The module $\tilde\omega$ is projective over $R$, so $\tilde\omega[1] \otimes_R \tilde\omega[1]$ is also the derived tensor product. The group in degree $i$ of $R\mathrm{Hom}_{\tilde A^e}(\tilde A, \tilde\omega[1] \otimes_R \tilde\omega[1])$ is $\mathrm{Ext}^{i+2}_{\tilde A^e}(\tilde A, \tilde\omega \otimes_R \tilde\omega)$. By item 3 it is $\tilde\omega$ for $i = -1$ and zero otherwise, so the complex is $\tilde\omega[1]$. This holds for every $R$.

*Dualizing property.* The bimodule $\tilde\omega$ is projective over $R[t]$, so by item 1 of the theorem on the dual over $R[t]$ it is balanced and $\mathrm{Ext}^i_{\tilde A}(\tilde\omega, \tilde\omega) = 0$ for $i > 0$. The opposite algebra gives the same on the other side. So rigidity and the dualizing property hold for every $R$, and $\tilde\omega[1]$ is a rigid dualizing complex exactly when its injective dimension is finite.

*The fibres.* Let $\tilde\omega$ have finite injective dimension over $R$. Let $s$ be a unit of $R$ or $s = 0$, and let $B$ be the fibre at $s$, that is $A$ or $\mathrm{gr}\,A$. By item 2 the sequence of $R$-modules
$$
0 \to \tilde\omega \xrightarrow{\;t - s\;} \tilde\omega \to B^* \to 0
$$
is exact; the first map is injective because the values of forms are polynomials and $t - s$ is monic. Two of the three modules have finite injective dimension over $R$, so $B^*$ has too. By item 2 of the theorem on two rigid dualizing complexes, $B^*$ in degree $0$ is a rigid dualizing complex for $B$. $\square$
