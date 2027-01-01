Let $\mathbf{C}$ be a :refterm[monoidal category]{#meqou-annexes:monoidal-category}. A **:defterm[frame]{#frame}** on $\mathbf{C}$ is an object $A$ equipped with morphisms $\delta_X \colon X \to A \otimes X$ for all objects $X$, :refterm[natural]{#meqou-annexes:natural-transformation} in $X$. It is **:defterm[universal]{#universal-frame}** if every process shared by all strands factors uniquely through $A$: for all objects $B$ and $D$ and every family of morphisms
$$
  \varphi_X \colon B \otimes X \longrightarrow D \otimes X, \qquad \text{natural in } X,
$$
there is a unique morphism $g \colon B \otimes A \to D$ satisfying $\varphi_X = (g \otimes \mathrm{id}_X) \circ (\mathrm{id}_B \otimes \delta_X)$ for all $X$.

When every $X$ admits a :refterm[right dual]{#meqou-annexes:right-dual} $X^\vee$ with morphisms $X \otimes X^\vee \to \emptystrand$ and $\emptystrand \to X^\vee \otimes X$ satisfying the [snake identities](#def:snake-identity), a natural family $B \otimes X \to D \otimes X$ is equivalent to a dinatural family $B \otimes X \otimes X^\vee \to D$. Consequently, the coend
$$
  A \;=\; \int^{X \in \mathbf{C}} X \otimes X^{\vee},
$$
whenever it exists and is preserved by $B \otimes (-)$, forms a universal frame with $\delta_X \colon X \to X \otimes X^\vee \otimes X \to A \otimes X$. This is the braided coend object of Lyubashenko \cite{lyubashenko1995} and Majid \cite{majid1995}, assembling all strand pairs $X \otimes X^\vee$ glued along all morphisms $X \to Y$. The universal property stated above requires neither duals nor colimits.

**Example.** On the category of modules over a :refterm[commutative ring]{#meqou-annexes:commutative-ring} $R$, the universal frame is $A = R$ with $\delta_X(x) = 1 \otimes x$, because naturality for the maps $R \to X$, $r \mapsto rx$, determines any natural family of $R$-linear maps $B \otimes X \to D \otimes X$ by its value at $X = R$. Because a universal frame is unique up to unique isomorphism (proved below), a :refterm[Hopf algebra]{#meqou-annexes:hopf-algebra} $H$ over $R$ with $H \neq R$ cannot be the universal frame of $R\text{-}\mathbf{Mod}$; it can, however, serve as the universal frame of a category of its own comodules, as occurs for coordinate Hopf algebras of compact and quantum groups.
