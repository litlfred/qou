The closed form is the product of two rational functions of $q$: the coordinate sum of the difference element $\Delta$, and the energy scale $\mathfrak{E}_0$. The work is in the first factor, because each nucleon is a product of fifteen crossings and the Hecke relation $\sigma_i^2 = h\sigma_i + 1$ and the braid relation must be applied to reach normal form.

**Reducing one crossing at a time.** Write an element of $H_3(q)$ by its six coordinates on the normal-form basis $(1, \sigma_0, \sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1, \sigma_0\sigma_1\sigma_0)$. Right multiplication by $\sigma_0$ sends a basis word ending in $\sigma_0$ to $h$ times itself plus the word with that letter removed, and every other basis word to a basis word; $\sigma_1$ acts the same way with the roles of the generators exchanged, the braid relation $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$ taking care of the longest word. So right multiplication by a typed crossing $\sigma_g + d$ is an explicit linear map on the six coordinates. Starting from $\mathbf 1$ and applying the fifteen maps in order gives the normal form of each nucleon. No step needs more than this rule, and the coordinates stay polynomials in $h$ and $\tfrac12$.

**What the steps share.** The proton and neutron agree in their first six crossings, the Borromean core $(\sigma_0(\sigma_1 - h))^3$, whose normal form is computed once. They part at the quark crossings, where the proton carries the shifts $(0, -\tfrac h2, -\tfrac h2)$ and the neutron $(-\tfrac h2, -\tfrac h2, -h)$, and both then pass through the same six crossings of the full twist $(\sigma_0\sigma_1)^3$. Because the full twist is central, it multiplies the two quark-dressed cores by the same element; but $\varepsilon$ is not multiplicative, so its value on $\Delta$ is not $\varepsilon$ of the core difference times anything, and the coordinates have to be carried through.

**The difference and its coordinate sum.** Subtracting the proton from the neutron after the fifteenth step gives
$$
  \Delta = \tfrac{h(2h^4 + h^2 - 2)}{4}\,\mathbf 1 + \tfrac{h^2(2h^4 + 2h^2 - 3)}{4}\,\sigma_0 + \tfrac{h^2(h^4 - 3)}{4}\,\sigma_1 - \tfrac{h^3(h^2+2)}{2}\,\sigma_1\sigma_0 + \tfrac{h(h^6 - 6h^2 - 2)}{4}\,\sigma_0\sigma_1 - \tfrac{h^2(2h^4 + 7h^2 + 4)}{4}\,\sigma_0\sigma_1\sigma_0,
$$
where products are read left to right, as in the statement. Adding the six coefficients gives $\varepsilon(\Delta) = h(h^6 + h^5 - 5h^3 - 9h^2 - 10h - 4)/4$.

**In terms of $q$.** Substituting $h = q - q^{-1}$, the polynomial collapses to $\varepsilon(\Delta) = (q-1)(q+1)P_{12}(q)/(4q^7)$. The factor $q^2 - 1$ is visible before any computation: at $q = 1$ the Hecke algebra is the group algebra of $S_3$, both nucleons become the same permutation, and $\Delta$ vanishes.

**The product with the scale.** Multiplying by $\mathfrak{E}_0 = m_e/(q(q-1))$ cancels the factor $q - 1$:
$$
  \varepsilon(\Delta)\,\mathfrak{E}_0
  = \frac{(q-1)(q+1)P_{12}(q)}{4q^7}\cdot\frac{m_e}{q(q-1)}
  = \frac{m_e\,(q+1)P_{12}(q)}{4q^8},
$$
valid for $q \neq 0, 1$. This is the stated identity.

**The full-twist identity.** That the wrap of all three strand pairs is the full twist is the braid identity $\sigma_0^2\,\sigma_1\sigma_0^2\sigma_1^{-1}\,\sigma_1^2 = \sigma_0^2\sigma_1\sigma_0^2\sigma_1 = (\sigma_0\sigma_1)^3$; in $H_3(q)$ both sides have the same normal form, which is checked by the same one-crossing reduction.
