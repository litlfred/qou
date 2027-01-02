The object $g = L_k$ is its own inverse, so $\emptystrand \oplus g$ is a twisted version of the group algebra of $\mathbb{Z}/2$. The only possible obstruction is the associativity of $\varphi$ on $g \otimes g \otimes g$, and the hexagon axiom removes it when $g$ braids trivially with itself.

*Step 1: the objects are simple.* Put $h(i, j) = \dim \operatorname{Hom}(L_i, L_j)$. The functor $X \mapsto X \otimes L_1$ is its own adjoint, because $L_1$ is self-dual. The fusion rules therefore give
$$
h(i+1, j) + h(i-1, j) = h(i, j+1) + h(i, j-1), \tag{1}
$$
where $h$ vanishes when an index is $-1$ or $k+1$. The row $h(0, j) = \delta_{0j}$ is given. The recursion (1) determines the other rows from it, and $\delta_{ij}$ is a solution. So $h(i, j) = \delta_{ij}$. An object whose endomorphisms are the scalars has no idempotents except $0$ and $1$.

*Step 2: $L_k$ is its own inverse.* Fix an object $X$ and put $d(a, b) = \dim \operatorname{Hom}(X, L_a \otimes L_b)$. The braiding moves $L_1$ past $L_b$, so $L_a \otimes L_1 \otimes L_b \cong L_a \otimes L_b \otimes L_1$, and $d$ satisfies the recursion (1). Hence
$$d(a+1, a+1) - d(a+2, a) = d(a, a) - d(a+1, a-1),$$
so this difference does not depend on $a$. At $a = -1$ the left side is $d(0,0)$. For $a + 1 = k$ it is $d(k, k)$, because $L_{k+1} = 0$. So
$$\dim \operatorname{Hom}(X, L_k \otimes L_k) = \dim \operatorname{Hom}(X, \emptystrand).$$
For $X = L_k \otimes L_k$ this gives $\dim \operatorname{End}(L_k \otimes L_k) = \dim \operatorname{Hom}(L_k \otimes L_k, \emptystrand) = \dim \operatorname{End}(L_k) = 1$. The evaluation $\varphi$ is not zero, because the duality identity for $L_k$ would then make $\mathrm{id}_{L_k}$ zero. Let $f$ be a generalised inverse of $\varphi$. Then $f\varphi$ and $\varphi f$, in either order of composition, are nonzero idempotents of objects with scalar endomorphisms, so both are identities. This proves part 1.

*Step 3: associativity.* Let $\varphi : g \otimes g \to \emptystrand$ be a morphism in a braided category with $c_{g,g} = \mathrm{id}$. The braiding is natural, so moving $g$ past $g \otimes g$ and then applying $\varphi$ is the same as applying $\varphi$ first and moving $g$ past $\emptystrand$, which does nothing. By the hexagon axiom the braiding of $g$ with $g \otimes g$ is composed of two copies of $c_{g,g}$, so it is the identity up to the associativity constraint. Therefore
$$
\varphi \otimes \mathrm{id}_g = \mathrm{id}_g \otimes \varphi \tag{2}
$$
as morphisms $g \otimes g \otimes g \to g$. On $\emptystrand \oplus g$ define the multiplication by the unit constraints on $\emptystrand \otimes \emptystrand$, $\emptystrand \otimes g$ and $g \otimes \emptystrand$, and by $\varphi$ on $g \otimes g$. The unit laws hold by definition. Associativity can be tested on the eight summands of $(\emptystrand \oplus g)^{\otimes 3}$. If one of the three factors is $\emptystrand$, it follows from the unit laws, and on $g \otimes g \otimes g$ it is (2).

*Step 4: commutativity.* Commutativity can be tested on four summands. It holds on the three that contain $\emptystrand$, because the braiding with the unit is trivial. On $g \otimes g$ it says $\varphi\, c_{g,g} = \varphi$. This holds when $c_{g,g} = \mathrm{id}$, and for an isomorphism $\varphi$ only then.

*Step 5: separability.* Put
$$e = \tfrac12 \left( 1 \otimes 1 + \varphi^{-1} \right) : \emptystrand \to A \otimes A, \qquad A = \emptystrand \oplus g.$$
The multiplication sends $e$ to $\frac12(1 + 1) = 1$. The element is also central, $a e = e a$ for $a$ in $A$. For $a$ in $\emptystrand$ this is clear. For $a$ in $g$ the product $a e$ is $\frac12(a \otimes 1 + 1 \otimes a)$: the first summand of $e$ gives $a \otimes 1$, and in the second one (2) turns $\varphi$ applied to $a$ and the first half of $\varphi^{-1}$ into $1 \otimes a$. In the same way $e a = \frac12(1 \otimes a + a \otimes 1)$. So $a \mapsto a e$ is a morphism of bimodules, and it is a section of the multiplication since $a e \mapsto a \cdot 1 = a$.

With part 1, steps 3 to 5 prove part 2. By step 1, $\dim \operatorname{Hom}(\emptystrand, A) = 1 + 0$.

*Step 6: the braiding.* By step 2, $c_{L_k, L_k} = u \cdot \mathrm{id}$ for a scalar $u$. Its partial trace is $u$ times the quantum dimension of $L_k$ times $\mathrm{id}_{L_k}$, which is $u \cdot \mathrm{id}_{L_k}$ by hypothesis. If it equals $\mathrm{id}_{L_k}$, then $u = 1$, because $L_k \neq 0$. This proves part 3.

*Step 7: the Temperley–Lieb category.* Over a commutative ring $R$ dimensions of morphism spaces are not available, so the hypotheses are checked directly. The fusion rules for $V_k \otimes V_k$ leave the single summand $V_0 = \emptystrand$, which gives an isomorphism $\varphi : V_k \otimes V_k \to \emptystrand$. Since the endomorphisms of $\emptystrand$ are the scalars, $c_{V_k, V_k} = u \cdot \mathrm{id}$. The partial trace of $c_{X,X}$ is the twist of $X$ in every ribbon category, because closing one strand of a crossing gives a curl. So the twist of $V_k$ is $u\,[k+1]$.

The quantum dimension $[k+1]$ is $1$. Indeed $(A^2 - A^{-2})[k+1] = A^{2(k+1)} - A^{-2(k+1)}$. As $k$ is even, $A^{2(k+2)} = -1$, so the right side is $-A^{-2} + A^2$, and $A^2 - A^{-2}$ is invertible. The twist is also $1$: for $k = 4m$,
$$\iota^{k^2} A^{k(k+2)} = (\iota^2)^{8m^2} \left(A^{2(k+2)}\right)^{2m} = 1.$$
Hence $u = 1$ and $c_{V_k, V_k} = \mathrm{id}$.

It remains to see that $V_0 \oplus V_k$ is an object of the category. Both $V_0$ and $V_k$ occur in $V_{k/2} \otimes V_{k/2}$, and there are no nonzero morphisms between them. So the sum of the two projections is an idempotent, and its image is the direct sum. Steps 3 to 5 now apply. $\blacksquare$
