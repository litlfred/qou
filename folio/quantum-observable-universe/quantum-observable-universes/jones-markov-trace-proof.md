The proof has two halves that meet in the middle. Uniqueness is formal: the Markov property lets one compute the trace on $H_{n+1}$ from its values on $H_n$. Existence is concrete: the trace is built as a weighted trace on the tensor power $V^{\otimes n}$ of the two-dimensional representation, and the weight $z$ comes out of one partial-trace computation. Because the trace is constructed on $V^{\otimes n}$, it can only see the representations that occur there, which are the ones with at most two rows. That single fact explains the vanishing blocks, the radical, the Temperley–Lieb quotient and the Catalan dimension. Two classical inputs are cited rather than reproved: Jones's decomposition $H_{n+1} = H_n + H_n\sigma_n H_n$, and Jimbo's $q$-Schur–Weyl duality.

*Uniqueness.* Inside $H_{n+1}$ one has $H_{n+1} = H_n + H_n \sigma_n H_n$, by Vaughan Jones \cite{jones1987}. A functional with properties 1–3 is therefore fixed on $H_{n+1}$ by its values on $H_n$, since $\mathrm{tr}_M(a \sigma_n b) = \mathrm{tr}_M(b a \sigma_n) = z\, \mathrm{tr}_M(b a)$. By induction from $\mathrm{tr}_M(1) = 1$ on $H_1 = \mathbb{C}$, there is at most one such functional.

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

*Weights and radical.* Since $q$ is not a root of unity, $H_n(\mathbb{C}, q) \cong \bigoplus_{\lambda \vdash n} \mathrm{End}(S_\lambda)$ is semisimple. By $q$-Schur–Weyl duality \cite{jimbo1986}, $V^{\otimes n} \cong \bigoplus_{\ell(\lambda) \le 2} L_\lambda \otimes S_\lambda$, where $L_\lambda$ is the simple $\mathcal{U}_q$-module of dimension $\lambda_1 - \lambda_2 + 1$. Hence

$$
\mathrm{tr}_M\big|_{S_\lambda} = \frac{\mathrm{Tr}_{L_\lambda}(K)}{[2]_q^{\,n}}\, \chi_\lambda = \frac{[\lambda_1 - \lambda_2 + 1]_q}{[2]_q^{\,n}}\, \chi_\lambda
$$

when $\ell(\lambda) \le 2$, and $\mathrm{tr}_M\big|_{S_\lambda} = 0$ when $\ell(\lambda) \ge 3$. The coefficient $[\lambda_1 - \lambda_2 + 1]_q$ is non-zero because $q$ is not a root of unity. On a block $\mathrm{End}(S_\lambda)$ the trace form $(a, b) \mapsto \mathrm{tr}_M(ab)$ is $y_\lambda$ times the non-degenerate matrix trace form. So the radical is exactly the sum of the blocks with $\ell(\lambda) \ge 3$. The quotient $\bigoplus_{\ell(\lambda) \le 2} \mathrm{End}(S_\lambda)$ is the image of $H_n$ in $\mathrm{End}(V^{\otimes n})$, which is the Temperley–Lieb algebra $\mathrm{TL}_n(q)$ \cite{jones1987, temperley-lieb1971}. Its dimension $\sum_{\ell(\lambda) \le 2} (\dim S_\lambda)^2$ is the Catalan number $C_n$, giving $2, 5, 14, 42, 132, 429$ for $n = 2, \dots, 7$.

*Jones polynomial.* The value $\mathrm{tr}_M(\rho_n(\beta))$ is unchanged under conjugation by property 2, and changes by the factor $z$ or $z^{-1}$ under a Markov stabilisation by property 3. By Markov's theorem, after the writhe correction it is an invariant of the closed braid $\hat\beta$, the Jones polynomial \cite{jones1987}. $\square$
