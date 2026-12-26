Let $A$ be a commutative ring and let $q \in A$ be such that $1 - q^{2k}$ is a unit of $A$ for every integer $k \ge 1$. Examples are $R[\![q]\!]$ for any commutative ring $R$, and any field in which $q$ is not a root of unity. Write $(q^2;q^2)_n = (1-q^2)(1-q^4)\cdots(1-q^{2n})$, and for $f \in A[\![x]\!]$ and $c \in A$ write $f(cx)$ for the series whose coefficient of $x^n$ is $c^n$ times that of $f$. Put
$$
  \Psi_q(x) = \sum_{n \ge 0} \frac{(-q)^n}{(q^2;q^2)_n}\, x^n, \qquad
  \Psi_q^{\ast}(x) = \sum_{n \ge 0} \frac{q^{n^2}}{(q^2;q^2)_n}\, x^n \qquad \text{in } A[\![x]\!].
$$

1. *(Difference equation.)* $\Psi_q(q^2x) = (1+qx)\,\Psi_q(x)$. A series $f \in A[\![x]\!]$ satisfies $f(q^2x) = (1+qx)\,f(x)$ if and only if $f = f(0)\,\Psi_q$. More generally, if each $1-q^{2k}$ is only assumed to be a non-zero-divisor, two solutions of this equation with the same constant term are equal.
2. *(Inverse.)* $\Psi_q(x)\,\Psi_q^{\ast}(x) = 1$.
3. *(Product.)* For every $N \ge 0$, with $P_N(x) = \prod_{a=1}^{N} (1 + q^{2a-1}x)$,
$$
  P_N(x)\,\Psi_q(x) = \Psi_q(q^{2N}x), \qquad P_N(x) - \Psi_q^{\ast}(x) \in q^{2N} A[\![x]\!].
$$
In $A = R[\![q]\!]$ this says that the coefficient of $q^m x^n$ in $P_N$ equals the coefficient of $q^m x^n$ in $\Psi_q^{\ast}$ whenever $m < 2N$, so that $\Psi_q(x)^{-1} = \prod_{a \ge 1}(1+q^{2a-1}x)$ as a $q$-adically convergent product.
4. *(Inversion of $q$.)* If $q$ is a unit, then $\Psi_{q^{-1}}(x) = \Psi_q^{\ast}(x) = \Psi_q(x)^{-1}$, and for every $n$
$$
  \prod_{k=1}^{n} \bigl(q^k - q^{-k}\bigr) \cdot \frac{(-q)^n}{(q^2;q^2)_n} = q^{-n(n-1)/2}.
$$
5. *(Logarithmic derivative.)* With $\Psi_q'$ the formal derivative in $x$,
$$
  x\,\Psi_q'(x) = \Psi_q(x)\, L_q(x), \qquad L_q(x) = \sum_{n \ge 1} \frac{(-q)^n}{1 - q^{2n}}\, x^n .
$$
If moreover $A$ has no additive torsion ($m a = 0$ with $m \ge 1$ forces $a = 0$), then $\Psi_q$ is the only $f \in A[\![x]\!]$ with $f(0) = 1$ and $x f'(x) = f(x)\, L_q(x)$.

Everything is an identity of formal power series; no limit or topology on $A$ is used, and the only divisions are by the units $1 - q^{2k}$. Fock and Goncharov \cite{fock-goncharov2009} and Goncharov and Kenyon \cite{goncharov-kenyon2013} study the series $\prod_{a \ge 1}(1+q^{2a-1}x)^{-1}$. This $\Psi_q$ is not the $q$-exponential $\exp_q$ of Definition \ref{def:q-exponential}. In $R[\![q]\!]$, parts 1 and 3 say that this product and the difference equation determine the same series $\Psi_q$, and part 4 gives the inversion formula $\Psi_{q^{-1}} = \Psi_q^{-1}$. As an immediate consequence of the displayed identity in part 4, when $q$ is a unit (so that each $q^k-q^{-k} = -q^{-k}(1-q^{2k})$ is a unit) the coefficient of $x^n$ in $\Psi_q$ is $q^{-n(n-1)/2} / \prod_{k=1}^{n}(q^k - q^{-k})$.
