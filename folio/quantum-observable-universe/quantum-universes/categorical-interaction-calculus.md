Let $\mathbf{C}$ be a ribbon category, and let $\langle P \mid \varphi \rangle_n$ be the [interaction](#def:categorical-interaction) of $P \colon X \to X$ with a probe $\varphi \colon Y \to Y$ over $n$ meetings. For every integer $n$:

1. the interaction is the process followed by the action of the probe, $\langle P \mid \varphi \rangle_n = \varphi_X^{(n)} \circ P$;
2. the action of a probe is a natural endomorphism of the identity functor: $f \circ \varphi_X^{(n)} = \varphi_{X'}^{(n)} \circ f$ for every $f \colon X \to X'$;
3. only the conjugacy class of the probe matters: for an isomorphism $e \colon Y' \to Y$, the probes $\varphi$ and $e^{-1} \circ \varphi \circ e$ have the same action on every $X$;
4. with no meeting, the reading is the product of the two separate readings, $\operatorname{tr} \langle P \mid \varphi \rangle_0 = \operatorname{tr}(P)\, \operatorname{tr}(\varphi)$;
5. a strand joined by a cup to its own dual has no meeting time left, only turns of its own:

$$
  (\theta_X^{2n} \otimes \mathrm{id}_{X^{*}}) \circ T_{X, X^{*}}^{n} \circ \mathrm{coev}_X \;=\; \mathrm{coev}_X .
$$

By item 2 a probe is the same kind of object as the clock. In particular, when $\mathrm{End}(X)$ consists of scalars, a probe that goes around the whole of $X$ acts by one scalar, which depends on $X$ and not on a process inside it. Item 5 is the reason the definition closes the probe strand on itself. When the cup instead joins the probe strand to the particle strand, which requires $Y = X^{*}$, the meetings turn into turns of one strand and no relative time remains.
