**Proof.** The transform at a fixed $s$ is a composite of two linear maps: first multiply by the fixed endomorphism $E_s$, then take the trace. A composite of linear maps is linear, and that is the whole content of the statement; the work is in seeing that each factor has the right source, target and linearity.

*Multiplying by $E_s$.* By [existence of the $q$-exponential](#prop:q-exponential-exists), for each $s$ the grouplike $\exp_q(-s\cdot)$ exists, and its action on $M$ is the endomorphism $E_s$. Left multiplication $f \mapsto E_s \circ f$ is an $R$-linear map $\mathrm{End}_R(M) \to \mathrm{End}_R(M)$: composition distributes over sums, $E_s \circ (f + g) = E_s \circ f + E_s \circ g$, and commutes with scalars, $E_s \circ (c f) = c\,(E_s \circ f)$, because $E_s$ is itself $R$-linear.

*Taking the trace.* The trace $\mathrm{tr} \colon \mathrm{End}_R(M) \to R$ is $R$-linear. Applied to $E_s \circ f$ it gives a single element $\mathcal{L}_s[f]$ of $R$, so the value is well defined for every $f$.

*Linearity.* Composing the two linear maps gives the $R$-linear functional $f \mapsto \mathrm{tr}(E_s \circ f)$, and additivity and homogeneity are the two halves of that linearity. The formal check is `QOU.CategoricalLaplaceExists.categorical_laplace_exists`, with the two halves as `laplace_add` and `laplace_smul`.

*Remark.* The argument uses only that composition is bilinear and that the trace is linear. Monoidality, $\mathcal{L}[f \ast_q g] = \mathcal{L}[f]\cdot\mathcal{L}[g]$, is a different matter: it needs $\ast_q$ to be fixed as the product dual to the coproduct of $\mathcal{H}_q$, and it is stated separately as [a conjecture](#conj:categorical-laplace-monoidal). $\square$
