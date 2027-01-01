*Let $R$ be a commutative ring, let $E$ be an $R$-module spanned by two elements $e_+$ (the **symmetric channel** idempotent) and $e_-$ (the **exclusion channel** / singlet idempotent), so that every $x \in E$ has the form $x = \alpha e_+ + \beta e_-$ for some $\alpha, \beta \in R$. Let $\varphi, \psi \colon E \to R$ be $R$-linear functionals both vanishing on the symmetric channel ($\varphi(e_+) = \psi(e_+) = 0$), and assume $\psi(e_-) \in R^\times$ is a unit. Then there exists a unique scalar $\lambda \in R$ such that*

$$
  \varphi(x) = \lambda\,\psi(x) \qquad \text{for all } x \in E,
$$

*namely $\lambda = \varphi(e_-)\,\psi(e_-)^{-1}$.*

*Scope.* In a braided tensor category where $V_-$ is identified with the monoidal unit (which holds when the self-duality pairing is the volume pairing; see [the singlet remark](#rem:two-strand-singlet-unit-trace)), $\mathrm{tr}_\tau(e_-)$ is a unit of $R$ and the conclusion fixes every $R$-linear functional vanishing on the symmetric channel up to a single scalar.
