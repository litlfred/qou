Let $\Omega$ be an associative ring of differential forms with an additive map $d$, let $\tau \colon \Omega \to R$ be additive, with values in a commutative ring, and let $\Omega^1 \subset \Omega$ be the set of allowed variations. Let $A \in \Omega$ be a potential, $F = dA + A A$ its curvature and $G = \star_q F$. For a sign $s = \pm 1$ and an element $\theta(A) \in \Omega$ suppose that for all $a \in \Omega^1$

- $d(a\,G) = da\,G - a\,dG$ and $\tau(d(a\,G)) = 0$;
- $\tau(A\,a\,G) = s\,\tau(a\,G\,\theta(A))$: passing $A$ through $\tau$ costs a sign and a twist.

Let $a \mapsto \tau(a J)$ be the first-order change of all the other terms of the action, and suppose that the element on the left of the equation below is zero if its product with every $a \in \Omega^1$ has $\tau$ equal to zero. Then
$$
  2\,\tau\bigl((da + A a + a A)\,G\bigr) + \tau(a J) = 0 \quad \text{for all } a \in \Omega^1
$$
if and only if
$$
  2\,\bigl( dG + A\,G + s\,G\,\theta(A) \bigr) + J = 0 .
$$

If the pairing $(x, y) \mapsto \tau(x \star_q y)$ is symmetric, the first line is the first-order change of $\tau(F \star_q F)$ plus that of the other terms. The usual covariant derivative is $dG + A G + s\,G A$, so the twist adds exactly $s\,G\,(\theta(A) - A)$. For $\theta(A) = A$, which includes $q = 1$, the equation is $2\,d_\nabla \star_q F = -J$.

**The twist is there for $q \ne 1$.** In the quantum plane, with one-forms $e_1, e_2$ and $e_1^2 = e_2^2 = 0$, $e_2 e_1 = -q^{-1} e_1 e_2$, the twist is $e_1 \mapsto q\,e_1$, $e_2 \mapsto q^{-1} e_2$. For the constant potential $A = e_1 + e_2$ the untwisted equation $d_\nabla \star_q F = 0$ holds, but the action changes under $A \mapsto A + t\,e_1$ by $c\,(1 - q^{-1})^2 (2t + t^2)$, with $c$ the normalisation of $\star_q$. So the untwisted equation is not the equation of motion there.

Formal statements: [the plane and the counterexample](../../quantum-observable-universe/lean/QOU/Core/QuantumPlaneYangMills.lean).

**Historical note.** The classical equation is due to Yang and Mills \cite{yang-mills1954}. Ronald Shaw found the same theory independently at Cambridge, and it appeared only as a chapter of a thesis \cite{shaw1956thesis}.
