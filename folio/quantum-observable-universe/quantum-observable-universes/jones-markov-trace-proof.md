The proof has two halves that meet in the middle. Uniqueness is formal: the Markov property lets one compute the trace on $H_{n+1}$ from its values on $H_n$. Existence is concrete: the trace is built as a weighted trace on the tensor power $V^{\otimes n}$ of the two-dimensional representation, and the weight $z$ comes out of one partial-trace computation. Uniqueness then pays a second time. Any other formula with the same three properties must give the same trace, so a weighted sum of irreducible characters can be compared with it, and the weights can be read off. A weight is a Schur polynomial in two letters, so it is zero as soon as the diagram has three rows. That single fact explains the vanishing blocks, the radical, the Temperley–Lieb quotient and the Catalan dimension.

*Uniqueness.* Inside $H_{n+1}$ one has $H_{n+1} = H_n + H_n \sigma_n H_n$ \cite{jones1987}: a reduced word in $S_{n+1}$ can be written with at most one letter $\sigma_n$. A functional with properties 1–3 is therefore fixed on $H_{n+1}$ by its values on $H_n$, since $\mathrm{tr}_M(a \sigma_n b) = \mathrm{tr}_M(b a \sigma_n) = z\, \mathrm{tr}_M(b a)$. By induction from $\mathrm{tr}_M(1) = 1$ on $H_1 = \mathbb{C}$, there is at most one such functional.

*Existence, as a quantum trace.* Existence for every $n$, over any commutative ring in which $q$ and $1 + q^2$ are units, is [the ring-level Markov trace](#thm:markov-trace-ring-level); over $\mathbb{C}$ it is the following quantum trace. Let $V$ be the two-dimensional fundamental module of $\mathcal{U}_q(\mathfrak{sl}_2)$, with $K$ acting by $\mathrm{diag}(q, q^{-1})$. Let $\rho_n(\sigma_i) = \check R_{i,i+1}$ be the braiding of the [R-matrix](#prop:r-matrix-braiding-structure), normalised to have eigenvalues $q$ on $\mathrm{Sym}^2 V$ and $-q^{-1}$ on $\Lambda^2 V$. Then $\rho_n$ satisfies the braid relations and the quadratic relation, so it is a representation of $H_n(\mathbb{C}, q)$ on $V^{\otimes n}$. Define

$$
\tau_n(x) = \frac{\mathrm{Tr}_{V^{\otimes n}}\bigl(K^{\otimes n} \rho_n(x)\bigr)}{[2]_q^{\,n}} .
$$

The operator $K^{\otimes n} = \Delta^{(n)}(K)$ commutes with $\rho_n(H_n)$, because $\check R$ is a module map. So $\tau_n$ is a trace, and $\tau_n(1) = \mathrm{Tr}(K)^n/[2]_q^n = 1$. For the Markov property, take the partial trace of $(1 \otimes K)\,\check R$ over the second factor of $V \otimes V$. It is a module endomorphism of the simple module $V$, hence a scalar $c$. Taking the full trace gives $c\,[2]_q = q\,[3]_q - q^{-1} = q^3 + q$, using the eigenvalues of $\check R$ and the quantum dimensions $[3]_q$ and $1$ of $\mathrm{Sym}^2 V$ and $\Lambda^2 V$. So $c = q^2$. Then for $x \in H_n$,

$$
\tau_{n+1}(x \sigma_n) = \frac{c\, \mathrm{Tr}(K^{\otimes n}\rho_n(x))}{[2]_q^{\,n+1}} = \frac{q^2}{[2]_q}\, \tau_n(x) = z\, \tau_n(x).
$$

By uniqueness, $\tau_n = \mathrm{tr}_M$.

*The loop value.* From $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$ one gets $e_i^2 = q^2 + 1 - [2]_q \sigma_i = [2]_q (q - \sigma_i) = [2]_q e_i$, using $q^2 + 1 = q[2]_q$. Also $\mathrm{tr}_M(e_i) = q - z = q/(q^2+1) = 1/[2]_q$.

*The weights.* Since $q$ is not a root of unity, $H_n(\mathbb{C}, q) \cong \bigoplus_{\lambda \vdash n} \mathrm{End}(S_\lambda)$ is semisimple, and $S_\lambda$ has the [seminormal basis](#prop:hoefsmit-seminormal-form) of standard tableaux of shape $\lambda$. Let $\chi_\lambda$ be its character, and put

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

If $\lambda$ has a third row, every weight involved is $0$. By uniqueness $\tau'_n = \mathrm{tr}_M$, so $\mathrm{tr}_M$ is $y_\lambda \chi_\lambda$ on the block of $S_\lambda$. The coefficient $[\lambda_1 - \lambda_2 + 1]_q$ is non-zero because $q$ is not a root of unity, so the weight vanishes exactly when $\ell(\lambda) \ge 3$.

The two formulas for the trace are two sides of quantum Schur–Weyl duality \cite{jimbo1986}: $V^{\otimes n} \cong \bigoplus_{\ell(\lambda) \le 2} L_\lambda \otimes S_\lambda$, with $L_\lambda$ the simple $\mathcal{U}_q$-module of dimension $\lambda_1 - \lambda_2 + 1$, and $\mathrm{Tr}_{L_\lambda}(K) = [\lambda_1 - \lambda_2 + 1]_q$. The proof does not need the duality.

*The radical.* On a block $\mathrm{End}(S_\lambda)$ the trace form $(a, b) \mapsto \mathrm{tr}_M(ab)$ is $y_\lambda$ times the non-degenerate matrix trace form. So the radical is exactly the sum of the blocks with $\ell(\lambda) \ge 3$: an element lies in it if and only if it acts as zero on every $S_\lambda$ with at most two rows.

*The Temperley–Lieb quotient.* On $V \otimes V$ the operator $q - \check R$ is zero on $\mathrm{Sym}^2 V$ and $[2]_q$ on the line $\Lambda^2 V$. So on $V^{\otimes n}$ the operators $e_i = q - \check R_{i,i+1}$ satisfy $e_i^2 = [2]_q e_i$, and a direct computation on $V^{\otimes 3}$ gives $e_i e_{i \pm 1} e_i = e_i$. An element of $H_n$ that acts as zero on $V^{\otimes n}$ lies in the radical, since $\tau_n$ is computed on $V^{\otimes n}$. The Temperley–Lieb relations therefore hold in $H_n/\mathrm{rad}$ for the classes of $q - \sigma_i$, and there is a homomorphism $\mathrm{TL}_n(q) \to H_n/\mathrm{rad}$. It is surjective, because the $\sigma_i$ generate $H_n$. Its source has dimension at most the Catalan number $C_n$, because the Jones normal forms span $\mathrm{TL}_n(q)$. To see this, take a word in the $e_i$ that is as short as possible among the words equal to it up to a power of $[2]_q$, and let $e_m$ be its letter with the largest index.

- *The letter $e_m$ occurs once.* Suppose that $x$ stands between two neighbouring letters $e_m$. By induction on the index, $e_{m-1}$ occurs at most once in $x$. If it does not occur, then $e_m x e_m = [2]_q\, x e_m$. If $x = a\, e_{m-1}\, b$, then $a$ and $b$ commute with $e_m$ and $e_m x e_m = a\, e_m b$. In both cases a shorter word exists.
- *Descending runs.* Letters to the right of $e_m$ that commute with it move to its left. Then $e_{m-1}$ is the next letter, if there is one, and the same step applies to it. So the word is a product of runs $e_{i_1} e_{i_1 - 1} \cdots e_{j_1} \cdots e_{i_k} e_{i_k - 1} \cdots e_{j_k}$ with $i_1 < \cdots < i_k$ and $j_r \leq i_r$.
- *The feet increase too.* If $j_{r+1} \leq j_r$, then the last letter $e_j$ of the run $r$, $j = j_r$, moves to the right up to $e_{j+1}$ in the next run, and $e_j e_{j+1} e_j = e_j$ shortens the word. So $j_1 < \cdots < j_k$.

The points $(i_r, j_r)$ are the corners at which a lattice path from $(0, 0)$ to $(n, n)$ that stays on one side of the diagonal turns in one of the two directions, and they determine the path. There are $C_n$ such paths. On the other side, $\dim H_n/\mathrm{rad} = \sum_{\ell(\lambda) \le 2} (\dim S_\lambda)^2$, and the two-row dimensions $\binom{n}{k} - \binom{n}{k-1}$ have squares summing to $C_n$: by the symmetry $k \mapsto n + 1 - k$ the sum is half of $\sum_{k=0}^{n+1}\bigl(\binom{n}{k} - \binom{n}{k-1}\bigr)^2 = 2\binom{2n}{n} - 2\binom{2n}{n+1} = 2C_n$. A surjection from a space of dimension at most $C_n$ onto one of dimension $C_n$ is injective. So the map is an isomorphism, and the dimensions are $2, 5, 14, 42, 132, 429$ for $n = 2, \dots, 7$.

*Jones polynomial.* At $t = q^{-2}$, $\sqrt t = -q^{-1}$ the Jones polynomial $L \mapsto V_L$ is the function of oriented links that is $1$ on the unknot and satisfies the skein relation

$$
q^2\, V_+ - q^{-2}\, V_- = (q - q^{-1})\, V_0
$$

for three links that differ in one place, by a positive crossing, a negative crossing and no crossing \cite{jones1987}. Two things are to be shown: any function $L \mapsto V_L$ of oriented links with these two properties is given on closed braids by the formula in the statement, and such a function exists.

Let $V$ denote such a function. For a braid $\beta \in B_n$ with exponent sum $w$ put $u_n(\beta) = q^{2w}\, V_{\hat\beta}$. The factor $q^{2w}$ absorbs the coefficients of the skein relation, which becomes

$$
u_n(\beta \sigma_i \gamma) - u_n(\beta \sigma_i^{-1} \gamma) = (q - q^{-1})\, u_n(\beta\gamma).
$$

This is the relation $\sigma_i - \sigma_i^{-1} = q - q^{-1}$ of the Hecke algebra, so $u_n$ extends to a linear functional on $H_n(\mathbb{C}, q)$. Now compare closures.

- The closures of $\alpha\beta$ and $\beta\alpha$ are the same link, so $u_n(\alpha\beta) = u_n(\beta\alpha)$.
- The closures of $\beta\sigma_n$ and $\beta\sigma_n^{-1}$ on $n+1$ strands are $\hat\beta$, so $u_{n+1}(\beta\sigma_n) = q^2\, u_n(\beta)$.
- The skein relation at that added crossing reads $(q^2 - q^{-2})\, V_{\hat\beta} = (q - q^{-1})\, V_{\hat\beta \sqcup \bigcirc}$. Dividing by $q - q^{-1}$ gives $u_{n+1}(\beta) = [2]_q\, u_n(\beta)$ for $\beta$ regarded as a braid on $n+1$ strands. In particular $u_n(1) = [2]_q^{\,n-1}$.

So the functionals $[2]_q^{\,1-n}\, u_n$ are compatible with $H_n \subset H_{n+1}$, are $1$ at the identity, and have properties 2 and 3 with $z = q^2/[2]_q$. By uniqueness they are $\mathrm{tr}_M$, which is the formula.

For existence, colour the edges of a link diagram by the two weight vectors of the fundamental module. Weight each positive crossing by the matrix entry of $\check R$, each negative crossing by that of $\check R^{-1}$, and each full turn of an edge by $K = \mathrm{diag}(q, q^{-1})$, and let $Z$ be the sum over all colourings of the products of the weights. The braid relation, the inverse pair $\check R$, $\check R^{-1}$ and the partial trace computed above make $Z$ invariant under the Reidemeister moves, except that a kink of sign $\pm 1$ multiplies it by $q^{\pm 2}$. So $q^{-2w} Z$, with $w$ the sum of the signs of the crossings, is a function of oriented links. It has the skein relation because $\check R - \check R^{-1} = q - q^{-1}$, and its value on the unknot is $\mathrm{Tr}(K) = [2]_q$. Divided by $[2]_q$, it has both defining properties. $\square$
