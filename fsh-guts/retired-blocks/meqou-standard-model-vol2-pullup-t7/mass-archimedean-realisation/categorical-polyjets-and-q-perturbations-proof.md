**Scope.** Every part is proved here. In part 3 the transcendence of $\mathcal{J}_\nu$ is proved under the hypothesis that $J_\nu^{\mathrm{S}}$ is transcendental, which is how the statement phrases it. The order of the two operators in a morphism of part 1 matters: with the Euler polynomial applied before decimation, $g = \Delta_N(P(\vartheta_X)f)$, a composite would need $Q(\theta/N)$, which is not a polynomial over $R$ in general, so the statement fixes the order decimate-then-differentiate.

The three parts rest on three simple mechanisms. Part 1 uses the fact that decimation and the Euler derivation commute up to a factor $N$, and that each $\mathrm{Li}_w$ is an eigenvector of $\Delta_2$, with a different eigenvalue for each weight. Part 2 uses denominators: a prime $p$ divides the denominator of the $p$-th coefficient of each listed series, and no fixed bound $C M^n$ can absorb infinitely many primes. Transcendence comes from differentiating a minimal algebraic relation. Part 3 uses the fact that setting $\varepsilon = 0$ is a ring homomorphism, so a relation for $F(\varepsilon, X)$ gives a relation for $F(0, X)$. The $\varepsilon$-coefficients are finite expansions of $(1+\varepsilon)^j$.

**Part 1: the Frobenius–Euler category**

Write $f = \sum a_n X^n$. Then $[X^n]\Delta_N(\vartheta_X f) = Nn\,a_{Nn}$ and $[X^n]\vartheta_X(\Delta_N f) = n\,a_{Nn}$, which gives $\Delta_N\vartheta_X = N\vartheta_X\Delta_N$. By induction on the degree of $P$, $\Delta_N P(\vartheta_X) = P(N\vartheta_X)\Delta_N$. Also $[X^n]\Delta_M\Delta_N f = a_{MNn}$, so $\Delta_M\Delta_N = \Delta_{MN}$.

Now take $g = P(\vartheta_X)\Delta_N f$ and $h = Q(\vartheta_X)\Delta_M g$. Moving $\Delta_M$ past $P(\vartheta_X)$ gives
$$
h = Q(\vartheta_X)\,P(M\vartheta_X)\,\Delta_M\Delta_N f = \bigl(Q(\theta)P(M\theta)\bigr)(\vartheta_X)\,\Delta_{MN}f,
$$
so the composite is $(MN,\, Q(\theta)P(M\theta))$. The identity is $(1, 1)$. For associativity, both bracketings of three morphisms $(N,P)$, $(M,Q)$, $(K,S)$ give $(KMN,\, S(\theta)\,Q(K\theta)\,P(KM\theta))$. So $R[[X]]$ with these morphisms is a category.

Over $\mathbb{Q}$, take $N = 2$. The weight-$w$ polylogarithm $\mathrm{Li}_w = \sum_{n\ge1} X^n/n^w$ satisfies $[X^n]\Delta_2\mathrm{Li}_w = (2n)^{-w} = 2^{-w}\,n^{-w}$, so $\Delta_2\mathrm{Li}_w = 2^{-w}\mathrm{Li}_w$, and iterating $r$ times gives $2^{-rw}$. The eigenvalues $2^{-w}$ are pairwise distinct, and each $\mathrm{Li}_w$ is nonzero because its coefficient of $X$ is $1$. Eigenvectors of one linear map with distinct eigenvalues are linearly independent. Concretely, if $\sum_{w\in S} c_w\mathrm{Li}_w = 0$, applying $\Delta_2 - 2^{-w_0}$ removes the $w_0$ term and multiplies every other $c_w$ by $2^{-w} - 2^{-w_0} \ne 0$. Induction on $|S|$ then makes every $c_w$ vanish. Finally $\arctan X$ has only odd powers, so $[X^n]\Delta_2\arctan X = [X^{2n}]\arctan X = 0$.

**Part 2: Eisenstein obstruction, transcendence and remainder transfer**

*Eisenstein series.* The series $(1-X)^{-1}$ and $B(X)$ have integer coefficients, so $C = M = 1$ works. For the relation $(1-4X)B^2 = 1$, the ratio $\binom{2n+2}{n+1}/\binom{2n}{n} = 2(2n+1)/(n+1)$ gives $(1-4X)B' = 2B$. Then $H = (1-4X)B^2$ has $H' = -4B^2 + 2(1-4X)BB' = 0$, so $H$ is constant, equal to $H(0) = 1$.

*Non-Eisenstein series.* Suppose $C M^n a_n \in \mathbb{Z}$ for all $n$. Choose a prime $p > \max(C, M, 3)$, which is possible because there are infinitely many primes. For each listed series, $a_p = \pm 1/D$ with $p \mid D$. Here $D$ is $p!$ for $\exp$, $p$ for $-\ln(1-X)$, $p$ for $\arctan$ (since $p$ is odd), $p^w$ for $\mathrm{Li}_w$ with $w \ge 1$, and $p!\,(\nu+p)!$ for $J_\nu^{\mathrm{S}}$. Then $CM^p = \pm mD$ for some integer $m$, so $p \mid CM^p$, so $p$ divides $C$ or $M$. This contradicts $p > C, M$. One choice of $p$ handles every series at once, which is why the obstruction is simultaneous.

*$-\ln(1-X)$ is transcendental.* Let $L = -\ln(1-X)$, so that $L' = 1/(1-X)$. Suppose $L$ is algebraic over $\mathbb{Q}(X)$, with monic minimal polynomial $Y^m + a_{m-1}Y^{m-1} + \cdots + a_0$. Differentiating the relation and using $(L^i)' = iL^{i-1}/(1-X)$ gives a relation of degree less than $m$. By minimality all its coefficients vanish. The coefficient of $Y^{m-1}$ is $m/(1-X) + a_{m-1}'$, so $1/(1-X) = (-a_{m-1}/m)'$ is the derivative of a rational function. That is impossible. If a rational function has a pole of order $k \ge 1$ at $X = 1$, its derivative has a pole of order $k+1 \ge 2$ there. If it has no pole at $X = 1$, neither does its derivative. Either way the derivative cannot have a simple pole at $X = 1$.

*$\exp X$ is transcendental.* Let $E = \exp X$, so that $E' = E$ and $(E^i)' = iE^i$. Take a monic minimal relation $\sum_{i \le m} a_i E^i = 0$. Differentiating and subtracting $m$ times the relation gives $\sum_{i<m}(a_i' + (i-m)a_i)E^i = 0$, which has degree less than $m$. So $a_i' = (m-i)a_i$ for every $i < m$. Some $a_i$ with $i < m$ is nonzero, because $E^m \ne 0$. For that $i$, write $a_i = P/Q$ with polynomials $P, Q \ne 0$. Then $QP' - Q'P = (m-i)QP$. The left side has degree at most $\deg P + \deg Q - 1$, and the right side has degree exactly $\deg P + \deg Q$. This is a contradiction.

*Remainder transfer.* Let $L_{\mathrm{approx}}$ be the integer polynomial evaluated on the stage-$M$ truncations, $L_{\mathrm{exact}}$ the same polynomial evaluated on the exact values, and $S = D_M^d q^{dM}$. By hypothesis $S L_{\mathrm{approx}}$ is a nonzero integer, so $S|L_{\mathrm{approx}}| \ge 1$. By the triangle inequality $|L_{\mathrm{approx}}| \le |L_{\mathrm{exact}}| + \varepsilon_{\mathrm{tot}}$, so
$$
S\,|L_{\mathrm{exact}}| \;\ge\; 1 - S\,\varepsilon_{\mathrm{tot}} \;>\; 0.
$$
Hence $L_{\mathrm{exact}} \neq 0$. The clearing hypothesis holds whenever $D_M$ clears the first $M$ coefficients and $x = p/q$: $D_M q^M$ times a truncation is an integer, and a degree-$d$ integer polynomial in it is cleared by $D_M^d q^{dM}$.

**Part 3: the lift to $q = 1 + \varepsilon$**

*Transcendence lifts.* The ring $\mathbb{Q}[[\varepsilon]][[X]]$ is an integral domain. Suppose $\sum_j A_j(\varepsilon, X)F^j = 0$ with $A_j \in \mathbb{Q}[\varepsilon, X]$ not all zero. Let $\varepsilon^r$ be the largest power of $\varepsilon$ dividing every $A_j$. Cancelling $\varepsilon^r$ leaves a relation $\sum_j\widetilde A_j F^j = 0$ in which some $\widetilde A_{j_0}(0, X)$ is nonzero. The specialisation $\mathrm{ev}_{\varepsilon=0}$ is a ring homomorphism that sends $A(\varepsilon, X)$ to $A(0, X)$. Applying it gives a nonzero relation $\sum_j \widetilde A_j(0,X)F(0,X)^j = 0$ over $\mathbb{Q}[X]$. So if $F(0, X)$ is transcendental, $F$ is too. This applies to $\exp_{1+\varepsilon}$ by the result above, and to $\mathcal{J}_\nu$ whenever $J_\nu^{\mathrm{S}}$ is transcendental.

*The $q$-factorial.* Direct expansion gives $(1+\varepsilon)^j - 1 = \varepsilon[j]_{1+\varepsilon}$ with $[j]_{1+\varepsilon} = \sum_{m<j}(1+\varepsilon)^m$. Since $(q;q)_k = \prod_{j=1}^k(1-q^j) = (-1)^k\prod_{j=1}^k(q^j - 1)$, this gives $(q;q)_k = (-1)^k\varepsilon^k\prod_{j\le k}[j]_{1+\varepsilon}$. Expanding, $[j]_{1+\varepsilon} = \sum_{m<j}(1 + m\varepsilon + \cdots) = j\bigl(1 + \tfrac{j-1}{2}\varepsilon + O(\varepsilon^2)\bigr)$. Multiplying over $j \le k$ adds the linear terms, and $\sum_{j\le k}(j-1)/2 = k(k-1)/4$, so $[k]!_{1+\varepsilon} = k!\bigl(1 + \tfrac{k(k-1)}{4}\varepsilon + O(\varepsilon^2)\bigr)$.

*The $q$-Bessel jet.* The rescaled jet is $\mathcal{J}_\nu = \sum_k (-1)^k X^k/([k]!_{1+\varepsilon}[\nu+k]!_{1+\varepsilon})$. Each $q$-factorial has constant term $k!$ or $(\nu+k)!$, so it is a unit in $\mathbb{Q}[[\varepsilon]]$, and at $\varepsilon = 0$ the series is $J_\nu^{\mathrm{S}}$. Using $(1 + a\varepsilon)^{-1} = 1 - a\varepsilon + O(\varepsilon^2)$, the $\varepsilon^1$ coefficient of $X^k$ is $-(-1)^k/(k!(\nu+k)!)$ times $\tfrac{k(k-1)}{4} + \tfrac{(\nu+k)(\nu+k-1)}{4}$, which is the stated mode.

*The little $q$-Jacobi eigenvalue.* For $p = (1+\varepsilon)^{\pm2}$, to second order $p^j = 1 \pm 2j\varepsilon + j(2j\mp1)\varepsilon^2$. Summing over $j < m$:
$$
[m]_{(1+\varepsilon)^{2}} = m + m(m-1)\varepsilon + \tfrac{m(m-1)(4m-5)}{6}\varepsilon^2,\qquad
[m]_{(1+\varepsilon)^{-2}} = m - m(m-1)\varepsilon + \tfrac{m(m-1)(4m+1)}{6}\varepsilon^2,
$$
up to $O(\varepsilon^3)$. Multiply $[n]_{(1+\varepsilon)^{-2}}$ by $[n+1]_{(1+\varepsilon)^{2}}$. The constant term is $n(n+1)$. The linear term is $n\cdot n(n+1) - n(n-1)(n+1) = n(n+1)$: the linear terms of the two brackets have opposite signs, because one uses $q^{-2}$ and the other $q^{2}$, and they cancel down to $n(n+1)$. The quadratic term is
$$
\tfrac{n(n+1)}{6}\bigl[n(4n-1) + (n-1)(4n+1) - 6n(n-1)\bigr] = \tfrac{n(n+1)(2n^2+2n-1)}{6}.
$$
The closed form gives the same coefficients. Since $q\sum_{j<m}q^{2j} = q^m[m]_q$ in balanced $q$-integers, and the same with $q$ and $q^{-1}$ exchanged, $\lambda_n = (q^{1-n}[n]_q)(q^{n}[n+1]_q) = q\,[n]_q[n+1]_q$; the product $[n]_q[n+1]_q$ is even in $\log q$ and so contributes no linear term, and the linear shift is that of the factor $q = 1 + \varepsilon$.

These are the stated coefficients, and they can be checked directly at $n = 1$: there $\lambda_1 = [2]_{(1+\varepsilon)^2} = 1 + (1+\varepsilon)^2 = 2 + 2\varepsilon + \varepsilon^2$, which matches $2 + 2\varepsilon + \tfrac{2\cdot 3}{6}\varepsilon^2$. ∎
