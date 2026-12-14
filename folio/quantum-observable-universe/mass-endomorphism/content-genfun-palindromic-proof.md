The whole argument rests on one symmetry of the index set. Transposing a Young
diagram, $(i,j) \mapsto (j,i)$, sends a partition $\lambda \vdash n$ to its conjugate
$\lambda' \vdash n$, and doing it twice gives back $\lambda$, so conjugation is a
bijection of the partitions of $n$ onto themselves. Two quantities behave simply under it.

*The content changes sign.* A cell $(i,j)$ of $\lambda$ contributes $j-i$; the same cell
seen in $\lambda'$ is $(j,i)$ and contributes $i-j$. Summing over the cells,
$\mathrm{content}(\lambda') = -\mathrm{content}(\lambda)$.

*The number of standard tableaux does not change.* A standard tableau of shape $\lambda$
is a bijective filling of the cells by $1,\dots,n$ that increases whenever one moves to a
cell that is weakly right and weakly below (equivalently, along each row and down each
column). Reflecting the filling in the diagonal gives a filling of $\lambda'$, and the
condition "weakly right and weakly below" is symmetric in the two coordinates, so the
reflected filling is again standard. Reflection is its own inverse, so it is a bijection
$\mathrm{SYT}(\lambda) \to \mathrm{SYT}(\lambda')$ and $f^{\lambda'} = f^\lambda$.

**Palindromy.** Re-index the sum defining $C_n(q^{-1})$ by conjugation. Because
conjugation is a bijection, the sum over $\lambda$ equals the sum over $\lambda'$:

$$
C_n(q^{-1}) = \sum_{\lambda} f^{\lambda}\, q^{-\mathrm{content}(\lambda)}
= \sum_{\lambda} f^{\lambda'}\, q^{-\mathrm{content}(\lambda')}
= \sum_{\lambda} f^{\lambda}\, q^{\,\mathrm{content}(\lambda)} = C_n(q),
$$

the third equality being the two facts above. Only the invertibility of $q$ is used, so the
identity holds with $q$ any unit of any commutative ring, in particular in
$\mathbb{Z}[q,q^{-1}]$.

**First moment.** The same re-indexing applied to $M = \sum_\lambda f^\lambda\,\mathrm{content}(\lambda)$
gives $M = \sum_\lambda f^{\lambda'}\,\mathrm{content}(\lambda') = -M$, so $2M = 0$ in
$\mathbb{Z}$ and $M = 0$. This is the derivative of $C_n$ at $q = 1$.

**Bar-even second order.** For a single exponent $e \in \mathbb{Z}$ the polynomial
$q^e - 1 - e(q-1)$ is the remainder of $q^e$ after its value and slope at $q=1$, and it is
divisible by $(q-1)^2$. For $e = m \geq 0$ this follows by induction from
$X_{m+1} = q\,X_m + m(q-1)^2$, where $X_m = q^m - 1 - m(q-1)$. For $e = -m$, multiplying by
the unit $q^m$ gives $q^m\big(q^{-m} - 1 + m(q-1)\big) = -X_m + m(q-1)(q^m - 1)$, and both
terms are divisible by $(q-1)^2$ since $q - 1 \mid q^m - 1$. Now write

$$
C_n(q) - C_n(1) = \sum_\lambda f^\lambda\Big(q^{\mathrm{content}(\lambda)} - 1
- \mathrm{content}(\lambda)(q-1)\Big) + (q-1)\,M .
$$

The last term is zero by the first-moment step and every summand is divisible by
$(q-1)^2$, so $(q-1)^2 \mid C_n(q) - C_n(1)$.

**The value at $q = 1$.** $C_n(1) = \sum_\lambda f^\lambda$ counts all standard tableaux
with $n$ cells. The Robinson–Schensted correspondence sends a permutation $w$ to a pair
$(P,Q)$ of standard tableaux of the same shape, and $w^{-1}$ to $(Q,P)$; so the
involutions are exactly the pairs with $P = Q$, one for each standard tableau. This is
Stanley's Corollary 7.13.9 \cite{stanley1999}, and gives $C_n(1) = I(n)$. $\blacksquare$

### Remarks (not part of the proof)

The two structural steps, re-indexing by a weight-preserving, exponent-negating
involution for palindromy and the vanishing first moment for bar-evenness, hold for any
finite index set carrying such an involution; partition conjugation is the instance used
here. For $n=4$ the five partitions carry $(f^\lambda, \mathrm{content}(\lambda))$ equal to
$(1,6), (3,2), (2,0), (3,-2), (1,-6)$, so $C_4(q) = q^6 + 3q^2 + 2 + 3q^{-2} + q^{-6}$
and $C_4(1) = 10 = I(4)$.
