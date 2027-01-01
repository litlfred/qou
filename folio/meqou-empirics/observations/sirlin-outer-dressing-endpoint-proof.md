The reason is the soft-photon logarithm. Close to the endpoint the electron leaves only the energy $E_m - E$ for photons, and Sirlin's function contains the term $4\,(\operatorname{artanh}\beta/\beta - 1)\,\log\bigl(2(E_m - E)\bigr)$, with $\beta = \sqrt{E^2 - 1}/E$. Its coefficient is positive for $0 < \beta < 1$, and the logarithm goes to $-\infty$ as $E \to E_m$. Every other term of $g$ stays bounded there, so $g(E, E_m) \to -\infty$ as $E$ approaches the endpoint from below.

*Item 1.* Multiply by the positive constant $\alpha/2\pi$: the product still goes to $-\infty$. So it falls below $-1$ at some energy in the open interval $(1, E_m)$, and there $1 + (\alpha/2\pi)\,g < 0$.

*Item 2.* If a non-negative factor agreed with $1 + (\alpha/2\pi)\,g$ at every energy, it would be negative at the energy of item 1, which is impossible. This is why the first-order formula describes each energy separately, to order $\alpha$, and is not an exact rate factor up to the endpoint.

*Item 3.* The coefficient has a direct meaning: it is the angular integral of the radiation of a charge that starts to move with speed $\beta$. On $[-1, 1]$ the denominator $1 - \beta c$ is positive, and the integrand has the antiderivative
$$\frac{\beta^2 - 1}{\beta}\,\frac{1}{1 - \beta c} - \frac{2}{\beta}\log(1 - \beta c) - c,$$
as differentiating shows. Evaluating between $c = -1$ and $c = 1$, and writing $\log\frac{1+\beta}{1-\beta} = 2\operatorname{artanh}\beta$, gives $4(\operatorname{artanh}\beta/\beta - 1)$.
