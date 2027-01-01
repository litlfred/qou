The idea is that every element of the formula is a polynomial in the commuting Jucys–Murphy elements, and these act diagonally on the seminormal basis. A polynomial in them is therefore determined by the function it induces on standard tableaux, and each of the four cross-checks becomes a statement about that function.

*The projectors.* Fix the Hoefsmit seminormal basis $\{v_S\}$ of each irreducible $V_\mu$, $\mu \vdash n$. On this basis the Jucys–Murphy elements act diagonally by $J_k v_S = q^{2 c_S(k)} v_S$. For a standard tableau $T$ put

$$
  \pi_T \;=\; \prod_{k=1}^{n} \prod_{\substack{|d| \le n-1 \\ d \ne c_T(k)}} \frac{J_k - q^{2d}}{q^{2c_T(k)} - q^{2d}} .
$$

The denominators are non-zero because $q$ is not a root of unity. On $v_S$ the $k$-th factor acts by the scalar $\prod_{d} (q^{2c_S(k)} - q^{2d})/(q^{2c_T(k)} - q^{2d})$. If $c_S(k) \ne c_T(k)$, the index $d = c_S(k)$ occurs in the product and the scalar is $0$; if $c_S(k) = c_T(k)$, every quotient is $1$. So $\pi_T v_S = v_S$ when $S$ and $T$ have the same content vector and $\pi_T v_S = 0$ otherwise.

*The content vector determines the tableau.* Reading $1, 2, \dots, n$ in order, the box holding $k$ is an addable box of the shape filled so far, and a shape has at most one addable box on each diagonal $j - i = d$. So the contents $c_T(1), \dots, c_T(n)$ fix the boxes one at a time, and $S = T$ is the only tableau with the content vector of $T$. Hence $\pi_T$ acts as the diagonal matrix unit $E_{TT}$ in the block of the shape of $T$ and as $0$ in every other block.

*Cross-checks 1 and 2, and centrality.* At generic $q$ the seminormal representations give an algebra isomorphism $H_n(q) \cong \prod_\mu M_{f^\mu}(K)$. Under it $e_\lambda = \sum_{T \in \mathrm{SYT}(\lambda)} \pi_T$ goes to $\sum_T E_{TT} = 1_\lambda$, the identity of the $\lambda$-block. The identities $1_\lambda 1_\mu = \delta_{\lambda\mu} 1_\lambda$ and $\sum_\lambda 1_\lambda = 1$ hold in the product of matrix algebras, and $1_\lambda$ is central there, so they hold for $e_\lambda$ in $H_n(q)$. Since the centre of a product of matrix algebras is spanned by the block identities, the $e_\lambda$ are exactly the central primitive idempotents.

*Cross-check 3 (bar-invariance).* Let $\varphi$ be a bar map, semilinear over $\tau$ with $\tau(q) = q^{-1}$. It is a ring map with $\sigma_i \mapsto \sigma_i^{-1}$, so it fixes $J_1 = 1$, and if it sends $J_k$ to $J_k^{-1}$ then it sends $J_{k+1} = \sigma_k J_k \sigma_k$ to $\sigma_k^{-1} J_k^{-1} \sigma_k^{-1} = J_{k+1}^{-1}$; by induction it sends every $J_k$ to $J_k^{-1}$. It applies $\tau$ to the scalar coefficients, so each $q^{2d}$ becomes $q^{-2d}$. Hence it sends $\pi_T$ to

$$
  \varphi(\pi_T) \;=\; \prod_{k} \prod_{d \ne c_T(k)} \frac{J_k^{-1} - q^{-2d}}{q^{-2c_T(k)} - q^{-2d}} .
$$

On $v_S$, $J_k^{-1}$ acts by $q^{-2c_S(k)}$, and the same argument as above, with every exponent negated, shows that $\varphi(\pi_T)$ is $1$ on $v_T$ and $0$ on every other $v_S$. (The negated denominators $q^{-2c} - q^{-2d}$ are nonzero for the same reason as before, since $q$ is not a root of unity.) Two elements with the same action in every block are equal, so $\varphi(\pi_T) = \pi_T$, and summing over $T$ gives $\varphi(e_\lambda) = e_\lambda$. This argument is for any bar map; that there are some is shown next.

*Bar maps exist.* Let $\tau$ be a ring endomorphism of $K$ with $\tau(q) = q^{-1}$. Look for a ring map that is $\tau$ on scalars and sends $\sigma_i$ to $\sigma_i^{-1}$. It exists if the elements $\sigma_i^{-1}$ satisfy the relations of $H_n(q)$ after $\tau$ is applied to the coefficients. The braid and commutation relations hold for the inverses, as one sees by inverting both sides. Multiplying $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ by $\sigma_i^{-2}$ gives $(\sigma_i^{-1})^2 = (q^{-1} - q)\,\sigma_i^{-1} + 1$, which is the quadratic relation with $q$ and $q^{-1}$ exchanged. If $\tau$ is an involution, the square of the map is $K$-linear and fixes the generators, because $\sigma_i^{-1} = \sigma_i - (q - q^{-1})$ goes to $\sigma_i^{-1} + (q - q^{-1}) = \sigma_i$. So it is the identity. For $K = k(q)$ the exchange of $q$ and $q^{-1}$ is an automorphism of $k[q, q^{-1}]$ and extends to fractions. A product of generators goes to the product of their inverses in the same order, and this is the inverse of the product in the reversed order. For a reduced word of $w$ this says $T_w \mapsto T_{w^{-1}}^{-1}$.

*The algebras at $q$ and at $q^{-1}$.* The same computation shows that the elements $\sigma_i^{-1}$ of $H_n(q^{-1})$ satisfy the relations of $H_n(q)$, now without changing the scalars. This gives the $K$-linear map, and the map in the other direction is its inverse. It sends $J_k$ to $J_k^{-1}$, and the scalar $q^{2d}$ is the scalar $(q^{-1})^{-2d}$. So $\pi_T$ goes to the same product in $J_k^{-1}$ as in cross-check 3, now for the parameter $q^{-1}$, and that product is the element $\pi_T$ of $H_n(q^{-1})$. Both cases are one statement, for a semilinear map from the parameter $q$ to a parameter $q'$ with $\tau(q) = q'^{-1}$.

*Cross-check 4 (conjugate pairing).* The sign twist $\#$ is $K$-linear with $\sigma_i \mapsto -\sigma_i^{-1}$. It is an algebra automorphism: $-\sigma_i^{-1}$ satisfies the braid relations, and multiplying $\sigma_i^2 = h\sigma_i + 1$ by $\sigma_i^{-2}$ gives $(-\sigma_i^{-1})^2 = h(-\sigma_i^{-1}) + 1$. The two signs cancel in $J_{k+1} = \sigma_k J_k \sigma_k$, so again $\#(J_k) = J_k^{-1}$, but now $q$ is fixed:

$$
  \#(\pi_T) \;=\; \prod_{k} \prod_{d \ne c_T(k)} \frac{J_k^{-1} - q^{2d}}{q^{2c_T(k)} - q^{2d}} .
$$

On $v_S$ this is non-zero only if $q^{-2c_S(k)} = q^{2c_T(k)}$ for every $k$, that is $c_S = -c_T$, and then it equals $1$. The transpose $T'$ of $T$ is standard and has the negated contents, so $\#(\pi_T) = \pi_{T'}$. Transposition is a bijection $\mathrm{SYT}(\lambda) \to \mathrm{SYT}(\lambda')$, hence $\#(e_\lambda) = e_{\lambda'}$, and $\#$ fixes $e_\lambda$ exactly when $\lambda = \lambda'$.

Cross-checks 3 and 4 differ only in whether $q$ is inverted along with $J_k$. Inverting both returns the same eigenvalue pattern, so a bar map fixes each block; inverting $J_k$ alone negates the contents, so the sign twist transposes the shape. $\square$
