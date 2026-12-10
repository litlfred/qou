The idea is to move the form into the Wedderburn blocks, where it becomes familiar. A trace on a split semisimple algebra is a weighted sum of the block matrix traces, and in an orthogonal matrix model the Hecke star becomes the matrix transpose. The star form is therefore a weighted sum, with weights $y_\lambda$, of the forms $\mathrm{tr}(AA^{\mathsf T})$, each of which is a sum of squares of matrix entries. Its sign is then decided entirely by the signs of the weights.

Fix a real $q > 0$ and work with real coefficients, so that $S$ is the matrix of the bilinear form $B(a,c) = \mathrm{tr}_M(a\,c^{*})$ on the real span of the basis $b$. Since the star is linear, $x^{\mathsf T} S x = B(a,a)$ for $a = \sum_i x_i b_i$. It therefore suffices to show that $\mathrm{tr}_M(a a^{*}) \ge 0$ for every $a$, and to identify the elements with $\mathrm{tr}_M(aa^*) = 0$.

**Step 1: the star is an anti-involution.** The map $T_w \mapsto T_{w^{-1}}$ fixes each generator $\sigma_i$ and reverses words: if $w = s_{i_1}\cdots s_{i_k}$ is reduced, then so is $w^{-1} = s_{i_k}\cdots s_{i_1}$. It respects the quadratic relation and the braid relations, both of which are invariant under reversal. Hence it extends to an $R$-linear anti-automorphism of $H_3(q)$ of order two, with $(ac)^* = c^* a^*$. On the normal-form basis it exchanges $L_+ = \sigma_0\sigma_1$ with its reverse $L_- = \sigma_1\sigma_0$, and fixes the identity $\gamma$, the generators $\sigma_0$ and $\sigma_1$, and the palindromic longest word $e^- = \sigma_0\sigma_1\sigma_0$.

**Step 2: an orthogonal matrix model.** For real $q > 0$, the Hoefsmit seminormal form ([seminormal form](#prop:hoefsmit-seminormal-form)) represents each generator by a real symmetric matrix in every block $\lambda$. The diagonal entries $a_\rho$ are real. The two off-diagonal entries joining a tableau to its swap are equal, both being $b$, and
$$
b^2 = a_\rho a_{-\rho} + 1 = 1 - \frac{(q - q^{-1})^2}{(q^\rho - q^{-\rho})^2} = \frac{[\rho+1]_q\,[\rho-1]_q}{[\rho]_q^{2}} \ \ge\ 0
$$
for every axial distance $|\rho| \ge 1$, so $b$ is real. If $\rho_\lambda(\sigma_i)^{\mathsf T} = \rho_\lambda(\sigma_i)$ for all $i$, then reversing a product of generators transposes its matrix, and by Step 1
$$
\rho_\lambda(a^*) = \rho_\lambda(a)^{\mathsf T} \qquad \text{for all } a \in H_3(q).
$$
Since $H_3(q)$ is split semisimple at real $q>0$, the map $a \mapsto (A_\lambda)_\lambda = (\rho_\lambda(a))_\lambda$ is an isomorphism onto $M_1 \oplus M_2 \oplus M_1$, the blocks of $(3)$, $(2,1)$ and $(1^3)$.

**Step 3: the trace in block form.** A trace on a direct sum of full matrix algebras is a sum of scalar multiples of the block traces. The scalars are, by definition, the Wedderburn weights:
$$
\mathrm{tr}_M(a) = \sum_{\lambda\vdash 3} y_\lambda\,\mathrm{tr}(A_\lambda).
$$
Combining this with Step 2,
$$
\mathrm{tr}_M(a a^*) = \sum_{\lambda \vdash 3} y_\lambda\,\mathrm{tr}\bigl(A_\lambda A_\lambda^{\mathsf T}\bigr) = \sum_{\lambda\vdash 3} y_\lambda \sum_{r,s} (A_\lambda)_{rs}^{2}.
$$
This also shows that $B$ is symmetric, because $\mathrm{tr}(A^{\mathsf T}) = \mathrm{tr}(A)$ gives $\mathrm{tr}_M(c^*) = \mathrm{tr}_M(c)$. That is the matrix-level form of the symmetry of [the Gram matrix](#prop:frobenius-gram-matrix).

**Step 4: positivity and kernel.** If every $y_\lambda \ge 0$, each term is a non-negative weight times a sum of squares, so $\mathrm{tr}_M(aa^*) \ge 0$ and $S$ is positive semidefinite. For a positive semidefinite form, the kernel of $S$ is exactly the set of $a$ with $\mathrm{tr}_M(aa^*) = 0$. That set consists of the elements whose components $A_\lambda$ vanish in every block with $y_\lambda > 0$, which is the sum of the blocks with $y_\lambda = 0$.

**Step 5: the weights at $z = q^3/(q^2+1)$.** Here the weights are $y_{(3)} = [4]_q/[2]_q^3$, $y_{(2,1)} = 1/[2]_q^2$ and $y_{(1^3)} = 0$ ([three-strand weights](#prop:h3-markov-wenzl-weights)). The last weight vanishes because the cell of content $-2$ kills the Ocneanu numerator at this $z$ (the reconciliation of the Markov parameter in the chapter *Mass Analysis* works this out). The first two are quotients of positive quantum integers, so they are positive for $q > 0$. The hypothesis of Step 4 therefore holds. The blocks with positive weight have dimensions $1 + 4 = 5$, and the $(1^3)$ block has dimension $1$, so $S$ has signature $(5,0,1)$. Its one-dimensional kernel is the alternating block $(1^3)$. ∎
