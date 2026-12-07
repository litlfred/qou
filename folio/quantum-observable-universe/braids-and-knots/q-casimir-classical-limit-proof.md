For an integer $n \ge 1$ and real $q > 0$ with $q \neq 1$, the geometric sum gives

$$
[n]_q = \frac{q^{n} - q^{-n}}{q - q^{-1}} = q^{n-1} + q^{n-3} + \cdots + q^{-(n-1)},
$$

a sum of $n$ terms. Also $[0]_q = 0$ and $[-n]_q = -[n]_q$. So for every $n \in \mathbb{Z}$, $[n]_q$ agrees, on the punctured neighbourhood $q \neq 1$, with a Laurent polynomial in $q$. That Laurent polynomial is continuous at $q = 1$, with value $n$: each of the $|n|$ terms is $1$ there, with the sign of $n$. Hence $\lim_{q \to 1} [n]_q = n$. The limit of a product is the product of the limits, so $\lim_{q \to 1} [j]_q [j+1]_q = j(j+1)$ for every $j \in \mathbb{Z}$. $\square$
