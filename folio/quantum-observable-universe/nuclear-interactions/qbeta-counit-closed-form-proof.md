The closed form is the product of two rational functions of $q$: the coordinate sum of the difference element $\Delta$, and the energy scale $\mathfrak{E}_0$. The computation finds $\Delta$ from the typed crossings, sums its coordinates, and multiplies.

**The difference element.** With $h = q - q^{-1}$, the [typed crossing operators](#def:typed-crossing-operator) of the proton $[u,u,d]$ and neutron $[u,d,d]$ give $\mathrm{NF}(p) = \sigma_0(\sigma_1 - \tfrac h2) = \sigma_0\sigma_1 - \tfrac h2\sigma_0$ and $\mathrm{NF}(n) = (\sigma_0 - \tfrac h2)(\sigma_1 - h) = \sigma_0\sigma_1 - h\sigma_0 - \tfrac h2\sigma_1 + \tfrac{h^2}{2}\mathbf{1}$. Expanding these products uses only distributivity: every word that appears ($1$, $\sigma_0$, $\sigma_1$, $\sigma_0\sigma_1$) is already a normal-form basis word, so no Hecke relation is applied and the coordinates are read off directly. The shared term $\sigma_0\sigma_1$ cancels in the difference, leaving

$$
  \Delta = \tfrac{h^2}{2}\,\mathbf{1} - \tfrac h2\,\sigma_0 - \tfrac h2\,\sigma_1 .
$$

**The coordinate sum.** The functional $\varepsilon$ adds the coefficients of $\Delta$ in the normal-form basis, so

$$
  \varepsilon(\Delta) = \frac{h^2}{2} - \frac h2 - \frac h2 = \frac{h(h-2)}{2}.
$$

Substituting $h = (q^2-1)/q$ and $h - 2 = (q^2 - 2q - 1)/q$ gives $\varepsilon(\Delta) = (q^2-1)(q^2-2q-1)/(2q^2)$.

**The product with the scale.** Multiplying by $\mathfrak{E}_0 = m_e/\bigl(q(q-1)\bigr)$ and cancelling the factor $q - 1$ from $q^2 - 1 = (q-1)(q+1)$,

$$
  \varepsilon(\Delta)\,\mathfrak{E}_0
  = \frac{(q-1)(q+1)(q^2-2q-1)}{2q^2}\cdot\frac{m_e}{q(q-1)}
  = \frac{m_e\,(q+1)(q^2-2q-1)}{2q^3},
$$

valid for $q \neq 0, 1$. This is the stated identity.

**Relation to the Markov trace.** The same element under the Markov trace, with $\mathrm{tr}_M(\mathbf{1}) = 1$ and $\mathrm{tr}_M(\sigma_i) = z$, gives $\tfrac{h^2}{2} - hz$, which at $z = 1$ equals $\varepsilon(\Delta)$. The agreement is a property of $\Delta$: at $z = 1$ the Markov trace weights the basis $(1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0)$ by $(1,1,1,1,1,h+1)$, since $\mathrm{tr}_M(\sigma_0\sigma_1\sigma_0) = hz^2 + z$, while $\varepsilon$ weights every basis element by $1$. The two functionals differ by $h$ times the $\sigma_0\sigma_1\sigma_0$ coordinate, and that coordinate of $\Delta$ is zero.
