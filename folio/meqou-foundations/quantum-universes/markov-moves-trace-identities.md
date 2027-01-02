Let $\mathbf{C}$ be a braided rigid monoidal category with a pivotal structure and [categorical trace](#def:categorical-trace) $\operatorname{tr}$. For $g \colon Y \otimes V \to Y \otimes V$ let $\operatorname{ptr}_V(g) \colon Y \to Y$ be the *partial trace*, which closes only the last strand $V$. For $\beta \colon X \otimes V \to X \otimes V$ and a crossing $c \colon V \otimes V \to V \otimes V$ let $\beta \cdot c = (\mathrm{id}_X \otimes c) \circ (\beta \otimes \mathrm{id}_V)$ be the *stabilisation* of $\beta$ by $c$ with a fresh strand, and write $\kappa^{\pm}_V = \operatorname{ptr}_V(c^{\pm 1}_{V,V}) \in \mathrm{End}(V)$ for the two *curls*, a single crossing with one strand closed. Then:

1. **Markov I.** The [braid closure](#def:braid-closure) is a class function: $\widehat{g\beta g^{-1}} = \widehat{\beta}$.
2. **Partial trace.** $\operatorname{tr}(g) = \operatorname{tr}(\operatorname{ptr}_V(g))$.
3. **Markov II.** $\operatorname{ptr}_V(\beta \cdot c) = (\mathrm{id}_X \otimes \operatorname{ptr}_V(c)) \circ \beta$; hence
$$
  \operatorname{tr}\bigl(\beta \cdot c^{\pm 1}_{V,V}\bigr) \;=\; \operatorname{tr}\bigl((\mathrm{id}_X \otimes \kappa^{\pm}_V) \circ \beta\bigr).
$$
4. **Scalar curl.** If the curl is a closed diagram acting on $V$, $\operatorname{ptr}_V(c) = s \cdot \mathrm{id}_V$ with $s \in \mathrm{End}_{\mathbf{C}}(\emptystrand)$, then $\operatorname{tr}(\beta \cdot c) = s \circ \operatorname{tr}(\beta)$.
5. **Stabilisation without a crossing.** $\operatorname{tr}(\beta \otimes \mathrm{id}_V) = \operatorname{tr}(\beta)\, d_V$.

So the closure is invariant under the first Markov move and changes under the second by the curl, a Reidemeister-I loop. When the curl is a scalar (item 4), as for the generator of a Temperley–Lieb category, the second move multiplies the closure by that scalar, and dividing by its power along the writhe gives an invariant of unframed links.
