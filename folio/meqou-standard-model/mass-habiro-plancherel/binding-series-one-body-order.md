*Let $K$ be an integral domain and let $q \in K$ be non-zero and not a root of unity. Let $M$ be an endomorphism of a finitely generated $K$-module $V$, $v_0 \in V$, $\varphi$ a linear functional and $m \in K$. Let $(B_n)_{n \ge 0}$ be a sequence in $K$ such that*

1. *$B_n = m\,\varphi(M^n v_0)$ for all large $n$, and*
2. *the generating series $G(x) = \sum_n B_n x^n$ satisfies $G(qx) = R(x)\,G(x)$ for some polynomial $R \in K[x]$.*

*Then at most one of the terms $B_n$ is non-zero.*

The first condition says that the terms are the periods of an operator of finite rank. The second is a $q$-difference equation of finite depth. Each condition alone allows many series: the first allows every sequence with a constant-coefficient recurrence, and the second allows for example $B_n = 1/((1-q)(1-q^2)\cdots(1-q^n))$ with $R = 1 - x$ over the fraction field of $K$. Together they leave only $G = 0$ and $G = c\,x^k$ with $c \neq 0$ and $R = q^k$.
