For the doublet $V=\mathbb{C}^2 = L_+ \oplus L_-$ decomposed into the $K$-weight lines ($K=\mathrm{diag}(q,q^{-1})$ acting by $q$ on $L_+$ and $q^{-1}$ on $L_-$), the **:defterm[Gibbs weight]{#gibbs-weight}** of the up state is $p_+=q/(q+q^{-1})$ and of the down state $p_-=q^{-1}/(q+q^{-1})$. They sum to $1$, and $p_+/p_-=q^2$. On $V^{\otimes n}$ the Gibbs weight on each pure weight line $L_{\varepsilon_1} \otimes \cdots \otimes L_{\varepsilon_n}$ is the product of its leg weights.

This is the Boltzmann weight of a two-level system with energy ratio fixed by $q$: at $q=1$ both weights are $1/2$ and the classical counting of two equally likely states is recovered. With $o=\tanh\ln q$, $2p_\pm=1\pm o$. The two-row Markov parameter $z=q^3/(q^2+1)$ is $q\,p_+$: the Gibbs mean of the braiding on one leg.

Formal statement: [Gibbs weights of the doublet](../../quantum-observable-universe/lean/QOU/Nuclear/GibbsVertexState.lean).
