*(a)* The number $2$ stands to the right of $1$ or below it, so $r + s = f$. For the second equation work over $\mathbb{Q}$ with the symmetric group $\mathfrak{S}_n$ and its Specht module $S^\lambda$ of dimension $f$. All transpositions are conjugate, so they have the same trace $t$ on $S^\lambda$. The sum of all $n(n-1)/2$ transpositions is the sum of the additive Jucys–Murphy elements, and it acts on $S^\lambda$ by the scalar $c(\lambda)$. So $\tfrac12n(n-1)\,t = c(\lambda)f$. The second Jucys–Murphy element is the single transposition $(1\,2)$, and in the basis of standard tableaux its eigenvalue is the content of the box of $2$, which is $1$ or $-1$. So $t = r - s$.

*(b)* In the seminormal basis $\sigma_1$ is diagonal, with entry $q$ on the $r$ tableaux with $2$ to the right of $1$ and $-q^{-1}$ on the $s$ others. So $\operatorname{tr}\sigma_1 = qr - q^{-1}s$, and every conjugate has the same trace. Now
$$
  2(qr - q^{-1}s) = (q - q^{-1})(r + s) + (q + q^{-1})(r - s) .
$$
Multiply by $n(n-1)$, insert (a), and sum over $B$.

*(c)* The first row has contents $0, \dots, a - 1$, the second $-1, \dots, b - 2$. So $2c(\lambda) = a(a-1) + b(b-3)$, and with $a = n/2 + T$, $b = n/2 - T$ this is $2T(T+1) + n(n-4)/2$. If $2$, $n(n-1)$ and $f$ are units, divide (b) by $2n(n-1)f$ and insert this value of $c(\lambda)$. $\square$
