*Let $R$ be a commutative ring, let $z, h \in R$, and write $\mathrm{tr}$ for the Markov trace
on the Hecke tower with parameter $z$ and $\sigma_i^2 = h\,\sigma_i + 1$. Then:*

1. *For every generator,*

$$
\mathrm{tr}(\sigma_i\sigma_i) - \mathrm{tr}(\sigma_i)^2 = 1 + hz - z^2 .
$$

2. *$z^2 = hz + 1$ if and only if $\mathrm{tr}(XY) = \mathrm{tr}(X)\,\mathrm{tr}(Y)$ for all $X, Y$
   in the tower.*

3. *Consequently, if $z^2 = hz + 1$, then for every element $Y$ and every list of insertions
   $g_1, \dots, g_k$ with $k \geq 1$,*

$$
\mathrm{tr}(Y g_1 \cdots g_k)\,\mathrm{tr}(Y)^{k-1} = \prod_{i=1}^{k} \mathrm{tr}(Y g_i) .
$$

4. *For all $z$ and $h$, the element $1 + hz - z^2$ divides $\mathrm{tr}(XY) - \mathrm{tr}(X)\,\mathrm{tr}(Y)$
   for all $X, Y$, and for every $Y$ and every list $g_1, \dots, g_k$ with $k \geq 1$ it divides the defect*

$$
\mathrm{tr}(Y g_1 \cdots g_k)\,\mathrm{tr}(Y)^{k-1} - \prod_{i=1}^{k} \mathrm{tr}(Y g_i) .
$$

5. *If $q$ and $q^2 + 1$ are units, $h = q - q^{-1}$ and $z = q^3/(q^2+1)$, then
   $1 + hz - z^2 = (q^4 + q^2 + 1)/(q^2+1)^2$.*

The quantity $V = 1 + hz - z^2$ is the variance of a single generator in the trace. Its two
roots, $z = q$ and $z = -q^{-1}$ with $h = q - q^{-1}$, are exactly the parameters at which the
Markov trace is a one-dimensional character, $\sigma_i \mapsto z$. Item 2 is this statement,
proved from the uniqueness of the Markov trace: the function $w \mapsto z^{|w|}$ satisfies the
Markov axioms precisely when $z^2 = hz + 1$.

**Application to the product rule for chain bonds**

In the $\gamma\gamma$ chain bond traces, $Y$ is the free atom word and each $g_i$ is a $\gamma\gamma$
bond. The product-rule defect

$$
X = \mathrm{atom}\cdot\mathrm{free}^{|S|-1} - \prod_{b \in S}\mathrm{single}_b
$$

is a polynomial in $h$ and $z$. By item 4, applied over $\mathbb{Z}[h, z]$, $V$ divides $X$.
This explains the coefficient $m(1 - z^2)$ of the first nonzero order $h^6$: $1 - z^2$ is $V$ at
$h = 0$. The leading term $m\,h^6\,\mathrm{free}(0)^{|S|}$ of $X/V$ was
checked exactly in $\mathbb{Q}[h, z]$ at $A = 3$ (all orders) and at $A = 4$ (orders
$ppnn$ and $pnpn$). Here $m$ is the number of pairs of bonds that share a receiving block.

At the two-row Markov parameter $z = q^3/(q^2+1)$, the variance of item 5 is

$$
V\bigl(q^3/(q^2+1)\bigr) = \frac{q^4 + q^2 + 1}{(q^2+1)^2} = \frac{[3]_q}{[2]_q^2},
$$

which is positive for every real $q$. So the defect is never killed by the trace itself. The
only states carried between blocks beyond the one-dimensional channel enter through this
factor.

What is not established: a bound on the quotient $X/V$ at all orders in $h$. The statement
above fixes a factor of the defect, not its size.
