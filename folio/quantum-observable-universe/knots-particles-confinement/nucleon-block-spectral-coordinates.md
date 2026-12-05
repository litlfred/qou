*Let $R$ be a commutative ring and $q \in R^\times$. Let $x = x_1 \otimes \cdots \otimes x_A$ be a nucleus element of the Hecke algebra on $3A$ strands, with $x_a$ an element of the Hecke algebra $H_3$ of the $a$-th nucleon's three strands. On a two-row Specht module $S^\lambda$ of spin $j = (\lambda_1 - \lambda_2)/2$, each nucleon acts through one of two types: the one-dimensional type $p_3$, where $x_a$ acts by a scalar $u_a$, and the two-dimensional type $p_{21}$, where $x_a$ acts by a $2 \times 2$ matrix $B_a$. The third type of $H_3$ never occurs, because a two-row diagram has no column of length three. Write $M(j, r)$ for the number of ways to couple $r$ spins $\tfrac12$ and $A - r$ spins $\tfrac32$ to total spin $j$. The* :defterm[nucleon spectral coordinates]{#nucleon-spectral-coordinate} *of $x$ are the pairs $(c_a, d_a) = (\operatorname{tr} B_a, \det B_a)$ together with the scalars $u_a$. Then:*

1. *For every $2 \times 2$ matrix $B$ over $R$ and every $k \ge 0$, $\operatorname{tr}(B^k) = P_k(\operatorname{tr} B, \det B)$, where $P_0 = 2$, $P_1 = c$ and $P_{k+2} = c\,P_{k+1} - d\,P_k$.*
2. *If $x_a$ is a braid word of length $\ell_a$ and writhe $w_a$, then $u_a = q^{w_a}$ and $d_a = (-1)^{\ell_a}$.*
3. *The trace of $x^k$ on $S^\lambda$ is*

$$
  \operatorname{tr}_\lambda(x^k) \;=\; \sum_{S \subseteq \{1, \dots, A\}} M\bigl(j, |S|\bigr) \prod_{a \in S} P_k(c_a, d_a) \prod_{a \notin S} u_a^{\,k},
$$

*so it depends on the nucleon blocks only through their spectral coordinates.*

4. *This trace does not change when the nucleons are relabelled.*
5. *For each $k$, the traces $T_\lambda = \operatorname{tr}_\lambda(x^k)$ satisfy the linear relations*

$$
  \sum_{\lambda} T_\lambda \, \chi_{j(\lambda)}^{(i)}(0) \;=\; 0, \qquad 0 \le i < A, \quad i \equiv A \pmod 2,
$$

*where $\chi_j$ is the SU(2) character of spin $j$ written as a polynomial in $\chi_{1/2}$ and $\chi^{(i)}$ is its $i$-th derivative. Evaluating at $\chi_{1/2} = 0$ means evaluating at the element of order four in SU(2). There are $\lfloor A/2 \rfloor$ such relations. For $A = 2$ the relation is $-T_{(6)} + T_{(5,1)} - T_{(4,2)} + T_{(3,3)} = 0$.*
