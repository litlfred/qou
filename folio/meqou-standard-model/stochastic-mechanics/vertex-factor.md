For a vertex vector $v$ on $n$ doublet legs, the **:defterm[vertex factor]{#vertex-factor}** is the uniform weight $2^{-n}$ divided by the Gibbs weight of the leg states of $v$ (see [Gibbs weight](#def:gibbs-weight)). It is multiplicative over legs and depends only on the total weight $m$ of $v$: $[2]^2/(4q^{m})$ for two legs. Both legs up give $(1+o)^{-2}$, both down $(1-o)^{-2}$, and any weight-zero vector (including the singlet) gives $1/(1-o^2)$.

Classical recovery: at $q=1$ every factor is $1$. A neutral vertex has weight $0$, so its factor is unchanged under $q\mapsto q^{-1}$ and carries no handedness; a charged vertex has weight $\pm2$ and is automatically a highest- or lowest-weight vector of $V\otimes V$.

Whether the scored value is the uniform-state value is a separate conjecture, that the vertex state is the Gibbs state; this definition fixes only the ratio.

Formal statement: [leg and pair weights](../../quantum-observable-universe/lean/QOU/Nuclear/GibbsVertexState.lean).
