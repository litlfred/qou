The recurrence of the Hecke coefficients is Pascal's rule in disguise, and this gives the coefficients. The curvature then follows by linearity, because $\iota_\xi d$ multiplies a form of weight $k$ by $k$.

*Coefficients.* The recurrence $a_{n+1} = s\,a_n + a_{n-1}$ with $a_0 = 0$, $a_1 = 1$ makes $a_{2m+1}$ a polynomial $E_m(u)$ and $a_{2m}$ a product $s\,O_m(u)$. Two steps of the recurrence read
$$
  O_{m+1} = E_m + O_m, \qquad E_{m+1} = u\,O_{m+1} + E_m, \qquad E_0 = 1,\ O_0 = 0 .
$$
We show by induction on $m$ that the coefficients of $u^k$ in $E_m$ and in $O_m$ are $\binom{m+k}{2k}$ and $\binom{m+k}{2k+1}$. This is clear for $m = 0$. The first equation then asks for
$$
  \binom{m+1+k}{2k+1} = \binom{m+k}{2k} + \binom{m+k}{2k+1},
$$
and the second, at $u^{k+1}$, for
$$
  \binom{m+k+2}{2k+2} = \binom{m+1+k}{2k+1} + \binom{m+1+k}{2k+2} .
$$
Both are Pascal's rule. At $u^0$ both sides of the second equation are $1$.

*When a coefficient is $1$.* For $k = m$ the coefficient is $\binom{2m}{2m} = 1$. For $1 \le k < m$ we have $0 < 2k < m + k$. Pascal's rule writes such a binomial coefficient as a sum of two positive ones, so it is at least $2$.

*Curvature.* By [the components of $d_q^2$](#meqou-foundations:prop:categorical-dq-squared-curvature) the horizontal component of $d_q^2\alpha$ is $q^{-1}(1 - q^{-1})\,\omega_V \wedge \iota_\xi d\alpha$. This expression is linear in $\alpha$, and $\iota_\xi d\beta_k = k\,\beta_k$. So the term $c_k\beta_k$ of $\alpha_p$ contributes $q^{-1}(1 - q^{-1})\,k\,c_k\,\omega_V \wedge \beta_k$. The Lean theorem is about the Fibonacci polynomials, which satisfy the recurrence of the $a_n$. It starts from this expression, with $\omega_V \wedge (-)$ and $\iota_\xi d$ replaced by arbitrary linear maps; that the expression is the horizontal component is the cited proposition.

*Non-vanishing.* Since $q$ is a unit, $-q^2 \cdot q^{-1}(1 - q^{-1}) = 1 - q$. So if $\kappa_k(T_{2,p}) = 0$, then $(1 - q)\,k\,c_k\,\omega_V \wedge \beta_k = 0$. As $1 - q$ and $k\,c_k$ act injectively, $\omega_V \wedge \beta_k = 0$. This contradicts the hypothesis.

*Level $5$.* If $m \le 4$, then $m + 5 < 10$ and $\binom{m+5}{10} = 0$. For $m \ge 5$ the first part applies with $k = 5$: the coefficient is $1$ exactly for $m = 5$, that is, for $p = 11$. For $p = 13$ it is $\binom{11}{10} = 11$. $\square$

*Historical note.* Pascal's triangle is much older than Pascal. It was known in India \cite{edwards1987-pascal}, to al-Karaji about the year 1000 \cite{mactutor-al-karaji}, and in China to Jia Xian in the eleventh century \cite{mactutor-jia-xian}.
