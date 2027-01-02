Let $k$ be a commutative ring and $A = k[\mathbb{Z}/2]$ the group algebra, with generator $g$. Let $\Omega^1_u(A) = \ker(m \colon A \otimes_k A \to A)$ be the module of universal (noncommutative) differentials, an $A$-bimodule by $a \cdot \omega \cdot b = (a \otimes b)\,\omega$, and let $dg = 1 \otimes g - g \otimes 1 \in \Omega^1_u(A)$. Then $dg \cdot g = -\,g \cdot dg$, and the algebra map
$$
  H_4 \longrightarrow A \ltimes \Omega^1_u(A), \qquad G \mapsto (g, 0), \qquad X \mapsto (0, dg),
$$
given by [Sweedler's algebra](#prop:sweedler-hopf-algebra), part 3, is an isomorphism of $k$-algebras.

So Sweedler's Hopf algebra is the first noncommutative jet of the group algebra of $\mathbb{Z}/2$: the base $k[\mathbb{Z}/2]$ together with its universal differentials, multiplied as a square-zero extension. The commutative jet $(A \otimes A)/I^2$ of the [jet object](#lem:jet-prolongation-categorical-jet) replaces $\Omega^1_u(A) = I$ by $I/I^2$; here nothing is divided out.
