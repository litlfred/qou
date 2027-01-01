*Let $\mathbf{C}$ be a preadditive monoidal category with additive tensor product, and let $k = \mathrm{End}_{\mathbf{C}}(\emptystrand)$ be its [vacuum ring](#meqou-foundations:cor:vacuum-ring). Let $m, c, \hbar, \alpha, u \in k$, with $\hbar$, $c$, $\alpha$ and $2$ units, and suppose that $u$ inverts twice the rest energy, $u\,(2mc^2) = 1$. Put*

$$
  \tau = u\,c^2\hbar^2, \qquad \kappa = \alpha\,\hbar\,c .
$$

*Then:*

1. *For every object $Y$ of $\mathbf{C}$ and every $X \in \mathrm{End}(Y)$, $u\,\bigl((c\hbar)X\bigr)^2 = \tau\,X^2$.*
2. *$2m\tau = \hbar^2$.*
3. *The Bohr scale balance with kinetic scale $\tau$ and Coulomb scale $\kappa$ has ground radius $r_1$ with $m\,\alpha\,c\,r_1 = \hbar$ and ground level $E_1$ with $2E_1 = -\alpha^2 m c^2$.*

Every endomorphism ring $\mathrm{End}(Y)$ is an algebra over $k$: a closed diagram placed beside the strand slides past composition on either side. So [the large-component equation](#prop:dirac-coulomb-large-component) holds with its scalars in $k$ and its operators in $\mathrm{End}(Y)$. In particular $T$ may be the [categorical Dirac operator](#meqou-foundations:def:categorical-dirac-operator) $\mathcal{D}_\nabla$ on the aether object, whose connection is the first-order part of the frame coaction ([origin of the Dirac operator](#meqou-foundations:rem:dirac-operator-origin)). In that equation the leading term of $TK'T$ is $u\,T^2$, where $u$ inverts twice the rest energy $M$. Item 1 is that term with $M = mc^2$ and $T = (c\hbar)X$. Here $X$ is the Clifford operator $\boldsymbol{\sigma}\cdot\mathbf{k}$ in wavenumbers, with momentum $\mathbf{p} = \hbar\mathbf{k}$. So $\tau$ is the coefficient of the kinetic term, and item 2 is the first scale hypothesis of [the physical reading of the Bohr model](#cor:bohr-model-physical-scale). It is no longer an input. The factor $\tfrac12$ in $\tau = \hbar^2/(2m)$ is the $2$ in $K = 2M + \varepsilon - V$. At leading order the small component sees the rest energy twice, once from $E = M + \varepsilon$ and once from the mass term $-M$ on the small component.

For the electron, the mass $m$ of the Dirac operator is the calibration unit $\mathrm{Cal}_e$ ([three calibration inputs](#meqou-standard-model:def:three-calibration-discipline)), so $m = m_e$. The Coulomb scale $\kappa = \alpha\hbar c$ is not derived; [the closure of the Bohr model](#rem:bohr-model-closure) says why it cannot hold as an identity of the vacuum ring. With $m = m_e$, item 3 is the Bohr radius $a_0 = \hbar/(m_e c\,\alpha)$ and the Hartree energy $\alpha^2 m_e c^2$.

**Proof.** *Item 1.* Closed diagrams are central in $\mathrm{End}(Y)$, so $\bigl((c\hbar)X\bigr)\bigl((c\hbar)X\bigr) = (c\hbar)^2 X^2$. Multiplying by $u$ gives $u\,c^2\hbar^2\,X^2 = \tau X^2$.

*Item 2.* $2m\tau = u\,(2mc^2)\,\hbar^2$, and $u\,(2mc^2) = 1$ by hypothesis, so $2m\tau = \hbar^2$.

*Item 3.* By item 2 and the definition of $\kappa$, the two scale hypotheses $2m\tau = \hbar^2$ and $\kappa = \alpha\hbar c$ of [the physical reading](#cor:bohr-model-physical-scale) hold. Its other hypotheses ask that $\tau$ and $\kappa$ be units. $\tau$ is a unit because $u$ is one (it has the inverse $2mc^2$) and $c$ and $\hbar$ are units. $\kappa$ is a product of the units $\alpha$, $\hbar$ and $c$. That corollary then gives $m\alpha c\,r_1 = \hbar$ and $2E_1 = -\alpha^2mc^2$. $\square$
