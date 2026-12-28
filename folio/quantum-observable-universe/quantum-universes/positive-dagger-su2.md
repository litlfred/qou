[Positive-definiteness](#prop:positive-definite-dagger) is checked here in $\mathrm{Rep}(\mathrm{SU}(2))$.

**The dagger involution.** Take each continuous finite-dimensional representation of $\mathrm{SU}(2)$ with an invariant inner product, written in an orthonormal basis. On $\mathrm{Rep}(\mathrm{SU}(2))$, the dagger sends $f \colon V \to W$ to its conjugate transpose $f^\dagger = \bar{f}^{T} \colon W \to V$. This is the adjoint of $f$ for the two inner products. So the dagger is involutive, reverses products and is compatible with tensor products, and the dagger of a morphism is again a morphism.

**Positive-definiteness on $V = \mathbb{C}^2$.** The fundamental representation $V = \mathbb{C}^2$ carries the standard Hermitian inner product $\langle v, w \rangle = v^\dagger w$. The $\mathrm{SU}(2)$-action preserves this inner product.

For any linear map $f \colon V \to V$, the composite $f^\dagger f$ satisfies:

$$
\langle f^\dagger f  v, v \rangle = \| f v \|^2 \geq 0.
$$

Thus $f^\dagger f$ has real non-negative eigenvalues, and it vanishes only for $f = 0$. When $f$ is a morphism of $\mathrm{Rep}(\mathrm{SU}(2))$, it commutes with the action, so $f = \lambda \mathrm{id}$ by Schur's lemma and $f^\dagger f = |\lambda|^2 \mathrm{id}$.

**Interpretation.** The same positivity holds on every object, together with the identity $\|f^\dagger f\| = \|f\|^2$ of the operator norm. This makes $\mathrm{Rep}(\mathrm{SU}(2))$ a $C^*$-tensor category. The invariant inner products exist because $\mathrm{SU}(2)$ is compact: the average of any inner product over the group, for Haar measure, is an invariant inner product. The non-compact group $\mathrm{SL}_2(\mathbb{C})$ preserves no inner product on $\mathbb{C}^2$.
