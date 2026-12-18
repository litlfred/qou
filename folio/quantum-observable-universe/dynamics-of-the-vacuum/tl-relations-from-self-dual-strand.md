*Let $V$ be an object of a monoidal category with a cap $\mathrm{ev} \colon V \otimes V \to \mathbf{1}$ and a cup $\mathrm{coev} \colon \mathbf{1} \to V \otimes V$ satisfying both [snake identities](#def:snake-identity), and let $\delta = \mathrm{ev} \circ \mathrm{coev} \in \mathrm{End}(\mathbf{1})$ be its loop value. Put $e = \mathrm{coev} \circ \mathrm{ev} \in \mathrm{End}(V \otimes V)$, and on $V^{\otimes 3}$ let $e_1 = e \otimes \mathrm{id}_V$ and $e_2 = \mathrm{id}_V \otimes e$, transported along the associator. Then*

$$
  e \circ e = \mathrm{coev} \circ \delta \circ \mathrm{ev}, \qquad e_1 e_2 e_1 = e_1, \qquad e_2 e_1 e_2 = e_2 .
$$

*Hence the Temperley–Lieb generators of the [universal Temperley–Lieb category](#ex:universal-temperley-lieb-vacuum-ring) at loop value $\delta$ act on $V^{\otimes n}$: every self-dual strand is a representation of $\mathrm{TL}_n(\delta)$, over the vacuum ring $\mathrm{End}(\mathbf{1})$, with no field and no fibre functor.*

**Proof.** The first identity is associativity: $e \circ e = \mathrm{coev} \circ (\mathrm{ev} \circ \mathrm{coev}) \circ \mathrm{ev}$. For the second, expand $e_1 e_2 e_1$ into cups and caps. The middle of the composite is the zig-zag $(\mathrm{id}_V \otimes \mathrm{ev}) \circ \alpha \circ (\mathrm{coev} \otimes \mathrm{id}_V)$ followed by the opposite zig-zag $(\mathrm{ev} \otimes \mathrm{id}_V) \circ \alpha^{-1} \circ (\mathrm{id}_V \otimes \mathrm{coev})$. By the two snake identities these are $\rho_V^{-1}\lambda_V$ and $\lambda_V^{-1}\rho_V$, whose composite is the identity of $\mathbf{1} \otimes V$. What remains is $(\mathrm{coev} \circ \mathrm{ev}) \otimes \mathrm{id}_V = e_1$. The third identity is the same computation with the two zig-zags in the other order. $\square$

The snake identities are the whole content: the loop value $\delta$ is the only scalar that appears, and it is read off in $\mathrm{End}(\mathbf{1})$. The converse direction of universality, that a functor out of $\mathrm{TL}(\delta)$ is determined by its value on the strand, is the universal property of the diagram category \cite{turaev1994} and is not restated here.
