The idea is to factor the traces. There are few of them, and apart from $q^2+1$ and $q^4+1$ their factors never vanish at a root of unity. So at a cyclotomic place a trace can only be large or small through those two factors.

*The traces.* On three strands every positive word is a combination of $1, T_1, T_2, T_1T_2, T_2T_1, T_1T_2T_1$. Put $h = q - q^{-1}$. Since $T_i^2 = hT_i + 1$, the coefficients are polynomials in $h$ with natural coefficients, found letter by letter. The Markov trace takes the values $1, z, z, z^2, z^2, hz^2+z$ on the six elements, so
$$
  \mathrm{tr}_M(T_w) = A(h) + B(h)\,z + C(h)\,z^2 .
$$
Counting over the $84$ stabiliser words gives only eleven different triples $(A, B, C)$. Every bond word uses $\sigma_5$ and at most one neighbour, so it is a word on three strands as well, and its trace is one of the eleven.

*The factors.* Put $z = q^3/(q^2+1)$. Each of the eleven traces is a power of $q$, divided by $q^2+1$ or its square, times a product of $q^4+1$ and the polynomials
$$
\begin{aligned}
G_1 &= q^6+q^2-1, & G_2 &= q^8+q^4-q^2+1,\\
G_3 &= q^8+q^4+2, & G_4 &= q^{10}+q^6-q^4+q^2-1 .
\end{aligned}
$$
For example $\sigma_0$ has trace $q^3/(q^2+1)$, the square $\sigma_0^2$ has $(q^4+1)/(q^2+1)$, the cube $\sigma_0^3$ has $q^{-1}G_1/(q^2+1)$, and $\sigma_0^2\sigma_1$ has $q^3(q^4+1)/(q^2+1)^2$.

*No root of unity is a zero of $G_i$.* Suppose $\Phi_n$ divides $G_i$, and let $\zeta$ be a primitive $n$-th root of unity. Its inverse is also one, so $G_i(\zeta) = G_i(\zeta^{-1}) = 0$. Then $\zeta$ is a common zero of $G_i$ and of the reversed polynomial $q^{\deg G_i}G_i(q^{-1})$. But for each $i$ a combination of these two polynomials, with integer polynomials as coefficients, is a non-zero integer: $3, 8, 8, 5$ for $i = 1, 2, 3, 4$. This is impossible in characteristic zero.

*Places.* The argument uses only two facts about a place at $\Phi_n$: an integer polynomial in $q$ has valuation at least $0$, and it has valuation $0$ exactly when $\Phi_n$ does not divide it. Gauss's lemma gives both for the $\Phi_n$-adic valuation of $\mathbb{Q}(q)$. At $\infty$ the valuation of a polynomial is minus its degree.

*Item 1.* At $\infty$ the valuation is minus the degree. Reading the degrees off the factorisation gives the number of crossings for each word, and the least number is attained exactly by the selected words.

*Item 2.* The polynomial $q$ is a unit at every $\Phi_n$. The polynomial $q^2+1$ is $\Phi_4$ and $q^4+1$ is $\Phi_8$, so for $n \ne 4, 8$ both are units at $\Phi_n$. Every factor of every trace is then a unit, and the action is $0$.

*Item 3.* For $n \ne 4, 8$ all bonds tie by the same argument. At $\Phi_4$ only the power of $q^2+1$ in the denominator counts. It is one for $\sigma_5^2$ and $\sigma_5^3$ and two for the four words with a neighbour, so $\sigma_5^2$ has action $1$ and no word has less. At $\Phi_8$ only the factor $q^4+1$ counts. It occurs once in the trace of $\sigma_5^2$ and at most once in the others, so $\sigma_5^2$ has action $-1$ and no word has less. $\square$
