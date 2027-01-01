The idea is that the crossing energy only counts crossings by sign, so the crossing-stability condition is a comparison between two crossing counts, weighted by $q$ and $q^{-1}$.

By the [crossing-energy definition](#def:crossing-energy), each positive crossing of the braid word contributes $q$ and each negative crossing contributes $-q^{-1}$. Summing over the word of $\mathfrak{H}$ gives

$$
  \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H}) = n_+\, q - n_-\, q^{-1}.
$$

Since $q > 0$, multiplying by $q$ preserves the sign of an inequality, so

$$
  n_+\, q - n_-\, q^{-1} < 0
  \iff
  n_+\, q^2 - n_- < 0
  \iff
  n_+\, q^2 < n_- .
$$

This is the stated criterion, and it is exactly the crossing-stability condition of a [hadron](#def:hadron) for $\mathfrak{H}$.

For $q > 1$, $q^2 > 1$, so $n_- > n_+ q^2 \geq n_+$ whenever $n_+ \geq 1$; when $n_+ = 0$ the condition reads $n_- > 0$. In both cases a stable composite has more negative than positive crossings. If every crossing is positive, then $n_- = 0$ and $n_+ q^2 < 0$ is impossible, so such a composite, for example positive trefoils linked by a positive Hopf link, is never stable. $\square$
