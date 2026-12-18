*Item 1.* Since $2$ is prime, $\gcd(2, n)$ takes only the values $1$ (when $n = 2g + 1$ is odd) and $2$ (when $n$ is even). For odd $n = 2g + 1$, integer division gives $g_{\mathrm{Seifert}}(T(2, 2g + 1)) = g$, so the inequality $1 \le g \le 4$ holds if and only if $g \in \{1, 2, 3, 4\}$, selecting $n = 2g + 1 \in \{3, 5, 7, 9\}$ over all $n \in \mathbb{N}$.

*Item 2.* Two-step induction on $n$ with base cases $V_0(q + q^{-1}) = 2 = q^0 + q^0$ and $V_1(q + q^{-1}) = q + q^{-1}$ gives $(q + q^{-1})(q^{n+1} + q^{-(n+1)}) - (q^n + q^{-n}) = q^{n+2} + q^{-(n+2)}$ using $q\,q^{-1} = 1$, and shows that the leading term of $V_n(X)$ for $n \ge 1$ is $1\cdot X^n$ over nontrivial $R$. Next, strong induction on $m + n$ for $n \le m$ establishes $V_m V_n = V_{m+n} + V_{m-n}$ in $R[X]$: the base cases $n = 0$ ($2V_m = V_m + V_m$) and $n = 1$ ($X V_m = V_{m+1} + V_{m-1}$ for $m \ge 1$) hold by definition, and for $2 \le n \le m$,

$$
  V_m V_n \;=\; V_m(X V_{n-1} - V_{n-2})
  \;=\; X(V_{m+n-1} + V_{m-n+1}) - (V_{m+n-2} + V_{m-n+2})
  \;=\; V_{m+n} + V_{m-n}.
$$

Fixing $b \in \mathbb{N}$, induction on $a$ then gives $V_0(V_b) = 2 = V_0$, $V_1(V_b) = V_b$, and

$$
  V_{a+2}(V_b) \;=\; V_b\cdot V_{a+1}(V_b) - V_a(V_b)
  \;=\; V_b\cdot V_{(a+1)b} - V_{ab}
  \;=\; \bigl(V_{(a+2)b} + V_{ab}\bigr) - V_{ab}
  \;=\; V_{(a+2)b}.
$$

*Item 3.* Whenever $P, Q \in R[X]$ have non-zero-divisor leading coefficients (in particular whenever $P, Q$ are monic over nontrivial $R$, or arbitrary non-zero polynomials over an integral domain $R$), $\deg(P \circ Q) = (\deg P)(\deg Q)$. Because $\deg V_n = n$ for $n \ge 1$, any equality $V_n = P \circ Q$ with $\deg P \ge 2$ and $\deg Q \ge 2$ forces $n = (\deg P)(\deg Q)$ to be composite; hence no prime $n \in \{3, 5, 7\}$ admits a monic (or domain) polynomial decomposition, and $n \ge 2$ satisfies $V_n = V_a \circ V_b$ ($a, b \ge 2$) if and only if $n = ab$ is composite. Direct polynomial expansion of $(X^3 - 3X)^3 - 3(X^3 - 3X)$ yields $V_9(X)$, partitioning $\{3, 5, 7, 9\}$ into $\{3, 5, 7\}$ and $\{9\}$.

*Item 4.* Telescoping $(X + 1)\sum_{k=0}^{2g}(-1)^k X^k$ cancels interior pairs to leave $X^{2g+1} + 1$, and substituting $X = -q^2$ gives $(-1)^k(-q^2)^k = q^{2k}$. Multiplying $(X^2 - X + 1)(X^6 - X^3 + 1)$ expands to $\sum_{k=0}^{8}(-1)^k X^k = \widetilde{\Delta}_{T(2, 9)}(X)$. Finally, for prime $p \in \{3, 5, 7\}$, $(-(1 + U) + 1)\,\widetilde{\Delta}_{T(2, p)}(-(1 + U)) = -(1 + U)^p + 1 = -\sum_{j=1}^{p}\binom{p}{j}U^j$ in $\mathbb{Z}[U]$; dividing by $-U$ gives $U^{p-1} + \sum_{j=0}^{p-2}\binom{p}{j+1}U^j$, which is monic with every lower coefficient divisible by $p$ and constant term $p$ not divisible by $p^2$.
