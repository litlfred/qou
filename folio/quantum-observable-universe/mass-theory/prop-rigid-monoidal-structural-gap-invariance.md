*Let $\mathbf{C} = \mathbf{Rep}(\mathrm{SU}_q(2))$ be the :refterm[rigid monoidal category]{#rigid-monoidal-category}. Let $\tau \colon \mathrm{End}_{\mathbf{C}}(A^{\otimes n}) \to \mathbb{C}_q$ be the canonical Markov trace. Let $F$ be a function on :refterm[confined particles]{#confined-particle} and $G \colon \mathbb{R}_{\geq 0} \to \mathbb{R}$ a function, both independent of the operator-volume convention, and set*

$$
  \Delta_{F,G}(\mathfrak{H}) := F(\mathfrak{H}) - G\bigl(\bigl|\tau(\beta_{\mathfrak{H}})\bigr|\bigr).
$$

*Then $\Delta_{F,G}(\mathfrak{H})$ depends on the convention only through $\tau(\beta_{\mathfrak{H}})$, and it is strictly invariant under any choice of operator-volume convention.*

The categorical structural gap $\Delta_{\mathrm{cat}}(\mathfrak{H}) = B(\mathfrak{H}) - m_e \rho\, |\tau(\beta_{\mathfrak{H}})|$, with $B$ a tabulated binding energy and $m_e$, $\rho$ fixed constants, is the instance $F = B$, $G(t) = m_e \rho\, t$.

The Markov trace $\tau$ is uniquely determined by the categorical axioms up to the choice of parameter $z$. Operator-volume conventions vary only the non-categorical regularizer. Differences in regularizer choices cancel into the identical $\Delta_{\mathrm{cat}}$ value.

The Markov trace is not invariant under the :refterm[spin involution]{#spin-involution} $\sigma_i \mapsto \sigma_i^{-1}$. At $z = q^3/(q^2+1)$, $\tau(\sigma_i) = q^3/(q^2+1)$ while $\tau(\sigma_i^{-1}) = 1/\bigl(q(q^2+1)\bigr)$. That involution respects the Hecke relation only together with $q \mapsto q^{-1}$, and $\tau$ is equivariant for that combined :refterm[bar involution]{#bar-involution}, $\tau(\bar x) = \overline{\tau(x)}$. So spin invariance of the LP-dual selections does not follow from properties of $\tau$.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It applies $q$-deformation identities over an abstract coefficient ring and specializes them to real-valued observables at $q_0$.
