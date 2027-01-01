The two [quantum universe](#def:quantum-universe) axioms and the conditions on a [model](#def:quantum-universe-model) are jointly satisfiable over every :refterm[commutative ring]{#meqou-annexes:commutative-ring} $R$.

Let $G$ be an :refterm[abelian group]{#meqou-annexes:abelian-group}, and let $\mathbf{C}$ be the category of $G$-graded $R$-modules $X = \bigoplus_{g \in G} X_g$, equipped with the symmetric flip as braiding and trivial time operator $T = \mathrm{id}$. Let $A = R[G]$ be the group algebra freely generated over $R$ by $\{e_g\}_{g \in G}$, placed in degree $1 \in G$. Then $(\mathbf{C}, A)$ is a quantum universe whose :refterm[universal frame]{#universal-frame} reads the grading degree,
$$
  \delta_X(x) = e_g \otimes x \qquad \text{for } x \in X_g .
$$
Extracting the coefficient of $e_1$ defines an :refterm[invariant integral]{#invariant-integral} $\int \colon R[G] \to R$ with $\int e_1 = 1$. The forgetful :refterm[functor]{#meqou-annexes:functor} $\tau$ that discards the $G$-grading makes $(\mathbf{C}, A, \tau)$ a model over $R$.

For $G = 1$ this yields the trivial choice $\mathbf{C} = R\text{-}\mathbf{Mod}$, $A = \emptystrand$. Whenever $R \neq 0$ and $G \neq 1$, the augmentation ideal $\ker \varepsilon$ of $A$ is non-zero, so $A \not\cong \emptystrand$.

**Scope.** Time stands still in these models ($T = \mathrm{id}$), and their braiding is symmetric, so they lie at the undeformed classical point. Finite abelian groups with $|G|$ invertible in $R$ already satisfy bare observability (duals with ribbon-compatible time and a faithful invariant integral), yet no object of $\mathbf{C}$ can satisfy the two-strand chirality condition (axiom W3) of a fundamental strand, because the symmetric flip is its own inverse. Genuine chiral models with non-trivial time arise from the braided comodules of quantum deformations of $\mathrm{SU}(2)$ in the next chapter.
