In a commutative algebra the product of two elements does not change when one of them is moved once around the other. The twist measures this motion. So a pair of summands whose twists do not cancel cannot multiply into the unit object. Then the projection to the unit object is a morphism of algebras, and separability turns it into an isomorphism.

*Step 1: summands see each other only when their twists cancel (item 3).* Let $u : X \to B$ and $v : Y \to B$ be morphisms, let the twists of $X$ and $Y$ be the scalars $t$ and $s$, and let $e : B \to \emptystrand$ be any morphism. Put
$$f = e \circ \mu \circ (u \otimes v) : X \otimes Y \to \emptystrand.$$
Since $\mu$ is commutative, $f$ does not change when it is composed with the double braiding of $X$ and $Y$. The twist of $X \otimes Y$ is the double braiding times $ts$, and the twist of $\emptystrand$ is the identity. The twist is natural, so $f = ts\, f$. If $ts - 1$ is invertible, then $f = 0$.

The same argument for a single object shows that there are no nonzero morphisms $X_a \to \emptystrand$ or $\emptystrand \to X_a$. For this $t_a - 1$ must be invertible, and it is, because it divides $t_a^2 - 1$.

*Step 2: the projection to the unit object is a morphism of algebras.* Write $\mathrm{id}_B = \eta\, e + \sum_a i_a r_a$ with $e : B \to \emptystrand$, $r_a : B \to X_a$ and $i_a : X_a \to B$. By step 1, $e\, i_a = 0$ and $r_a \eta = 0$. Hence $\eta = \eta\, (e\, \eta)$, and by hypothesis $e\, \eta = \mathrm{id}_{\emptystrand}$. In the same way every morphism $x : \emptystrand \to B$ is equal to $\eta\, (e\, x)$.

We claim that $e \circ \mu = e \otimes e$. Two morphisms out of $B \otimes B$ are equal if they agree after composition with $\eta$ or some $i_a$ in the first factor, and with $\eta$ or some $i_b$ in the second. If one of the two is $\eta$, both sides reduce to $e$ on the other factor. For $i_a$ and $i_b$ the right side is $0$, and the left side is $0$ by step 1.

*Step 3: separability.* By step 2, $\emptystrand$ is a $B$-module through $e$, and $e : B \to \emptystrand$ is a morphism of modules. A separable algebra makes every morphism in the category into a morphism of modules: insert the section $\sigma : B \to B \otimes B$, applied to the unit, on both sides. Doing this with $\eta : \emptystrand \to B$ gives a morphism of modules $z : \emptystrand \to B$ with $e\, z = e \circ \mu \circ \sigma \circ \eta = e\, \eta = \mathrm{id}_{\emptystrand}$. By step 2, $z = \eta\,(e\, z) = \eta$. So $\eta$ itself is a morphism of modules. This means $b = b \cdot 1 = \eta(e(b))$ for every $b$, that is, $\eta\, e = \mathrm{id}_B$. Together with $e\, \eta = \mathrm{id}_{\emptystrand}$ this proves item 3.

*Step 4: the Temperley–Lieb category (item 1).* The identity
$$A^{2n}\,(A^2 - A^{-2})\,[n] = A^{4n} - 1$$
shows that every quantum integer $[n]$ with $n \geq 1$ is invertible. So $V_l$ exists for every $l$. For $l \geq 1$ we have $V_l \otimes V_1 \cong V_{l+1} \oplus V_{l-1}$. Hence the identity of every tensor power of $V_1$, and of every object, is a sum of morphisms that factor through some of the $V_l$. In the identity of $B$, the terms through $V_0 = \emptystrand$ factor through $\eta$, by the hypothesis on $B$. The other terms go through $V_l$ with $l \geq 1$.

It remains to check the twists. Let $a, b \geq 1$ and $x = \theta_a \theta_b$. Since $\iota^4 = 1$,
$$x^4 = A^{4N}, \qquad N = a(a+2) + b(b+2) \geq 1.$$
So $x^4 - 1$ is invertible, and $x - 1$ divides it. Now item 3 applies.

*Step 5: direct sums (item 2).* Let $i_0 : \emptystrand \to B$ and $r_0 : B \to \emptystrand$ be the inclusion and the projection of $V_0$. By step 1 there are no nonzero morphisms $\emptystrand \to V_l$ for $l \geq 1$, so $\eta = c\, i_0$ for the scalar $c = r_0\, \eta$. Multiplying $i_0$ by the unit $\eta$ gives $i_0$ back. Hence $c$ times $d = r_0 \circ \mu \circ (i_0 \otimes i_0)$ is $1$, and $c$ is invertible. So $\eta$ generates the morphisms $\emptystrand \to B$ freely, and it is an isomorphism as before. A summand $V_l$ with $l \geq 1$ would give a morphism $V_l \to B \cong \emptystrand$. It is zero, so $\mathrm{id}_{V_l} = 0$. But the endomorphisms of $V_l$ are $K \cdot \mathrm{id}$, freely, and so $K = 0$.
