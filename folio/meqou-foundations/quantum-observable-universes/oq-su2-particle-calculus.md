*Let $R$ be a commutative ring, $q \in R^\times$, and $V$ a right comodule of the coordinate algebra $\mathcal{O}_q(\mathrm{SU}(2))$ of the [quantum gauge group](#def:quantum-gauge-group), with coaction $v \mapsto v_{(0)} \otimes v_{(1)}$. A functional $\varphi$ on $\mathcal{O}_q(\mathrm{SU}(2))$ acts on $V$ by $v \mapsto v_{(0)}\,\varphi(v_{(1)})$. Let $\chi$ be the character with values $(q^{-1}, 0, 0, q)$ on $(\alpha, \beta, \gamma, \delta)$, and let $\varphi_+$ and $\varphi_-$ be the functionals with*

$$
  \varphi_\pm(xy) = \varphi_\pm(x)\,\chi(y) + \varepsilon(x)\,\varphi_\pm(y), \qquad \varphi_+(\alpha, \beta, \gamma) = (0, 1, 0), \qquad \varphi_-(\alpha, \beta, \gamma) = (0, 0, 1) .
$$

*Let $k$, $X_+$ and $X_-$ be the operators by which $\chi$, $\varphi_+$ and $\varphi_-$ act on $V$. Suppose that multiplication by $q - q^{-1}$ is injective on the endomorphisms of $V$ and that $\partial$ is an endomorphism with $(q - q^{-1})\,\partial = 1 - k$. Put $e = 2X_+$ and $f = 2X_-$. Then $\partial, e, f$ satisfy the two laws of [the three-dimensional calculus](#thm:woronowicz-3d-kostant-quillen-bismut-spinor) at $q_2 = q$, their weight is $k$, and they satisfy the third relation*

$$
  q^{-1} ef - q\, fe = 4\,\partial\,(1 + k) .
$$

The functionals $\varphi_\pm$ exist, and their values and [the twisted product rule](#lem:oq-su2-twisted-derivation-relations) determine them. No quantum group is assumed: its operators come from the coaction. In the [universe of all comodules](#thm:comodule-universe) of $\mathcal{O}_q(\mathrm{SU}(2))$ the element $q^2 - 1$ is a unit, so $\partial = (1 - k)/(q - q^{-1})$ exists on every object. There [the square of the $q$-Kostant operator](#prop:q-kostant-square-casimir) is one plus a Casimir times the total weight for every object, without a further hypothesis.

This is a property of that universe, not of every quantum observable universe. In the [model built from a dihedral group](#prop:quantum-observable-universe-exists) the coaction is $x \mapsto 1 \otimes x$, so every functional acts by a scalar and no operator raises a weight.

*Example.* On $V = R^2$ with $e_j \mapsto \sum_i e_i \otimes u_{ij}$, where $(u_{ij})$ has the rows $(\alpha, \beta)$ and $(\gamma, \delta)$, the operator $k$ has the entries $q^{-1}, q$, the operator $X_+$ sends $e_1$ to $e_0$, and $X_-$ sends $e_0$ to $e_1$. The left side of the third relation is $4q^{-1}$ on $e_0$ and $-4q$ on $e_1$. The right side is $4(1 - q^{-2})/(q - q^{-1})$ and $4(1 - q^2)/(q - q^{-1})$, which are the same.
