Only the top group $\mathrm{Ext}^3_{A^e}(A, N)$ has to be computed. The lower groups vanish on projective bimodules, and this forces them to be the derived functors of the top one.

One uses the elements $b, c, a$ of $A^e$ and the free resolution of $A$ of length $3$ from the [proof of the theorem on the rigid dualizing complex](#prf:rigid-dualizing-oq-su2).

**The twisted quotient.** For a bimodule $N$ let
$$
Q(N) = N \big/ \langle\, u\,n - n\,\nu(u) : u \in A,\ n \in N \,\rangle .
$$
This is the quotient of $N^\nu$ by its commutators. The functor $N \mapsto N^\nu$ is restriction of scalars along the automorphism $u \otimes v \mapsto u \otimes \nu(v)$ of $A^e$. So it is an exact equivalence of categories, and it carries projective resolutions of $N$ to projective resolutions of $N^\nu$. Hence the left derived functors of $Q$ are $L_jQ(N) = H_j(A, N^\nu)$.

By item 4 of [the theorem on the rigid dualizing complex](#thm:rigid-dualizing-oq-su2), $Q(N) \cong \mathrm{Ext}^3_{A^e}(A, N)$, naturally in $N$. Since $\mathrm{Ext}^4_{A^e}(A, -) = 0$, the long exact sequence shows that this functor is right exact. One computes its derived functors.

**Projective coefficients.** *For a projective $A^e$-module $P$ one has $\mathrm{Ext}^i_{A^e}(A, P) = 0$ for $i \le 2$.* On $A^e$ the sequence $b, c, a - q^2$ is regular for left multiplication. The three conditions of regularity can be checked in each coordinate, so the sequence is regular on every free module. They pass to direct summands, so it is regular on $P$. Applying $\mathrm{Hom}_{A^e}(\,\cdot\,, P)$ to the resolution gives the complex
$$
P \to P^3 \to P^3 \to P,
$$
whose first map is $t \mapsto (bt, ct, (a - 1)t)$. Regularity makes it exact except at the last term, by the argument that was used for $P = A^e$.

**The shift.** Let $\cdots \to P_1 \to P_0 \to N \to 0$ be a projective resolution of the bimodule $N$. Put $K_0 = N$ and let $K_{n+1}$ be the image of $P_{n+1} \to P_n$, so that there are exact sequences
$$
0 \to K_{n+1} \to P_n \to K_n \to 0 .
$$
Write $E^i(\,\cdot\,)$ for $\mathrm{Ext}^i_{A^e}(A, \,\cdot\,)$. As $E^i(P_n) = 0$ for $i \le 2$, the long exact sequences give isomorphisms
$$
E^0(K_n) \cong E^1(K_{n+1}), \qquad E^1(K_n) \cong E^2(K_{n+1}),
$$
and an isomorphism
$$
E^2(K_n) \;\cong\; \ker\bigl(E^3(K_{n+1}) \to E^3(P_n)\bigr). \tag{1}
$$

**The derived functors.** Let $j \ge 1$ and $n = j - 1$. One computes $L_jQ(N)$ as the homology of the complex $E^3(P_\bullet)$ at $P_{n+1}$. Since $E^3$ is right exact, the sequence
$$
E^3(P_{n+2}) \to E^3(P_{n+1}) \to E^3(K_{n+1}) \to 0
$$
is exact. The map $E^3(P_{n+1}) \to E^3(P_n)$ factors through $E^3(K_{n+1})$. So the homology at $P_{n+1}$ is the kernel of $E^3(K_{n+1}) \to E^3(P_n)$, and by (1)
$$
L_{n+1}Q(N) \;\cong\; E^2(K_n). \tag{2}
$$

**Item 1.** For $j = 0$ one has $L_0Q = Q$, because $Q$ is right exact, and $Q \cong E^3$. For $1 \le j \le 3$ one goes down the shifts from (2):
$$
L_jQ(N) \;\cong\; E^2(K_{j-1}) \;\cong\; E^{2-(j-1)}(K_0) = E^{3-j}(N).
$$
With $L_jQ(N) = H_j(A, N^\nu)$ and $i = 3 - j$ this is item 1.

*Naturality.* A map $N \to N'$ lifts to a map of projective resolutions, which induces maps $K_n \to K'_n$ and maps of the short exact sequences. The connecting maps of the long exact sequences commute with these maps, because the class in $\mathrm{Ext}^1$ of a short exact sequence is natural. The map $L_jQ(N) \to E^3(K_j)$ is natural too. Both sides of the isomorphism embed in $E^3(K_j)$, so the isomorphism is natural, and it does not depend on the choice of the lift.

**Item 2.** Let $j > 3$ and $n = j - 1 \ge 3$. By (2) and the shifts, $L_jQ(N) \cong E^2(K_n) \cong E^0(K_{n-2})$. As $n - 2 \ge 1$, the module $K_{n-2}$ is a submodule of the projective module $P_{n-3}$, and $E^0(K_{n-2}) \subseteq E^0(P_{n-3}) = 0$. So $H_j(A, N^\nu) = 0$ for every $N$, and every bimodule is of the form $N^\nu$. $\square$
