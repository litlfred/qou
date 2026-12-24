*For a braid $\beta$ with a distinguished set of marked crossings $c$ of sign $\mathrm{sign}(c) = \pm 1$, define the per-crossing chirality factor*

$$
  a(\beta) \;=\; \prod_{\substack{\text{marked crossings}\\ c \in \beta}}
  \bigl(1 + \mathrm{sign}(c) \cdot h\bigr),
  \qquad
  h \;=\; q - q^{-1}.
$$

*Each factor is the signed symmetric-channel trace difference of an $H_3(q)$ Hecke generator and its inverse:*

$$
  1 + \mathrm{sign}(c)\cdot h
  \;=\;
  1 \;+\; \mathrm{sign}(c) \cdot \bigl[\tau_{\mathrm{sym}}(\sigma) - \tau_{\mathrm{sym}}(\sigma^{-1})\bigr].
$$

*The factor $a$ is multiplicative under concatenation of braids, equals $1$ at $q = 1$, and satisfies $a(\beta) = 1 + w_{\mathrm{m}}(\beta)\,h + O(h^2)$, where $w_{\mathrm{m}}(\beta) = \sum_c \mathrm{sign}(c)$ is the writhe counted over the marked crossings.*

The identity requires no external phenomenological fitting. It is read as the per-crossing form of the :refterm[chirality factor]{#frobenius-self-pairing-chirality} $a_K$; it does not agree with the normalised Frobenius self-pairing $\tau(\beta\beta^*)/\tau(1)$ in general: by the [values of the self-pairing](#prop:chirality-self-pairing-values), the first-order term of the pairing on the trefoil is $0$, $0$ or $3zh$ under the three readings of $\beta^*$, which is the writhe term $3h$ only when $z = 1$. The value $h$ is forced by the algebra: $\sigma - \sigma^{-1} = h$ holds in $H_3(q)$ itself, so every one-dimensional channel gives the same difference. The symmetric channel is a normalisation, chosen because it restricts to the trivial character at $q = 1$. This identifies the "chirality content" as the deviation from involutive crossing behaviour encoded in $h$. All six crossing-pattern assignments tabulated in the chapter *Mass Analysis* match this formula.
