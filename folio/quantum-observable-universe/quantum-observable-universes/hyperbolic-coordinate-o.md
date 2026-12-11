Let $K$ be a field, $q \in K^\times$ an [aether deformation parameter](#def:aether-parameter) with $q^2 + 1$ invertible, and write $[2] = q + q^{-1}$ and $h = q - q^{-1}$. The **:defterm[hyperbolic coordinate]{#hyperbolic-coordinate}** of $q$ is

$$
  o(q) = \frac{q^2 - 1}{q^2 + 1} = \frac{h}{[2]} .
$$

*Convention.* The coordinate $o$ is a rational function of $Q = q^2$, namely the Cayley coordinate $(Q-1)/(Q+1)$; the rapidity it belongs to is $\lambda = \ln q$, so that $o = \tanh\lambda$ at real $q > 1$. The coordinate $\hbar_q = 1 - q^{-1}$ of [the multiplicative formal group](#prop:aether-parameter-formal-group) uses $q$ itself. A rule written in $o$ therefore tracks $Q = q^2$, and a rule written in $\hbar_q$ tracks $q$.

The following identities hold over $K$ with the stated invertibility hypotheses and no real-only construct.

1. *Addition law.* If $2$ is invertible and $q^2+1$, $q'^2+1$, $(qq')^2+1$ are invertible, then $1 + o(q)\,o(q')$ is invertible and
$$
  o(qq') = \frac{o(q) + o(q')}{1 + o(q)\,o(q')} .
$$
So $o$ is a coordinate on $\mathbb{G}_m$ for the **hyperbolic formal group law** $F(x, y) = (x+y)/(1+xy)$, with identity $o(1) = 0$ and logarithm $\operatorname{artanh}$ at real $q > 1$.
2. *Cayley form.* $1 + o = q^2\,(1 - o)$, so $(1+o)/(1-o) = q^2$ whenever $1 - o$ is invertible.
3. *Factorisations.* $1 + o = 2q/[2]$ and $1 - o = 2/(q[2])$.
4. *The Markov parameter.* For $z_D = q^3/(q^2+1)$ one has $z_D = q\,(1+o)/2$.
5. *Bar-odd.* $o(q^{-1}) = -o(q)$.
6. *Relation to $\hbar$.* With $s = 1 - q^{-2} = \hbar_{q^2}$, one has $o = s/(2-s)$ and $s = 2o/(1+o)$. After inverting $2$ this change of coordinate carries the multiplicative law $s + t - st$ to the hyperbolic law, so the two formal group laws are isomorphic over $K[1/2]$.

**Proof.** Each identity is a rational-function identity in $q$ cleared of denominators under the stated hypotheses; for (1), $1 + o(q)o(q') = 2(q^2q'^2+1)/((q^2+1)(q'^2+1))$. $\square$

The bar-odd $o$ is a group-like coordinate, whereas $[n]_q$ is bar-even and has no single-valued addition law. The factor $z_D = q(1+o)/2$ is a group-like factor $q$ times a one-sided weight $(1+o)/2$; at $q = 1$ the weight is $1/2$. The reading of the one-sided weak-vertex factor as the Doppler factor of the rapidity $\ln q$ is the subject of PR 12509 and is cited here, not established.
