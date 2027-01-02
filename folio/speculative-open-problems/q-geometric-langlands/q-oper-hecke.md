Let $S$ be a commutative ring and let $L \colon \mathcal{D} \to \mathrm{Mod}(S)$ be an additive equivalence of categories, where $\mathcal{D}$ has finite direct sums. For a maximal ideal $\mathfrak{m}$ of $S$ let $\delta_{\mathfrak{m}} = S/\mathfrak{m}$ be the skyscraper module and

$$
  \mathcal{M}_{\mathfrak{m}} = L^{-1}(\delta_{\mathfrak{m}}).
$$

1. *(Eigenobject.) Let $T \colon \mathcal{D} \to \mathcal{D}$ be a functor that $L$ carries to the tensor product with an $S$-module $E$, that is, $L \circ T \simeq E \otimes_S L$. If the fibre $E/\mathfrak{m}E$ has finite dimension $r$ over $S/\mathfrak{m}$, then*

   $$
     T(\mathcal{M}_{\mathfrak{m}}) \simeq \mathcal{M}_{\mathfrak{m}}^{\oplus r} = \mathcal{M}_{\mathfrak{m}} \otimes E/\mathfrak{m}E .
   $$

2. *(Simplicity.) The object $\mathcal{M}_{\mathfrak{m}}$ is simple.*

3. *(Different points.) If $\mathcal{M}_{\mathfrak{m}} \simeq \mathcal{M}_{\mathfrak{m}'}$, then $\mathfrak{m} = \mathfrak{m}'$.*

**Application.** The [$q$-Geometric Langlands conjecture](#conj:q-geometric-langlands) asks for an equivalence $\mathbb{L}_q$ that carries the Hecke functor $\mathbf{T}_{x,\lambda}^{(q)}$ to the tensor product with the bundle $V_\lambda^{(q)}(-)_x$ on $\mathrm{LocSys}_{\check{G}_q}(X)$. Suppose that such an equivalence is given over an affine chart $\mathrm{Spec}\, S$ of this space. Then every closed point of the chart gives a simple eigensheaf, and its eigenvalue is the fibre of $V_\lambda^{(q)}(-)_x$ at the point. In particular every [$q$-oper](#def:q-oper) $\nabla_q$ in the chart gives a simple eigensheaf $\mathcal{M}_{\nabla_q}$ with eigenvalue $V_\lambda^{(q)}(\nabla_q)_x$.

The eigensheaf is simple because the point is closed, and not because of the oper condition. A connection that satisfies the oper condition can have an invariant line. For example the constant matrix $\begin{pmatrix} q - q^{-1} & 1 \\ 1 & 0 \end{pmatrix}$ has the lower left entry $1$, which is the oper condition, and it preserves the lines spanned by $(q, 1)$ and $(-q^{-1}, 1)$.
