*Let $R$ be a commutative ring, $q \in R$ a unit and $h = q - q^{-1}$. Let $\beta \in B_n$ be a braid with writhe $w = w(\beta) \in \mathbb{Z}$, the sum of its crossing signs. Let $\mathrm{tr}_M = \sum_{\lambda \vdash n} y_\lambda \chi^\lambda$ be a [Markov trace](#meqou-foundations:thm:jones-markov-trace) on $H_n(q)$ in Wedderburn form, with weights $y_\lambda \in R$ and irreducible characters $\chi^\lambda$, and let $\kappa_\lambda = \sum_{x \in \lambda} c(x)$ be the total content of $\lambda$, so that the full twist $\Delta_n^2$ acts on the block $\lambda$ by $q^{2\kappa_\lambda}$. If $\mathrm{tr}_M(\beta)$ is a unit of $R$, the **:defterm[chirality factor]{#frobenius-self-pairing-chirality}** of $\beta$ is the ribbon-framed writhe factor*

$$
  a_K(\beta)
  \;:=\;
  \frac{\mathrm{tr}_M\bigl(\beta\,\Delta_n^{2w(\beta)}\bigr)}{\mathrm{tr}_M(\beta)}
  \;=\;
  \frac{\sum_{\lambda} y_\lambda\,\chi^\lambda(\beta)\,q^{2w(\beta)\kappa_\lambda}}{\sum_{\lambda} y_\lambda\,\chi^\lambda(\beta)}.
$$

The exponent $w(\beta)$ is the framing number of the blackboard framing of the closure $\hat\beta$ (the Kauffman framing, in which the [closure](#meqou-foundations:def:braid-closure) is drawn). The factor is the trace with the framing changed by $w(\beta)$ full twists, divided by the untwisted trace. By the [ribbon-framing derivation](#prop:chirality-writhe-ribbon-derivation), $a_K(\beta) = 1 + w(\beta)\,\langle c\rangle_\beta\,h + O(h^2)$, with $\langle c\rangle_\beta$ the average content weighted by $y_\lambda\chi^\lambda(\beta)$; this is $1 + w(\beta)\,h$ to first order when $\langle c\rangle_\beta = 1$.

**The factor depends on the framing.** Conjugating $\beta$ in $B_n$ does not change $a_K(\beta)$: the trace is a class function, $\Delta_n^2$ is central, and the writhe is a conjugacy invariant. A Markov stabilisation $\beta \mapsto \beta\sigma_n^{\pm 1}$, or a kink added to the diagram, changes the writhe by $\pm 1$ and so changes $a_K$. The chirality factor is therefore attached to the framed braid, the braid up to conjugation with its closure carrying the blackboard framing, and not to the knot type alone. Two braids with the same closure and different writhes have different chirality factors in general.

The normalised Frobenius self-pairing $\tau(\beta\beta^*)/\tau(1)$ with the antipode is not a chirality measure: it equals $1$ for every braid ([the antipode self-pairing](#rem:antipode-self-pairing-is-one)).
