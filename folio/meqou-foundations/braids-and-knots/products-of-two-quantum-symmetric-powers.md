Over a field of characteristic $0$ the product of two symmetric powers of a vector space splits into irreducible parts. There is one part for each number $i$ of factors of the first power that are antisymmetrised with factors of the second. This is a case of the Pieri rule. The same holds for the quantum group of $\mathfrak{gl}_N$, and the highest weight vectors have a simple formula. Here we give the splitting over a commutative ring. We only need that the quantum integers are units and that the diagonal operators separate the weights.

*The operators.* Let $R$ be a commutative ring, $q \in R^\times$ and $N \ge 2$. Let $[m] = q^{m-1} + q^{m-3} + \dots + q^{1-m}$, $[m]! = [1] \cdots [m]$, and let $\binom{i}{a}_{\!q}$ be the quotient of $[i]!$ by $[a]!\,[i - a]!$. For $a \in \mathbb{N}^N$ write $x^a$ for the monomial $x_1^{a_1} \cdots x_N^{a_N}$, and $|a| = \sum_l a_l$. Let $S^{\mu}$ be the free $R$-module with the basis $x^a$, $|a| = \mu$. On $S^{\mu_1} \otimes S^{\mu_2}$ define for $1 \le p < N$
$$
\begin{aligned}
  E_p\,(x^a \otimes x^b) &= q^{\,b_p - b_{p+1}}\,[a_{p+1}]\; x^{a + \epsilon_p - \epsilon_{p+1}} \otimes x^b + [b_{p+1}]\; x^a \otimes x^{b + \epsilon_p - \epsilon_{p+1}} , \\
  F_p\,(x^a \otimes x^b) &= [a_p]\; x^{a - \epsilon_p + \epsilon_{p+1}} \otimes x^b + q^{\,a_{p+1} - a_p}\,[b_p]\; x^a \otimes x^{b - \epsilon_p + \epsilon_{p+1}} ,
\end{aligned}
$$
where $\epsilon_l$ are the unit vectors, and for $1 \le l \le N$ let $K_l\,(x^a \otimes x^b) = q^{\,a_l + b_l}\,x^a \otimes x^b$. The $E_p$, $F_p$ and $K_l$ give the action of the quantum group of $\mathfrak{gl}_N$ on the product, by its coproduct. The *weight* of $x^a \otimes x^b$ is $a + b$.

Let $\chi : \mathbb{N} \to R$ be a function, and let $D_l$ multiply $x^a \otimes x^b$ by $\chi(a_l + b_l)$. We assume:

- all $[m]$ with $m \ge 1$ are units;
- $\chi(s) - \chi(t)$ is a unit for all $s \ne t$.

There are two main cases. For $\chi(m) = q^m$ we have $D_l = K_l$, and both conditions hold if all $q^m - 1$, $m \ge 1$, are units. For $\chi(m) = m$ the $D_l$ are the diagonal matrices of $\mathfrak{gl}_N$, and both conditions hold in $k[[\hbar]]$ with $q = e^\hbar$, for a $\mathbb{Q}$-algebra $k$. The second case is also possible for $q = 1$, if $R$ is a $\mathbb{Q}$-algebra.

Let $A$ be the algebra that all $E_p$, $F_p$, $K_l^{\pm 1}$ and $D_l$ generate. For $0 \le i \le \min(\mu_1, \mu_2)$ let
$$
  v_i = \sum_{a=0}^{i} (-1)^a\, \binom{i}{a}_{\!q}\; q^{\,a (\mu_2 - a + 1)}\; x_1^{\mu_1 - i + a}\,x_2^{\,i - a} \otimes x_1^{\mu_2 - a}\,x_2^{\,a} .
$$

1. *The vector $v_i$ has the weight $(\mu_1 + \mu_2 - i,\, i,\, 0, \dots, 0)$, and $E_p\,v_i = 0$ for all $p$.*
2. *The product is the direct sum of the submodules that these vectors generate:*
$$
  S^{\mu_1} \otimes S^{\mu_2} = \bigoplus_{i=0}^{\min(\mu_1, \mu_2)} A\,v_i .
$$
3. *For every maximal ideal $I$ of $R$ the module $A\,v_i / I A\,v_i$ is simple.*

So if $R$ is a field, this is the decomposition into simple modules. For $N = 2$ it is the Clebsch–Gordan rule: $S^{\mu_1} \otimes S^{\mu_2}$ has one part of each of the ranks $\mu_1 + \mu_2 - 2i + 1$.

*The condition on the quantum integers is needed.* Let $N = 2$, $\mu_1 = \mu_2 = 1$ and $q^2 = -1$, so that $[2] = 0$. Then $v_0 = x_1 \otimes x_1$ and $F_1 v_0 = x_2 \otimes x_1 + q^{-1}\,x_1 \otimes x_2$. As $q^{-1} = -q$, this is $v_1 = x_2 \otimes x_1 - q\,x_1 \otimes x_2$. So $v_1 \in A\,v_0$, and the sum is not direct.

**Earlier work.** Over a field in which $q$ is not a root of unity this decomposition is standard. Over $\mathbb{C}[[\hbar]]$ the splitting and the vectors $v_i$ are Lemma 6.1 of Toledano Laredo \cite{toledano-laredo2000}. He deduces the splitting from the classical Pieri rule, because a representation over $\mathbb{C}[[\hbar]]$ is determined by its value at $\hbar = 0$. The proof here does not use the classical case. It works with a bilinear form.
