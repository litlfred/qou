The Frobenius form $\int_A$ and the multiplication $\mu$ together
define a non-degenerate pairing
$\langle a, b \rangle = \int_A(\mu(a \otimes b))$
([Frobenius pairing](#def:frobenius-pairing)). Non-degeneracy gives a
copairing $\gamma = \sum_i \gamma_i' \otimes \gamma_i'' \in A \otimes A$, the
unique element satisfying the snake identity
$\sum_i \langle a, \gamma_i' \rangle\, \gamma_i'' = a$ for all $a \in A$.
The comultiplication dual to $\mu$ under the pairing is

$$
  \Delta_\mu = (\mu \otimes \mathrm{id}) \circ (\mathrm{id} \otimes \gamma),
  \qquad
  \Delta_\mu(b) = \sum_i \mu(b \otimes \gamma_i') \otimes \gamma_i'' .
$$

That this map is the transpose of $\mu$ under the pairing is the standard
equivalence of the two descriptions of the comultiplication of a Frobenius
algebra (\cite{kock2004}, §2.3); it uses only the snake identity.

With this form the relation is associativity. Read in an $R$-algebra, for $a, b \in A$,

$$
  (\mu \otimes \mathrm{id})\bigl(a \otimes \Delta_\mu(b)\bigr)
  = \sum_i \mu\bigl(a \otimes \mu(b \otimes \gamma_i')\bigr) \otimes \gamma_i''
  = \sum_i \mu\bigl(\mu(a \otimes b) \otimes \gamma_i'\bigr) \otimes \gamma_i''
  = \Delta_\mu\bigl(\mu(a \otimes b)\bigr).
$$

The same computation works in $\mathbf{C}$ itself, with no elements and no ground ring. On the right-hand side $\Delta_\mu \circ \mu$, the multiplication $\mu$ is applied before the copairing is inserted; naturality of the unitor $\rho^{-1}$ and the interchange law let it slide past $\gamma$, and naturality of the associator moves it next to the first factor $\mu \otimes \mathrm{id}$ of $\Delta_\mu$. What is left is $\gamma$ followed by the two multiplications in the order $(\mu \circ (\mu \otimes \mathrm{id})) \otimes \mathrm{id}$, which associativity rewrites as $(\mu \circ (\mathrm{id} \otimes \mu) \circ \alpha) \otimes \mathrm{id}$. On the left-hand side, naturality of the associator moves the inner $\mu$ of $\Delta_\mu$ past $\alpha^{-1}$, giving $\gamma$ followed by $(\mu \circ (\mathrm{id} \otimes \mu)) \otimes \mathrm{id}$. The two sides now contain the same non-structural morphisms in the same order, $\gamma$, then $\mathrm{id} \otimes \mu$, then $\mu$, joined by associators and unitors, so they agree by the coherence theorem for monoidal categories.

Hence $(\mu \otimes \mathrm{id}) \circ \alpha^{-1} \circ (\mathrm{id} \otimes \Delta_\mu) = \Delta_\mu \circ \mu$. $\square$
