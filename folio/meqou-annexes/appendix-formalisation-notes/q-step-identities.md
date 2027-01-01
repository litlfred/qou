> *General Volume 0 foundation:* The ring-generic step identities, bar-involution laws, and bare step-ratio transformation are proved in Volume 0 ([ground-ring step identities](#meqou-foundations:prop:ground-ring-q-step-identities)).

Let $R$ be a commutative ring and $q \in R^\times$. Write $\Delta_+ = q - 1$, $\Delta_- = 1 - q^{-1}$, $\Delta_2 = \Delta_+\Delta_-$, $h = q - q^{-1}$ and $[2] = q + q^{-1}$. Then

1. $\Delta_+ = q\,\Delta_-$ and $h = \Delta_+ + \Delta_-$;
2. $\Delta_+ - \Delta_- = \Delta_+\Delta_- = [2] - 2$;
3. $h^2 = ([2] + 2)\,\Delta_2$.

Under the bar involution $q \mapsto q^{-1}$, $\Delta_+ \mapsto -\Delta_-$, $\Delta_- \mapsto -\Delta_+$, $\Delta_2 \mapsto \Delta_2$ and $h \mapsto -h$.

If moreover $q - 1 \in R^\times$, as in the ground ring of [the trust-boundary remark](#rem:commring-constructivist-trust-boundary), then
$$
\frac{\Delta_-}{\Delta_+^{2}} = \frac{1}{q(q-1)},
$$
and the bar image of this ratio is $-q^{3}$ times the ratio. In particular the ratio is not bar-invariant.
