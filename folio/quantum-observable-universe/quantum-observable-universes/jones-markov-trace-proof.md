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

*The Temperley–Lieb quotient.* On $V \otimes V$ the operator $q - \check R$ is zero on $\mathrm{Sym}^2 V$ and $[2]_q$ on the line $\Lambda^2 V$. So on $V^{\otimes n}$ the operators $e_i = q - \check R_{i,i+1}$ satisfy $e_i^2 = [2]_q e_i$, and a direct computation on $V^{\otimes 3}$ gives $e_i e_{i \pm 1} e_i = e_i$. An element of $H_n$ that acts as zero on $V^{\otimes n}$ lies in the radical, since $\tau_n$ is computed on $V^{\otimes n}$. The Temperley–Lieb relations therefore hold in $H_n/\mathrm{rad}$ for the classes of $q - \sigma_i$, and there is a homomorphism $\mathrm{TL}_n(q) \to H_n/\mathrm{rad}$. It is surjective, because the $\sigma_i$ generate $H_n$. The dimensions agree: $\mathrm{TL}_n(q)$ has the Jones normal forms as a basis, and there are $C_n$ of them \cite{jones1987, temperley-lieb1971}, while $\dim H_n/\mathrm{rad} = \sum_{\ell(\lambda) \le 2} (\dim S_\lambda)^2$, and the two-row dimensions $\binom{n}{k} - \binom{n}{k-1}$ have squares summing to $C_n$. So the map is an isomorphism, and the dimensions are $2, 5, 14, 42, 132, 429$ for $n = 2, \dots, 7$.

*Jones polynomial.* Conjugate braids have the same trace, by property 2. A positive stabilisation multiplies the trace by $z = q^2/[2]_q$, by property 3. For a negative one, $\sigma_n^{-1} = \sigma_n - (q - q^{-1})$ gives the factor $z - (q - q^{-1}) = q^{-2}/[2]_q$. The two factors differ only in the sign of the exponent of $q$, which is the sign of the crossing. So if $w(\beta)$ is the exponent sum of $\beta \in B_n$,

$$
P(\beta) = [2]_q^{\,n-1}\, q^{-2 w(\beta)}\, \mathrm{tr}_M(\rho_n(\beta))
$$

does not change under either Markov move, and by Markov's theorem it is an invariant of the closed braid $\hat\beta$. It equals $1$ on the unknot. Three braids that differ at one place, by $\sigma_i$, $\sigma_i^{-1}$ and nothing, satisfy

$$
q^2\, P_+ - q^{-2}\, P_- = (q - q^{-1})\, P_0 ,
$$

because $\sigma_i - \sigma_i^{-1} = q - q^{-1}$. This is the skein relation of the Jones polynomial $V(t)$ at $t = q^{-2}$, $\sqrt t = -q^{-1}$, and together with the value on the unknot it determines $V$ \cite{jones1987}. $\square$
