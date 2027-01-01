*Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe) whose category is preadditive with biadditive $\otimes$, with multiplication $\mu \colon A \otimes A \to A$ and unit $\eta \colon \emptystrand \to A$. Put $\sigma = (\eta \otimes \mathrm{id}_A) \circ \lambda_A^{-1} \colon A \to A \otimes A$ and*

$$
  p \;=\; \mathrm{id}_{A \otimes A} - \sigma \circ \mu .
$$

*Then $p$ is idempotent and $\mu \circ p = 0$, and a morphism $f \colon X \to A \otimes A$ satisfies $\mu \circ f = 0$ if and only if $p \circ f = f$. Hence the object $\Omega^1(A) := (A \otimes A, p)$ of the Karoubi envelope $\mathrm{Kar}(\mathbf{C})$ represents the maps killed by $\mu$: for every object $X$ of $\mathbf{C}$, morphisms $X \to \Omega^1(A)$ in $\mathrm{Kar}(\mathbf{C})$ are exactly the morphisms $X \to A \otimes A$ killed by $\mu$.*

**Proof.** The left unit law says $\mu \circ \sigma = \mathrm{id}_A$, so $\sigma$ is a section of $\mu$ and $e = \sigma \circ \mu$ satisfies $e \circ e = \sigma \circ (\mu \circ \sigma) \circ \mu = e$. Then $p = \mathrm{id} - e$ is idempotent, $(\mathrm{id} - e)^2 = \mathrm{id} - 2e + e = \mathrm{id} - e$, and $\mu \circ p = \mu - \mu \circ \sigma \circ \mu = 0$. If $\mu \circ f = 0$ then $p \circ f = f - \sigma \circ \mu \circ f = f$; conversely $p \circ f = f$ gives $\mu \circ f = \mu \circ p \circ f = 0$. In $\mathrm{Kar}(\mathbf{C})$ a morphism $X \to (A \otimes A, p)$ is a morphism $f$ with $p \circ f = f$, which is the stated property. $\square$

Nothing here needs a fibre functor, a field, an abelian category or duals: subtraction of morphisms and the unit law suffice, which is why preadditivity is part of the jet-rigid hypothesis of this chapter. The [higher forms](#def:higher-forms) are built on this $\Omega^1(A)$.
