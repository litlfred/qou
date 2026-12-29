Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe) whose category $\mathbf{C}$ is preadditive with biadditive $\otimes$, and let $R := \mathrm{End}_{\mathbf{C}}(\emptystrand)$, a commutative ring assumed Noetherian, with :refterm[aether deformation parameter]{#aether-parameter} $q$ and classical limit functor $\mathcal{L} : \mathbf{C}_q \to \mathbf{C}_1$ ([classical limit functor](#def:classical-limit-functor)). The **:defterm[classical limit obstruction]{#classical-limit-obstruction}** of the quantum universe is the Hochschild cohomology group

$$
\mathrm{Obs}(\mathbf{C}, q \to 1)
 := 
HH^2(\mathcal{U}_q(\mathfrak{g}), \mathrm{Ad})
$$

where $\mathcal{U}_q(\mathfrak{g})$ is the Lusztig integral form of the quantized enveloping algebra associated to $A$, and $\mathrm{Ad}$ denotes the adjoint bimodule: $\mathcal{U}_q(\mathfrak{g})$ itself, acted on by left and right multiplication. Thus $\mathrm{Obs}(\mathbf{C}, q \to 1) = HH^2(\mathcal{U}_q(\mathfrak{g}), \mathcal{U}_q(\mathfrak{g}))$, which is the second Hopf-algebra cohomology of $\mathcal{U}_q(\mathfrak{g})$ with coefficients in $\mathcal{U}_q(\mathfrak{g})$ under its adjoint action. The coefficient module is infinite-dimensional. It is not the finite-dimensional adjoint representation $V(2)$ of $\mathcal{U}_q(\mathfrak{sl}_2)$: with those coefficients $HH^2 = 0$ at generic $q$, because the quantum Casimir acts on $k$ and on $V(2)$ by different scalars.
