Within the factorised model the conclusion is immediate, and the content of the proposition lies in the model. The model takes the weak part of the amplitude to be the trace of the vertex alone, which carries no information about which lepton is produced. Once the matrix element is the same for every daughter, only the kinematics can tell the channels apart. Stating the modelling step as an assumption yields the branching ratio directly.

**The modelling assumption.** The knot $T_{3,5}$ is assumed to be the vertex at which the parent tau $\mathfrak{K}_\tau$ becomes the daughter lepton $\mathfrak{K}_\ell$. In the factorised model the words of the daughter and of the two neutrinos ($\nu = \mathbf{1}$) are not multiplied onto the vertex, and only the trace of the vertex is kept:

$$
  |\mathcal{M}_\ell|^2 = \bigl|\mathrm{tr}_{\mathrm{Markov}}(T_{3,5})\bigr|^2 \qquad (\ell = e, \mu).
$$

This is an assumption about the decay amplitude; the Hecke algebra does not force it. A composed model, with amplitude the trace of the product of the daughter word, the vertex and the parent word, can depend on the daughter, because the daughter word then stands inside the trace. The proposition concerns the factorised model only.

**The matrix elements cancel.** Both matrix elements are the squared vertex trace, which is not zero by assumption. So $|\mathcal{M}_e|^2 = |\mathcal{M}_\mu|^2 \neq 0$, and their ratio is exactly $1$. The assumption holds for every real $q \geq 1$ at the Markov parameter $z = q^3/(q^2+1)$: there the trace is the [weak form factor](#rem:beta-decay-skein-properties) $\mathcal{W}(q) = q^2(q^{12} + q^8 - 1)/(q^2+1)^2$, which is positive because $q^{12} + q^8 > 1$.

**The branching ratio.** By assumption each leptonic branching fraction is the squared matrix element times the phase-space factor $f(x)$ at $x = (m_\ell/m_\tau)^2$, times the constant $C \neq 0$, which is the same for both channels and contains the total width. So both fractions are one common nonzero factor times $f$. By the assumption $f(m_\mu^2/m_\tau^2) \neq 0$ the fraction for $\mu$ is not zero, the common factor cancels in the quotient, and

$$
  \frac{\mathrm{BR}(\tau \to e\bar\nu_e\nu_\tau)}{\mathrm{BR}(\tau \to \mu\bar\nu_\mu\nu_\tau)} = \frac{f(m_e^2/m_\tau^2)}{f(m_\mu^2/m_\tau^2)}.
$$

The phase-space function $f(x) = 1 - 8x + 8x^3 - x^4 - 12x^2\ln x$ is the standard result for a three-body decay with massless neutrinos, taken here as a kinematic input. The daughter mass enters only through it, which is what lepton universality means: the coupling is the same for each generation, and only the kinematics differ. $\square$
