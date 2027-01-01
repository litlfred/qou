The proof has one idea: a unit is an element together with its inverse, and both glue.

For (1), restriction is a monoid map, so it sends units to units and inverses to inverses.

For (2), take units $x_a$ and $x_b$ that agree on $a \wedge b$. Their inverses also agree there, since restriction preserves inverses. Gluing in $M$ gives a unique $y$ on $a \vee b$ restricting to $x_a$ and $x_b$, and some $y'$ restricting to $x_a^{-1}$ and $x_b^{-1}$. The product $y y'$ restricts to $1$ on both $a$ and $b$, as does $1$. By uniqueness of gluing, $y y' = 1$, and in the same way $y' y = 1$. So $y$ is a unit, and it is the only one restricting to $x_a$ and $x_b$, because its underlying element is the only such element.

Part (3) holds by construction: the monoid presheaf has the same sets and the same restriction maps as $V$.

For (4), $u(-u - \delta) = -(u^2 + \delta u) = 1$, and likewise in the other order. So $u$ is a unit and $-u - \delta$ is its inverse. A root is determined by its underlying element, so the map is injective. Restriction is a ring map, so it commutes with taking this unit.

Part (5) combines the gluing of roots ([causal chirality sheaf](#prop:causal-chirality-sheaf)) with (2) applied through (3).
