Fix $s, t$ with $\gamma(s) \neq \gamma(t)$. By the Hodge-star reduction
(hypothesis 1), as $q \to 1$ the $q$-Hodge star reduces to the classical
Hodge star and

$$
  K_{\mathrm{FH}}(q; s, t) \xrightarrow{q \to 1} K_{\mathrm{Kill}}(s, t),
$$

the classical kernel of the [Frobenius pairing](#def:frobenius-pairing)
$\int_A \circ \mu$. By the Killing-form reduction (hypothesis 2), at $q = 1$
that pairing is the standard $\mathrm{SU}(2)$ Killing form and
$K_{\mathrm{Kill}}(s, t) = 1/\lvert \gamma(s) - \gamma(t) \rvert^2$.
Substituting the second identity into the limit of the first gives

$$
  \mathrm{tr}\bigl(
    \Delta(\gamma(s)) \otimes \Delta(\gamma(t))
  \bigr)
  \xrightarrow{q \to 1}
  \frac{1}{\lvert \gamma(s) - \gamma(t) \rvert^2}. \qquad\square
$$
