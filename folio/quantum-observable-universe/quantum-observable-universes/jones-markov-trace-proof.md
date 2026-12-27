The proof has two halves that meet in the middle. Uniqueness is formal: the Markov property lets one compute the trace on $H_{n+1}$ from its values on $H_n$. Existence is concrete: the trace is built as a weighted trace on the tensor power $V^{\otimes n}$ of the two-dimensional representation, and the weight $z$ comes out of one partial-trace computation. Uniqueness then pays a second time. Any other formula with the same three properties must give the same trace, so a weighted sum of irreducible characters can be compared with it, and the weights can be read off. A weight is a Schur polynomial in two letters, so it is zero as soon as the diagram has three rows. That single fact explains the vanishing blocks, the radical, the Temperley–Lieb quotient and the Catalan dimension.

*Uniqueness.* Inside $H_{n+1}$ one has $H_{n+1} = H_n + H_n \sigma_n H_n$ \cite{jones1987}: a reduced word in $S_{n+1}$ can be written with at most one letter $\sigma_n$. A functional with properties 1–3 is therefore fixed on $H_{n+1}$ by its values on $H_n$, since $\mathrm{tr}_M(a \sigma_n b) = \mathrm{tr}_M(b a \sigma_n) = z\, \mathrm{tr}_M(b a)$. By induction from $\mathrm{tr}_M(1) = 1$ on $H_1 = R$, there is at most one such functional.

*Existence.* Existence for every $n$ is [the ring-level Markov trace](#thm:markov-trace-ring-level). The trace is built as follows. Let $V$ be free over $R$ on two colours, and let $K$ multiply the first basis vector by $q$ and the second by $q^{-1}$. Let $\rho_n(\sigma_i) = \check R_{i,i+1}$ be the braiding of the [R-matrix](#prop:r-matrix-braiding-structure) on $V^{\otimes n}$: on two factors it is multiplication by $q$ on a pair of equal colours, and on a pair of different colours it is a $2 \times 2$ block with off-diagonal entries $1$ and diagonal entries $0$ on (first, second) and $q - q^{-1}$ on (second, first). Then

$$
\tau_n(x) = \frac{\mathrm{Tr}_{V^{\otimes n}}\bigl(K^{\otimes n} \rho_n(x)\bigr)}{[2]_q^{\,n}} .
$$

The operator $K^{\otimes n}$ commutes with $\rho_n(H_n)$, because $\check R$ preserves the number of strands of each colour. So $\tau_n$ is a trace, and $\tau_n(1) = \mathrm{Tr}(K)^n/[2]_q^n = 1$. The partial trace of $(1 \otimes K)\,\check R$ over the second factor of $V \otimes V$ is the scalar $q^2$: it is $q \cdot q$ on the first colour, and $q^{-1} \cdot q + q(q - q^{-1})$ on the second. This gives $\tau_{n+1}(x \sigma_n) = \frac{q^2}{[2]_q}\, \tau_n(x) = z\, \tau_n(x)$. By uniqueness, $\tau_n = \mathrm{tr}_M$.

*The loop value.* From $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ one gets $e_i^2 = q^2 + 1 - [2]_q \sigma_i = [2]_q (q - \sigma_i) = [2]_q e_i$, using $q^2 + 1 = q[2]_q$. Also $\mathrm{tr}_M(e_i) = q - z = q/(q^2+1) = 1/[2]_q$.

*The weights.* First let $R$ be a field and $q$ not a root of unity. Then $H_n(R, q) \cong \prod_{\lambda \vdash n} \mathrm{End}(S_\lambda)$, and $S_\lambda$ has the [seminormal basis](#prop:hoefsmit-seminormal-form) of standard tableaux of shape $\lambda$. Let $\chi_\lambda$ be its character, and put

$$
y_\lambda = \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,n}}, \qquad \tau'_n(x) = \sum_{\lambda \vdash n} y_\lambda\, \chi_\lambda(x),
$$

where $s_\lambda(q, q^{-1})$ sums the products of the letters over the semistandard fillings of $\lambda$ with the two letters $q, q^{-1}$. A column of length three has no strictly increasing filling with two letters, so $y_\lambda = 0$ when $\ell(\lambda) \ge 3$. When $\ell(\lambda) \le 2$ the columns of length two are forced, each contributing $q \cdot q^{-1} = 1$, and the free part of the first row gives

$$
y_\lambda = \frac{[\lambda_1 - \lambda_2 + 1]_q}{[2]_q^{\,n}} .
$$

The $\tau'_n$ have the three properties. They are traces because characters are. For the other two, restrict from $H_{n+1}$ to $H_n$: a tableau with $n+1$ cells is a tableau with $n$ cells and one added cell. Compatibility with $H_n \subset H_{n+1}$, and with it the normalisation, says that the weights of the diagrams obtained from $\lambda$ by adding a cell sum to $y_\lambda$. With $d = \lambda_1 - \lambda_2$ this is $[d+2]_q + [d]_q = [2]_q [d+1]_q$, the third row contributing $0$. For the Markov property only the diagonal entries of $\sigma_n$ in the seminormal basis matter, because its other entries move the cell containing $n+1$ and the elements of $H_n$ do not. A diagonal entry is $q^{\delta}/[\delta]_q$, with $\delta$ the content of the cell of $n+1$ minus that of the cell of $n$. If $n$ sits at the end of row 1, then $d \ge 1$, and the cell of $n+1$ is at $\delta = 1$ in row 1 or at $\delta = -d$ in row 2. The entry is $q$ or $-q^{-d}/[d]_q$, and

$$
q\,[d+2]_q - \frac{q^{-d}}{[d]_q}\,[d]_q = q\,[d+2]_q - q^{-d} = q^2\, [d+1]_q ,
$$

which is $\tau'_{n+1}(x\sigma_n) = z\,\tau'_n(x)$ once divided by $[2]_q^{\,n+1}$. If $n$ sits at the end of row 2, the two values are $\delta = d + 2$ and $\delta = 1$, and the identity is

$$
\frac{q^{d+2}}{[d+2]_q}\,[d+2]_q + q\,[d]_q = q^{d+2} + q\,[d]_q = q^2\,[d+1]_q .
$$

If $\lambda$ has a third row, every weight involved is $0$. By uniqueness $\tau'_n = \mathrm{tr}_M$, so $\mathrm{tr}_M$ is $y_\lambda \chi_\lambda$ on the block of $S_\lambda$.

Now let $R$ be any commutative ring in which $q$, $[2]_q$ and $s_2, \dots, s_n$ are units. The seminormal basis can be scaled so that the operators involve only divisions by $[\delta]_q$ with $1 \leq |\delta| \leq n - 1$, so that they are defined over $R$. Scaling does not change the characters: a trace function on the algebra is determined by its values on the projections to the basis vectors, and these are polynomials in the elements $\tilde L_1 = 0$, $\tilde L_{k+1} = \sigma_k + \sigma_k \tilde L_k \sigma_k$, which act by the same scalars in every scaling. The operators split $H_n(R, q)$, by [the splitting for invertible quantum integers](#prop:hecke-separable-quantum-integers), and they are compatible with ring maps. The formula to prove is

$$
  [2]_q^{\,n}\, \mathrm{tr}_M(x) \;=\; \sum_{\lambda \vdash n} s_\lambda(q, q^{-1})\, \chi_\lambda(x),
  \qquad x \in H_n(R, q),
$$

and both sides are linear in $x$ and compatible with ring maps as well. Let $U$ be the ring $\mathbb{Z}[t, t^{-1}]$ with $[2]_t$ and the sums $1 + t^2 + \cdots + t^{2(k-1)}$, $2 \leq k \leq n$, inverted. Over the field of fractions of $U$ the formula has just been proved, so it holds over $U$. The map $t \mapsto q$ takes $U$ to $R$ and the standard basis of the Hecke algebra over $U$ to the standard basis over $R$. So the formula holds over $R$.

The numerator $[\lambda_1 - \lambda_2 + 1]_q$ of a two-row weight is $s_k$ times a power of $q$, with $k = \lambda_1 - \lambda_2 + 1 \leq n + 1$, and $k = n + 1$ only for $\lambda = (n)$. So for $\lambda \neq (n)$ the weight is a unit, and for $\lambda = (n)$ it is a unit, or not a zero divisor, exactly when $s_{n+1}$ is.

Over a field with $q$ not a root of unity, the two formulas for the trace are two sides of [quantum Schur–Weyl duality](#prop:quantum-schur-weyl-duality) \cite{jimbo1986}: $V^{\otimes n} \cong \bigoplus_{\ell(\lambda) \le 2} L_\lambda \otimes S_\lambda$, with $L_\lambda$ the simple $\mathcal{U}_q$-module of dimension $\lambda_1 - \lambda_2 + 1$, and $\mathrm{Tr}_{L_\lambda}(K) = [\lambda_1 - \lambda_2 + 1]_q$. The proof does not need the duality.

*The radical, when $s_2, \dots, s_n$ are units.* On a block $\mathrm{End}_R(S_\lambda)$ the trace form $(a, b) \mapsto \mathrm{tr}_M(ab)$ is $y_\lambda$ times the matrix trace form, which reads off every matrix entry. If $s_{n+1}$ is not a zero divisor, then $y_\lambda$ is $0$ for $\ell(\lambda) \geq 3$ and not a zero divisor for $\ell(\lambda) \leq 2$. So the radical is exactly the sum of the blocks with $\ell(\lambda) \ge 3$: an element lies in it if and only if it acts as zero on every $S_\lambda$ with at most two rows.

*The Temperley–Lieb quotient.* The map $\Phi \colon H_n(R, q) \to \mathrm{TL}_n(q)$, $\sigma_i \mapsto q - e_i$, is an algebra map: $q - e_i$ satisfies the quadratic relation because $e_i^2 = [2]_q e_i$, and the braid relation for the $q - e_i$ reduces to $e_i e_{i+1} e_i - e_i = e_{i+1} e_i e_{i+1} - e_{i+1}$, where both sides are $0$. It is surjective, because $e_i = \Phi(q - \sigma_i)$.

The operator $q - \check R$ on $V \otimes V$ is $0$ on a pair of equal colours and is a block of rank one, trace $[2]_q$ and determinant $0$, on a pair of different colours. So on $V^{\otimes n}$ the operators $q - \check R_{i,i+1}$ have square $[2]_q$ times themselves, and a direct computation on $V^{\otimes 3}$ gives the relation $e_i e_{i \pm 1} e_i = e_i$ for them. Hence $\rho_n$ factors through $\Phi$. As $\tau_n$ is computed from $\rho_n$, the kernel of $\Phi$ lies in the radical, over every $R$.

*The rank of $\mathrm{TL}_n(q)$.* The module $\mathrm{TL}_n(q)$ is spanned by at most $C_n$ elements, the Jones normal forms. To see this, take a word in the $e_i$ that is as short as possible among the words equal to it up to a power of $[2]_q$, and let $e_m$ be its letter with the largest index.

- *The letter $e_m$ occurs once.* Suppose that $x$ stands between two neighbouring letters $e_m$. By induction on the index, $e_{m-1}$ occurs at most once in $x$. If it does not occur, then $e_m x e_m = [2]_q\, x e_m$. If $x = a\, e_{m-1}\, b$, then $a$ and $b$ commute with $e_m$ and $e_m x e_m = a\, e_m b$. In both cases a shorter word exists.
- *Descending runs.* Letters to the right of $e_m$ that commute with it move to its left. Then $e_{m-1}$ is the next letter, if there is one, and the same step applies to it. So the word is a product of runs $e_{i_1} e_{i_1 - 1} \cdots e_{j_1} \cdots e_{i_k} e_{i_k - 1} \cdots e_{j_k}$ with $i_1 < \cdots < i_k$ and $j_r \leq i_r$.
- *The feet increase too.* If $j_{r+1} \leq j_r$, then the last letter $e_j$ of the run $r$, $j = j_r$, moves to the right up to $e_{j+1}$ in the next run, and $e_j e_{j+1} e_j = e_j$ shortens the word. So $j_1 < \cdots < j_k$.

The points $(i_r, j_r)$ are the corners at which a lattice path from $(0, 0)$ to $(n, n)$ that stays on one side of the diagonal turns in one of the two directions, and they determine the path. There are $C_n$ such paths.

The normal forms are a basis, for every $R$ and every value of the loop parameter. Let $D_n$ be the free $R$-module on the planar matchings of $n$ points below and $n$ points above, multiplied by stacking, with a factor $[2]_q$ for each closed loop. There are $C_n$ planar matchings. Let $U_i$ be the matching that joins the points $i, i+1$ below, the points $i, i+1$ above, and every other point below to the one above it. The $U_i$ satisfy the Temperley–Lieb relations, so $e_i \mapsto U_i$ defines an algebra map $\mathrm{TL}_n(q) \to D_n$. It is surjective, because every planar matching is a product of matchings $U_i$ without closed loops: moving a pair of neighbouring joined points to the right end, above and below, uses such products and leaves a matching on fewer points. The composite $R^{C_n} \to \mathrm{TL}_n(q) \to D_n$, with the normal forms in the first map, is a surjection between free modules of the same finite rank, hence bijective. So the first map, which is surjective, is bijective. This gives the rank $C_n$, with the values $2, 5, 14, 42, 132, 429$ for $n = 2, \dots, 7$.

*The kernel is the radical.* First let $s_2, \dots, s_n$ be units and $s_{n+1}$ not a zero divisor. The kernel of $\Phi$ lies in the radical, which is the kernel of the surjection of $H_n(R, q)$ onto $\prod_{\ell(\lambda) \le 2} \mathrm{End}_R(S_\lambda)$. So $\mathrm{TL}_n(q)$ maps onto this product, which is free of rank $\sum_{\ell(\lambda) \le 2} (\operatorname{rank} S_\lambda)^2$. The two-row ranks $\binom{n}{k} - \binom{n}{k-1}$ have squares summing to $C_n$: by the symmetry $k \mapsto n + 1 - k$ the sum is half of $\sum_{k=0}^{n+1}\bigl(\binom{n}{k} - \binom{n}{k-1}\bigr)^2 = 2\binom{2n}{n} - 2\binom{2n}{n+1} = 2C_n$. A surjection between free modules of the same finite rank is bijective, so the kernel of $\Phi$ is the radical.

Now let only $s_3, \dots, s_{n+1}$ not be zero divisors; $s_2 = q[2]_q$ is a unit. Then $R$ embeds in the ring $R'$ obtained by inverting $s_3, \dots, s_n$, where $s_{n+1}$ is still not a zero divisor. If $x$ is in the radical over $R$, then $\mathrm{tr}_M(xb) = 0$ for every $b$ in the Hecke algebra over $R'$, because these $b$ are combinations of elements over $R$. So $\Phi(x)$ is $0$ in $\mathrm{TL}_n(q)$ over $R'$. The normal forms are a basis over both rings, so $\mathrm{TL}_n(q)$ over $R$ embeds in the algebra over $R'$, and $\Phi(x) = 0$. Hence the kernel of $\Phi$ is the radical, and $H_n(R, q)/\mathrm{rad} \cong \mathrm{TL}_n(q)$.

*Jones polynomial.* At $t = q^{-2}$, $\sqrt t = -q^{-1}$ the Jones polynomial $L \mapsto V_L$ is the function of oriented links that is $1$ on the unknot and satisfies the skein relation

$$
q^2\, V_+ - q^{-2}\, V_- = (q - q^{-1})\, V_0
$$

for three links that differ in one place, by a positive crossing, a negative crossing and no crossing \cite{jones1987}. Two things are to be shown: any function $L \mapsto V_L$ of oriented links with these two properties is given on closed braids by the formula in the statement, and such a function exists.

Let $V$ denote such a function. For a braid $\beta \in B_n$ with exponent sum $w$ put $u_n(\beta) = q^{2w}\, V_{\hat\beta}$. The factor $q^{2w}$ absorbs the coefficients of the skein relation, which becomes

$$
u_n(\beta \sigma_i \gamma) - u_n(\beta \sigma_i^{-1} \gamma) = (q - q^{-1})\, u_n(\beta\gamma).
$$

This is the relation $\sigma_i - \sigma_i^{-1} = q - q^{-1}$ of the Hecke algebra, so $u_n$ extends to a linear functional on $H_n(R, q)$. Now compare closures.

- The closures of $\alpha\beta$ and $\beta\alpha$ are the same link, so $u_n(\alpha\beta) = u_n(\beta\alpha)$.
- The closures of $\beta\sigma_n$ and $\beta\sigma_n^{-1}$ on $n+1$ strands are $\hat\beta$, so $u_{n+1}(\beta\sigma_n) = q^2\, u_n(\beta)$.
- The skein relation at that added crossing reads $(q^2 - q^{-2})\, V_{\hat\beta} = (q - q^{-1})\, V_{\hat\beta \sqcup \bigcirc}$. Since $q - q^{-1}$ is not a zero divisor and $q^2 - q^{-2} = (q - q^{-1})[2]_q$, this gives $u_{n+1}(\beta) = [2]_q\, u_n(\beta)$ for $\beta$ regarded as a braid on $n+1$ strands. In particular $u_n(1) = [2]_q^{\,n-1}$.

So the functionals $[2]_q^{\,1-n}\, u_n$ are compatible with $H_n \subset H_{n+1}$, are $1$ at the identity, and have properties 2 and 3 with $z = q^2/[2]_q$. By uniqueness they are $\mathrm{tr}_M$, which is the formula.

For existence, colour the edges of a link diagram by the two weight vectors of the fundamental module. Weight each positive crossing by the matrix entry of $\check R$, each negative crossing by that of $\check R^{-1}$, and each full turn of an edge by $K = \mathrm{diag}(q, q^{-1})$, and let $Z$ be the sum over all colourings of the products of the weights. The braid relation, the inverse pair $\check R$, $\check R^{-1}$ and the partial trace computed above make $Z$ invariant under the Reidemeister moves, except that a kink of sign $\pm 1$ multiplies it by $q^{\pm 2}$. So $q^{-2w} Z$, with $w$ the sum of the signs of the crossings, is a function of oriented links. It has the skein relation because $\check R - \check R^{-1} = q - q^{-1}$, and its value on the unknot is $\mathrm{Tr}(K) = [2]_q$. Divided by $[2]_q$, it has both defining properties. $\square$
