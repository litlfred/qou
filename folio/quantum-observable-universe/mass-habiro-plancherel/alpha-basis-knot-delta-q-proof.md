The proof has two parts. First, for a two-strand torus knot the writhe equals the number of crossings $k$, so the top-channel decoration is $q^k - q^{-k}$. Second, $q^k - q^{-k}$ factors through $h = q - q^{-1}$ by the telescoping identity behind the quantum integer. The quotient is a symmetric Laurent polynomial, so no division and no approximation is involved.

**Step 1: the writhe of $T_{2,k}$.** By the [definition of the top-channel decoration](#def:torus-knot-top-channel-decoration), $T_{m,p}$ is the closure of $(\sigma_1 \cdots \sigma_{m-1})^p \in B_m$, which has writhe $w = (m-1)p$, and $\delta^{\mathrm{top}}_q(T_{m,p}) = q^w - q^{-w}$. For $m = 2$, $p = k$ the braid is $\sigma_1^k \in B_2$, made of $k$ positive crossings, so $w = k$. In the trivial representation $\sigma_1$ acts by $q$, so $\sigma_1^k$ acts by $q^k$. The bar involution sends this to $q^{-k}$, and the bar-odd part is the difference
$$
\delta^{\mathrm{top}}_q(T_{2,k}) = q^{k} - q^{-k}.
$$

**Step 2: factoring out $h$.** Let $[k]_q = q^{k-1} + q^{k-3} + \dots + q^{-(k-1)} = \sum_{j=0}^{k-1} q^{k-1-2j}$, the $k$ powers of $q$ from $q^{k-1}$ down to $q^{1-k}$ in steps of two. Multiply by $h = q - q^{-1}$:
$$
h\,[k]_q = \sum_{j=0}^{k-1} q^{k-2j} \;-\; \sum_{j=0}^{k-1} q^{k-2-2j}.
$$
The second sum is the first sum shifted by one index, $j \mapsto j+1$. Every term except the first term of the first sum, $q^k$, and the last term of the second sum, $q^{-k}$, cancels. Hence $h\,[k]_q = q^k - q^{-k}$, which is the claim. Equivalently, $[k]_q = (q^k - q^{-k})/(q - q^{-1})$, the usual quotient form of the quantum integer. The telescoping shows that the quotient is exact: $q^k - q^{-k}$ is divisible by $h$ in $\mathbb{Z}[q^{\pm 1}]$.

**Where the identity lives.** The computation uses only the ring operations of $\mathbb{Z}[q^{\pm 1}]$. So it holds in that ring, and therefore in the larger ring $\mathbb{Z}[q^{\pm 1/2}, h^{-1}]$ named in the statement, and in any commutative ring where $q$ is a unit. If $h$ is also a unit there, the quotient form of $[k]_q$ is defined and agrees with the sum, because both are the unique solution $x$ of $h\,x = q^k - q^{-k}$. No real number, limit or truncation enters. Parity plays no role in the algebra: the identity holds for every $k \ge 1$. The restriction to odd $k$ only makes the closure of $\sigma_1^k$ a knot rather than a two-component link. ∎
