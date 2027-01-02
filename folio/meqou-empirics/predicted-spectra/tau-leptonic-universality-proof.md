Within the factorised model the conclusion is immediate, and the content of the proposition lies in the model. The model takes the vertex to create the daughter lepton as a separate link component, so the weak part of the amplitude is the trace of the vertex alone and carries no information about which lepton is produced. Once the matrix element is the same for every daughter, only the kinematics can tell the channels apart. Stating the modelling step as an assumption yields the branching ratio directly.

**The modelling assumption.** The $T_{3,5}$ vertex mediates the crossing change from the parent tau carrier $\mathfrak{K}_\tau$ to the daughter lepton $\mathfrak{K}_\ell$. The factorised model treats the daughter and the two neutrinos ($\nu = \mathbf{1}$) as new components of the link, created by the vertex. They are not multiplied onto the vertex on the same strands. This keeps the link components separate, as the categorical [lepton number](#meqou-standard-model:def:lepton-number-categorical) requires, and it gives

$$
  |\mathcal{M}_\ell|^2 = \bigl|\mathrm{tr}_{\mathrm{Markov}}(T_{3,5})\bigr|^2 \qquad (\ell = e, \mu).
$$

This is an assumption about the decay amplitude; the Hecke algebra does not force it. A composed model, with amplitude the trace of the product of the daughter word, the vertex and the parent word, does depend on the daughter, because $H_3(q)$ is not commutative. The proposition concerns the factorised model only.

**The matrix elements cancel.** The vertex trace is the weak form factor $\mathcal{W}(q) = q^2(q^{12} + q^8 - 1)/(q^2+1)^2$, which is positive for $q \geq 1$ because $q^{12} + q^8 > 1$. So $|\mathcal{M}_e|^2 = |\mathcal{M}_\mu|^2 \neq 0$, and their ratio is exactly $1$.

**The branching ratio.** Each leptonic branching fraction is the squared matrix element times the phase-space factor $f(x)$ at $x = (m_\ell/m_\tau)^2$, divided by the same total width. In the ratio the total width cancels, the matrix elements cancel by the previous step, and

$$
  \frac{\mathrm{BR}(\tau \to e\bar\nu_e\nu_\tau)}{\mathrm{BR}(\tau \to \mu\bar\nu_\mu\nu_\tau)} = \frac{f(m_e^2/m_\tau^2)}{f(m_\mu^2/m_\tau^2)}.
$$

The phase-space function $f(x) = 1 - 8x + 8x^3 - x^4 - 12x^2\ln x$ is the standard result for a three-body decay with massless neutrinos, taken here as a kinematic input. The daughter mass enters only through it, which is what lepton universality means: the coupling is the same for each generation, and only the kinematics differ. $\square$
