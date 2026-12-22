The idea is that the involution on the ring is a ring map that fixes the integers, so it commutes with evaluating any integer Laurent polynomial.

**Step 1: substituting $q^{-1}$ is evaluating at the inverse.** Substituting $q \mapsto q^{-1}$ into $f$ and then evaluating at $z$ gives the same result as evaluating $f$ at $z^{-1}$. It is enough to check this on a single term $a\,q^n$, which becomes $a\,q^{-n}$ and evaluates to $a z^{-n} = a (z^{-1})^n$. Both sides are additive, so the identity holds for every $f$ (Lean `eval₂_invert`).

**Step 2: a ring map commutes with evaluation.** For any ring map $g$, applying $g$ to the value $f(z)$ gives the value of $f$ with coefficients moved by $g$, at the point $g(z)$. Again it is enough to check a single term, where it says $g(a z^n) = g(a)\,g(z)^n$ (Lean `map_eval₂`).

**Step 3: the involution fixes the coefficients.** In a commutative ring the involution $x \mapsto \bar x$ is a ring map, and every ring map fixes the integers, so $\bar a = a$ for $a \in \mathbb{Z}$. By Step 2, $\overline{f(z)} = f(\bar z) = f(z^{-1})$, using the hypothesis $\bar z = z^{-1}$. By Step 1 this is the value of $f(q^{-1})$ at $z$, which is the mirror's value under the statement's hypothesis that mirroring sends $f(q)$ to $f(q^{-1})$ (Lean `eval_invert_unit_circle`).

**Step 4: equal modulus.** Write $w = f(z)$. The mirror's value is $\bar w$, and $\bar w \cdot \overline{\bar w} = \bar w\, w = w \bar w$ (Lean `mirror_same_modulus`). Over $\mathbb{C}$, this says $|f(z^{-1})|^2 = |f(z)|^2$.

The argument never divides. It holds in any commutative ring with an involution, and $\mathbb{C}$ with complex conjugation is one example.
