The idea is that closing one strand turns a cap followed by a cup into a straight strand. So the closure of a word can be computed one strand at a time, by the same rule that determines the Markov trace. Write $\delta = q + q^{-1}$.

**Crossings.** Since $e_i^2 = \delta e_i$,
$$
  (q - e_i)(q^{-1} - e_i) = 1 - (q + q^{-1}) e_i + \delta e_i = 1 ,
$$
and the same holds in the other order. This is item 1. The Temperley–Lieb relations $e_i e_{i \pm 1} e_i = e_i$, and $e_i e_j = e_j e_i$ for $|i - j| \ge 2$, give the braid relations for the elements $q - e_i$. They also satisfy $(\sigma - q)(\sigma + q^{-1}) = 0$. So $\sigma_i \mapsto q - e_i$ extends to an algebra map $\pi_n \colon H_{n+1}(q) \to \mathrm{End}(V^{\otimes (n+1)})$, and $\langle w \rangle = \pi_n(w)$.

**Closing one strand.** Let $Y$ be the tensor power on the remaining strands. Three facts hold.

- What happens on the other strands passes out: $\mathrm{cl}\bigl((\mathrm{id}_V \otimes b) \circ f \circ (\mathrm{id}_V \otimes a)\bigr) = b \circ \mathrm{cl}(f) \circ a$. This is the interchange law.
- $\mathrm{cl}(\mathrm{id}) = \delta$: the closed strand is a loop.
- $\mathrm{cl}(e_n) = \mathrm{id}$, where $e_n$ joins the closed strand to its neighbour. The strand now runs through a cup and a cap twice, and the two snake identities pull it straight.

The last two facts give $\mathrm{cl}(\sigma_n) = q \delta - 1 = q^2$.

**Item 2, by induction on $n$.** For one strand the closure is the loop $\delta$, and $\mathrm{tr}(1) = 1$. For the step, $H_{n+1}(q)$ is spanned by the elements $x$ and $x \sigma_n y$ with $x, y \in H_n(q)$. The elements $x$ and $y$ act on $Y$ only, so
$$
  \mathrm{cl}(\pi(x)) = \delta\, \pi(x), \qquad \mathrm{cl}(\pi(x \sigma_n y)) = q^2\, \pi(xy) .
$$
By the induction hypothesis, closing the remaining $n$ strands gives $\delta^{n+1}\, \mathrm{tr}(x)$ and $q^2 \delta^n\, \mathrm{tr}(xy)$. On the other side, $\mathrm{tr}(x \sigma_n y) = \mathrm{tr}(yx \sigma_n) = z\, \mathrm{tr}(xy)$ and $z \delta = q^2$. So both agree with $\delta^{n+1}\, \mathrm{tr}$. The same spanning set shows that there is at most one family $\mathrm{tr}$; that one exists is [the ring-level Markov trace](#thm:markov-trace-ring-level).

**Item 3.** The trace $\mathrm{tr}$ and the Jones polynomial are related by
$$
  V(\hat w) = \delta^{\,n}\, q^{-2 \omega(w)}\, \mathrm{tr}(w) ,
$$
by [the theorem on the Jones–Markov trace](#thm:jones-markov-trace). To see why, note that the right side is unchanged by the two Markov moves: conjugation, since $\mathrm{tr}(xy) = \mathrm{tr}(yx)$, and adding a strand with one crossing, since $\delta z = q^2$ and $\delta\,(z - (q - q^{-1})) = q^{-2}$. It satisfies the skein relation because $\sigma_i - \sigma_i^{-1} = q - q^{-1}$. The skein relation and the value on the unknot determine $V$ on closed braids when $q - q^{-1}$ is not a zero divisor. Putting this into item 2 gives item 3. $\square$
