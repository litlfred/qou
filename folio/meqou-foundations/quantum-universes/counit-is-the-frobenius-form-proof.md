We leave out the associators and unitors. Write $\mathrm{ev} = \lambda \circ \mu$ and $\mathrm{id} = \mathrm{id}_A$.

*If $\mathrm{coev} = \Delta \circ \eta$, then $\varepsilon = \lambda$.* The second snake identity is $(\mathrm{ev} \otimes \mathrm{id}) \circ (\mathrm{id} \otimes \Delta\eta) = \mathrm{id}$. Apply $\varepsilon$ to both sides. On the left side $\varepsilon$ acts on the last factor only, so it can be applied before $\mathrm{ev}$:
$$
  \varepsilon = \mathrm{ev} \circ \bigl(\mathrm{id} \otimes (\mathrm{id} \otimes \varepsilon)\,\Delta\,\eta\bigr) .
$$
By the counit law $(\mathrm{id} \otimes \varepsilon)\,\Delta = \mathrm{id}$, and by the unit law $\mu \circ (\mathrm{id} \otimes \eta) = \mathrm{id}$. So $\varepsilon = \mathrm{ev} \circ (\mathrm{id} \otimes \eta) = \lambda \circ \mu \circ (\mathrm{id} \otimes \eta) = \lambda$.

*The pair $(\varepsilon, \Delta \circ \eta)$ satisfies the snake identities.* By the second form of the Frobenius relation, $(\mathrm{id} \otimes \mu)(\Delta \otimes \mathrm{id}) = \Delta \mu$. Hence
$$
  (\mathrm{id} \otimes \varepsilon\mu)(\Delta\eta \otimes \mathrm{id}) = (\mathrm{id} \otimes \varepsilon)\,\Delta\,\mu\,(\eta \otimes \mathrm{id}) = \mathrm{id} .
$$
By the first form, $(\mu \otimes \mathrm{id})(\mathrm{id} \otimes \Delta) = \Delta\mu$, and in the same way $(\varepsilon\mu \otimes \mathrm{id})(\mathrm{id} \otimes \Delta\eta) = (\varepsilon \otimes \mathrm{id})\,\Delta\,\mu\,(\mathrm{id} \otimes \eta) = \mathrm{id}$.

*If $\varepsilon = \lambda$, then $\mathrm{coev} = \Delta \circ \eta$.* Both $\mathrm{coev}$ and $c = \Delta \circ \eta$ now satisfy the snake identities with the same pairing $\mathrm{ev}$. Consider $(\mathrm{id} \otimes \mathrm{ev} \otimes \mathrm{id}) \circ (\mathrm{coev} \otimes c)$. By the second snake identity for $c$ it is $\mathrm{coev}$. By the first snake identity for $\mathrm{coev}$ it is $c$. So the two are equal. $\square$
