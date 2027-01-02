*Let $A$ be a commutative algebra, finite and free as a module over a commutative ring $R$. Let $A' = A \oplus \bigoplus_{i=1}^{N} \Omega_i$ be one step of the :refterm[brane]{#meqou-annexes:brane} tower ([recursive brane tower](#meqou-foundations:def:recursive-brane-tower)) cut at first order: the product of any two elements of $\bigoplus_i \Omega_i$ is zero, and the differentials $\Omega_i$ at the centre $p_i$ are free over $A$ of rank $d_i$. Let $\hat{\tau}$ be the [descent projection](#meqou-foundations:def:descent-involution) of $A' \to A$, and let $\varrho \in A'$ act by left multiplication. Then:*

1. *$\mathrm{tr}_{\mathrm{trans}}(\varrho, p_i) = d_i\,\mathrm{tr}_{\mathrm{desc}}(\varrho)$ for every $i$.*
2. *For every ring homomorphism $\varphi$ from $R$ to an ordered ring,*
$$
  \bigl| \varphi(\mathrm{tr}\,\varrho) \bigr| = \bigl| \varphi(\mathrm{tr}_{\mathrm{desc}}(\varrho)) \bigr| + \sum_{i=1}^{N} \bigl| \varphi(\mathrm{tr}_{\mathrm{trans}}(\varrho, p_i)) \bigr| .
$$

*Here $\mathrm{tr}$ is the trace of the $R$-linear map $x \mapsto \varrho\,x$ on $A'$.*

So on a finite jet level the trace value splits into absolute values exactly, for every cycle. Each transient term is a whole multiple of the descended term. It adds no value of its own; in particular it is [not a quantum dilogarithm](#prop:transient-trace-not-dilogarithm). When $A$ has infinite rank over $R$, these traces do not exist; [the splitting relative to $A$](#prop:topological-mass) covers that case, and it also shows that the mass itself is not computed by such traces.
