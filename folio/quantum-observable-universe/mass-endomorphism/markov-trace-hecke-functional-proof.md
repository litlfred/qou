**Proof.** The word trace of the [recursive reducer](#prop:markov-trace-recursive-reducer) is already the restriction of a linear trace on the tower, so the work is to see that each rule for words passes to linear combinations. The rules for $H_n(q)$ then follow by rescaling the generators, and the knot factor comes from the non-degeneracy of the symmetrizing trace.

*The functional.* Ocneanu's trace \cite{jones1987} exists on the tower over the polynomial ring $\mathbb{Z}[z, h]$, where the Hecke algebras are free with the standard basis, and so by base change over any commutative ring $R$ with chosen $z, h$. It satisfies normalisation, cyclicity, the Markov axiom and stability. By the uniqueness half of the reducer, any functional with these properties agrees with the word trace on every positive word. So the word trace, extended linearly to the free algebra, vanishes on the two-sided ideal of the defining relations and descends to an $R$-linear map $\mathrm{tr}_M : H_\infty \to R$. Positive words span $H_\infty$, because $\sigma_i^{-1} = \sigma_i - h$, so (1) follows from normalisation and from cyclicity on words by linearity in each argument.

*Rules (2) and (3).* Every element of $H_m$ is a linear combination of positive words in $\sigma_0, \ldots, \sigma_{m-1}$. The Markov axiom on such words, extended linearly, is (2). The reducer's shared-strand law states $\mathrm{tr}_M(x\,y^{\uparrow m}) = \mathrm{tr}_M(x)\,\mathrm{tr}_M(y)$ for positive words $x$ in the first $m$ generators and any positive word $y$; both sides are linear in $x$ and in $y$, which gives (3). Taking $x = 1$ gives shift invariance, and applying (3) at level $m + 1$ to $x \in H_m \subset H_{m+1}$ gives the split form.

*Rules (4) and (5).* The element $x\,\sigma_m$ lies in $H_{m+1}$, so (3) at level $m + 1$ gives $\mathrm{tr}_M(x\,\sigma_m\,y^{\uparrow(m+1)}) = \mathrm{tr}_M(x\,\sigma_m)\,\mathrm{tr}_M(y)$, and (2) replaces $\mathrm{tr}_M(x\,\sigma_m)$ by $z\,\mathrm{tr}_M(x)$. For (5), expand the interface letter: the term $a\,x\,y^{\uparrow(m+1)}$ contributes $a\,\mathrm{tr}_M(x)\,\mathrm{tr}_M(y)$ by the split form, and the term $b\,x\,\sigma_m\,y^{\uparrow(m+1)}$ contributes $bz\,\mathrm{tr}_M(x)\,\mathrm{tr}_M(y)$ by (4).

*The finite algebras.* To map $H_n(q)$ into the tower it suffices to check that the images $s\,\sigma_i$ satisfy the defining relations of $H_n(q)$. For the quadratic relation,

$$
  (s\sigma_i)^2 = q\,(h\,\sigma_i + 1) = (qh)\,\sigma_i + q = (q - 1)(s\sigma_i) + q ,
$$

where the key cancellation is $qh = s\,(sh) = s\,(q - 1)$. The braid relation has three letters on each side and far commutation has two, so rescaling every generator by $s$ multiplies both sides by the same power of $s$. The composite of this algebra map with $\mathrm{tr}_M$ is linear and cyclic, and sends $\sigma_i$ to $s\,\mathrm{tr}_M(\sigma_i) = s z$.

*The knot factor.* Let $\tau$ be the standard symmetrizing trace, $\tau(T_w) = \delta_{w,1}$ on the basis $\{T_w\}_{w \in S_n}$. It satisfies $\tau(T_w T_{w'}) = q^{\ell(w)}\,\delta_{w', w^{-1}}$ \cite{geckpfeiffer2000}, so for $q \neq 0$ the bilinear form $(x, y) \mapsto \tau(xy)$ is non-degenerate and symmetric. Every linear functional $t$ is therefore $t(x) = \tau(x\kappa)$ for a unique $\kappa$. If $t$ is cyclic, then for all $x, y$,

$$
  \tau\bigl(x\,(y\kappa - \kappa y)\bigr) = t(xy) - \tau(y\,x\kappa) = t(xy) - t(yx) = 0 ,
$$

using the symmetry of $\tau$ to move $y$ to the front; non-degeneracy gives $y\kappa = \kappa y$, so $\kappa$ is central. Applied to the trace just constructed this gives the knot factor. The argument does not use the splitting into matrix blocks; a splitting only gives a way to write $\kappa$ down block by block. $\square$
