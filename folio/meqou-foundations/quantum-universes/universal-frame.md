Let $\mathbf{C}$ be a :refterm[monoidal category]{#meqou-annexes:monoidal-category}. A **:defterm[frame]{#frame}** on $\mathbf{C}$ is an object $A$ with maps $\delta_X \colon X \to A \otimes X$ for all objects $X$, natural in $X$. It is **:defterm[universal]{#universal-frame}** if every process that all strands have in common passes through it: for all objects $B$ and $D$ and every family of maps
$$
  \varphi_X \colon B \otimes X \longrightarrow D \otimes X, \qquad \text{natural in } X,
$$
there is exactly one map $g \colon B \otimes A \to D$ with $\varphi_X = (g \otimes \mathrm{id}_X) \circ (\mathrm{id}_B \otimes \delta_X)$ for all $X$.

When every $X$ has a dual $X^\vee$, with maps $X \otimes X^\vee \to \emptystrand$ and $\emptystrand \to X^\vee \otimes X$ that satisfy the snake identities, a natural family $B \otimes X \to D \otimes X$ is the same as a family $B \otimes X \otimes X^\vee \to D$ that is compatible with all maps $X \to Y$. So the coend
$$
  A \;=\; \int^{X \in \mathbf{C}} X \otimes X^{\vee},
$$
if it exists and tensoring with $B$ preserves it, is a universal frame, with $\delta_X \colon X \to X \otimes X^\vee \otimes X \to A \otimes X$. This is the object of Lyubashenko \cite{lyubashenko1995} and Majid \cite{majid1995}: all strands $X \otimes X^\vee$, glued along the processes between them. The definition above asks for its universal property only, so it needs neither duals nor colimits.

**Example.** On the category of modules over a commutative ring $R$ the universal frame is $A = R$ with $\delta_X(x) = 1 \otimes x$, because naturality for the maps $R \to X$, $r \mapsto rx$, fixes a family of linear maps $B \otimes X \to D \otimes X$ by its value at $X = R$. A universal frame is [unique](#prop:strands-determine-aether), so a Hopf algebra $H$ over $R$ with $H \neq R$ is not the universal frame of the category of $R$-modules. It can be the universal frame of a category of its own comodules, as [for $\mathcal{O}_q(\mathrm{SU}(2))$](#prop:oq-su2-universal-frame).
