Let $\mathbf{C}$ be a :refterm[braided monoidal category]{#meqou-annexes:braided-monoidal-category}, with braiding $\beta$. A **:defterm[Frobenius--Hopf aether]{#frobenius-hopf-aether}** is a sextuple $(A, \mu, \eta, \Delta, \varepsilon, S)$ in $\mathbf{C}$ equipped with a Frobenius form $\lambda \colon A \to \emptystrand$ satisfying the following axioms:

1. **Algebra structure:** The morphisms $\mu \colon A \otimes A \to A$ and $\eta \colon \emptystrand \to A$ make $A$ an associative unital algebra object in $\mathbf{C}$.
2. **Coalgebra structure and antipode:** The morphisms $\Delta \colon A \to A \otimes A$ and $\varepsilon \colon A \to \emptystrand$ make $A$ a coassociative counital coalgebra object.

   The antipode $S \colon A \to A$ is an *anti-automorphism of the whole structure*:

```tex
\[
\begin{aligned}
  S \circ \mu &= \mu \circ \beta_{A,A} \circ (S \otimes S),
  &\qquad \Delta \circ S &= (S \otimes S) \circ \beta_{A,A} \circ \Delta, \\
  S \circ \eta &= \eta,
  &\qquad \varepsilon \circ S &= \varepsilon, \\
  \lambda \circ S &= \lambda.
\end{aligned}
\]
```

   The antipode is not required to be an involution. The classical antipode of a group algebra $k[G]$, $g \mapsto g^{-1}$, squares to the identity, as does the antipode of every commutative or cocommutative Hopf algebra; the antipode of the Taft algebra $H_4$ does not.

3. **Frobenius relation:** The multiplication and the comultiplication satisfy $\Delta \circ \mu = (\mu \otimes \mathrm{id}_A) \circ \alpha^{-1} \circ (\mathrm{id}_A \otimes \Delta)$ and $\Delta \circ \mu = (\mathrm{id}_A \otimes \mu) \circ \alpha \circ (\Delta \otimes \mathrm{id}_A)$ as morphisms $A \otimes A \to A \otimes A$, where $\alpha$ is the associator in $\mathbf{C}$.
4. **Non-degeneracy:** Write $\mathrm{ev} = \lambda \circ \mu \colon A \otimes A \to \emptystrand$ for the bilinear pairing $\langle a, b \rangle_F = \lambda(\mu(a \otimes b))$. There is a morphism $\mathrm{coev} \colon \emptystrand \to A \otimes A$ satisfying both [snake identities](#def:snake-identity):

```tex
\[
\begin{aligned}
(\mathrm{id}_A \otimes \mathrm{ev}) \circ (\mathrm{coev} \otimes \mathrm{id}_A) &= \mathrm{id}_A, \\
(\mathrm{ev} \otimes \mathrm{id}_A) \circ (\mathrm{id}_A \otimes \mathrm{coev}) &= \mathrm{id}_A,
\end{aligned}
\]
```

   each read modulo the unitors and the associator of $\mathbf{C}$.

5. **Self-duality:** The pair $(\mathrm{ev}, \mathrm{coev})$ *exhibits* $A$ as its own dual.
