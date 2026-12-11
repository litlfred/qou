The proposition contains one definition and three claims: the factor is a contraction; under the spectral identification it equals half the trace of the transfer matrix on $V_{(2,1)}$; and the bar involution does not negate $\alpha$. The second claim rests on the posited spectrum of the [$\beta$-decay transfer matrix](#prop:beta-decay-transfer-matrix), which is an open input: a $2 \times 2$ matrix with eigenvalues $e^{\pm i\alpha}$ always exists (a rotation by $\alpha$), so the posit is consistent, but the model does not yet produce $M_\beta$ independently of $\alpha$. The first and third claims need nothing beyond the definitions.

**The contraction.** For every real $\alpha$ we have $-1 \leq \cos\alpha \leq 1$, so $|\mathfrak{Q}_\beta^{\mathrm{cos}}| = |\mathfrak{Q}_\beta^{\mathrm{base}}|\,|\cos\alpha| \leq |\mathfrak{Q}_\beta^{\mathrm{base}}|$. Dressing a base by the factor can lower its magnitude or leave it unchanged, never raise it. In particular a base that falls short of a target cannot be brought up to it by this factor, whatever the value of $q$.

**The trace identity under the spectral identification.** Suppose $M_\beta$ restricted to the two-dimensional block $V_{(2,1)}$ has eigenvalues $e^{+i\alpha}$ and $e^{-i\alpha}$. The trace of a matrix is the sum of its eigenvalues, so

$$
  \tfrac12\,\mathrm{tr}\bigl(M_\beta|_{V_{(2,1)}}\bigr) = \tfrac12\bigl(e^{i\alpha} + e^{-i\alpha}\bigr) = \cos\alpha .
$$

Equivalently, the characteristic polynomial is $t^2 - 2\cos\alpha\,t + 1$, so trace $2\cos\alpha$ and determinant $1$ characterise the posited spectrum. Multiplying any base by half this trace therefore multiplies it by $\cos\alpha$. The cosine is even in $\alpha$, so the two eigenphases enter symmetrically and the sign convention for $\alpha$ is invisible.

**The bar involution does not negate $\alpha$.** An even factor would follow from bar symmetry if $q \mapsto q^{-1}$ sent $\alpha$ to $-\alpha$. Since $h(q^{-1}) = -h(q)$, that would need $z(q^{-1}) = z(q)$. Directly,

$$
  z(q^{-1}) = \frac{q^{-3}}{q^{-2} + 1} = \frac{1}{q^3 + q}.
$$

Equality with $z(q) = q^3/(q^2+1)$ means $q^3(q^3 + q) = q^2 + 1$, that is $q^4(q^2+1) = q^2 + 1$, so $q^4 = 1$. For $q > 0$ this forces $q = 1$. Hence for every $q > 0$ with $q \neq 1$ the bar involution moves $z$, and $\alpha(q^{-1}) \neq -\alpha(q)$. A direct computation gives the size of the failure, $\alpha(q^{-1}) + \alpha(q) = (q^2-1)^2/(2q^2)$, which is zero only at $q = 1$. So at $z = q^3/(q^2+1)$ the evenness of the cosine is a property of the definition, and bar symmetry does not supply it.
