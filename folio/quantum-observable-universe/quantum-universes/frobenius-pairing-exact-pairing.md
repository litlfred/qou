Let $\mathbf{C}$ be a monoidal category, $A$ and $A^{\vee}$ objects, $e \colon A^{\vee} \otimes A \to \emptystrand$ a morphism and $c \colon \emptystrand \to A \otimes A^{\vee}$ a morphism such that
$$
  (e \otimes \mathrm{id}_{A^{\vee}}) \circ \alpha^{-1} \circ (\mathrm{id}_{A^{\vee}} \otimes c) = \lambda^{-1}_{A^{\vee}} \circ \rho_{A^{\vee}}, \qquad (\mathrm{id}_A \otimes e) \circ \alpha \circ (c \otimes \mathrm{id}_A) = \rho^{-1}_A \circ \lambda_A .
$$
Then $(c, e)$ is an exact pairing between $A$ and $A^{\vee}$, so everything proved for a single exact pairing (uniqueness of duals up to isomorphism, transposes of morphisms, and so on) applies to it; $\mathbf{C}$ itself need not be rigid.

In the convention of the [snake identities](#def:snake-identity), where $\mathrm{ev} \colon V \otimes V^{\vee} \to \emptystrand$ and $\mathrm{coev} \colon \emptystrand \to V^{\vee} \otimes V$, these are the snake identities for $V = A^{\vee}$ with $V^{\vee} = A$: the pair exhibits $A$ as a right dual of $A^{\vee}$, equivalently $A^{\vee}$ as a left dual of $A$. Read with $e$ the [Frobenius pairing](#def:frobenius-pairing) and $A^{\vee} = A$, the hypotheses are the non-degeneracy condition of that definition. The statement itself uses nothing about $e$ beyond the two equations.
