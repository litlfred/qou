**Proposition (computer-assisted).** *Let $S(n) = \sum_{\lambda \vdash n}\dim_q(\lambda)$ with
balanced quantum integers, and $D(n) = S(n) - S(n-1) - [n-1]_q\,S(n-2)$. For $2 \le n \le 9$,
$D(n)$ is of the form $c\,q^j\prod_i\Phi_{k_i}(q)$ with $c \in \mathbb Z$ if and only if $n \le 5$.*

The same dichotomy for every $n \ge 10$ is [the cyclotomic boundary conjecture](#conj:cyclotomic-boundary-at-keystone).

*Proof.* Over a field with $q \neq 0$ and non-vanishing hook denominators, the hook-length formula
gives, for each $2 \le n \le 9$, an explicit integer polynomial $P_n$ with $P_n(0) \neq 0$ and
$q^{m_n} D(n) = P_n(q)$. In particular $D(2) = D(3) = 0$, and the factorisations
$D(4) = q^{-2}\Phi_1^2\Phi_3$ and $D(5) = 2q^{-4}\Phi_1^2\Phi_2^2\Phi_3\Phi_6$ are explicit.

For $6 \le n \le 9$ the factorisation is refuted by an order witness. Suppose
$P = c\,X^j\prod_i \Phi_{k_i}$, and let $p$ be a prime and $a$ an integer with $p \mid P(a)$,
$p \nmid a$, and $p \nmid P(b)$ for some integer $b$. Then $\Phi_{k}(a) \equiv 0 \pmod p$ for some
$k = k_i$, so $a^k \equiv 1$ and the multiplicative order $m$ of $a$ modulo $p$ divides $k$;
hence $\varphi(m) \le \varphi(k) = \deg \Phi_k \le \deg P$. A witness $(p, a, m, b)$ with
$\varphi(m) > \deg P_n$ therefore excludes every factorisation, and such a witness is exhibited
and checked by exact integer arithmetic for each $n = 6, 7, 8, 9$. $\square$
