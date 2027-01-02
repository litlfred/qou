Let $K$ be a commutative ring and let $q \in K$ be a unit such that $q + q^{-1}$ is also a unit. Let $\mathbf{C}$ be a $K$-linear monoidal category, and let $V$ be an object with a cup $\mathrm{coev} \colon \mathbf{1} \to V \otimes V$ and a cap $\mathrm{ev} \colon V \otimes V \to \mathbf{1}$ that satisfy both [snake identities](#def:snake-identity), with loop value $\mathrm{ev} \circ \mathrm{coev} = q + q^{-1}$. Nothing else is given: no braiding, no trace and no transcription functor.

Put $e = \mathrm{coev} \circ \mathrm{ev}$. Number the strands of $V^{\otimes (n+1)}$ from the right, and let $e_i$ be $e$ on the strands $i$ and $i + 1$.

- **A crossing** is drawn with the identity and with a cap followed by a cup:
$$
  \sigma_i \;\mapsto\; q - e_i, \qquad \sigma_i^{-1} \;\mapsto\; q^{-1} - e_i .
$$
A word $w$ in the letters $\sigma_1^{\pm 1}, \dots, \sigma_n^{\pm 1}$ then becomes an endomorphism $\langle w \rangle$ of $V^{\otimes (n+1)}$.
- **Closing a strand** of $f \colon V \otimes Y \to V \otimes Y$ joins its two ends with a cup below and a cap above:
$$
  \mathrm{cl}(f) = (\mathrm{ev} \otimes \mathrm{id}_Y) \circ (\mathrm{id}_V \otimes f) \circ (\mathrm{coev} \otimes \mathrm{id}_Y) \;\in\; \mathrm{End}(Y) .
$$
Closing all $n + 1$ strands of $\langle w \rangle$, from the left, gives a scalar $\mathrm{cl}^{\,n+1} \langle w \rangle \in \mathrm{End}(\mathbf{1})$.

*Then:*

1. *(crossings) The images of $\sigma_i$ and $\sigma_i^{-1}$ are inverse to each other.*
2. *(the Markov trace) For every word $w$,*
$$
  \mathrm{cl}^{\,n+1} \langle w \rangle = (q + q^{-1})^{\,n+1}\, \mathrm{tr}(w) .
$$
*Here $\mathrm{tr}$ is the Markov trace at $z = q^3/(q^2 + 1)$: the only family of $K$-linear maps on the Hecke algebras $H_{n+1}(q)$ with $\mathrm{tr}(1) = 1$, $\mathrm{tr}(xy) = \mathrm{tr}(yx)$ and $\mathrm{tr}(x \sigma_n) = z\, \mathrm{tr}(x)$ for $x$ on the first $n$ strands.*
3. *(the Jones polynomial) If $q - q^{-1}$ is not a zero divisor, then*
$$
  \mathrm{cl}^{\,n+1} \langle w \rangle = (q + q^{-1})\, q^{2 \omega(w)}\, V(\hat w) ,
$$
*where $\hat w$ is the closed braid, $\omega(w)$ is the number of positive letters minus the number of negative letters, and $V$ is the Jones polynomial at $t = q^{-2}$, $\sqrt t = -q^{-1}$: the link invariant that is $1$ on the unknot and satisfies $q^2 V_+ - q^{-2} V_- = (q - q^{-1}) V_0$.*

**Where each piece comes from.** The loop value is the only number in the data. It gives $q$, up to the exchange of $q$ and $q^{-1}$, as in the [aether ring](#def:aether-parameter). The snake identities give the [Temperley–Lieb relations](#prop:tl-relations-from-self-dual-strand), and these make the crossings braid. The weight $z$ is not chosen either: a kink, that is a crossing with one strand closed, has the value $q(q + q^{-1}) - 1 = q^2$, and $z = q^2/(q + q^{-1})$.

The trace property is a result, not an assumption. The order in which the strands are closed is fixed, and nothing in the data says that $\mathrm{cl}^{\,n+1}(xy) = \mathrm{cl}^{\,n+1}(yx)$. For endomorphisms that come from braids it follows from item 2.

The factor $q^{2\omega(w)}$ is the framing. Each kink multiplies the closed strand by $q^{\pm 2}$, so $\mathrm{cl}^{\,n+1} \langle w \rangle$ depends on the band that follows the knot, and $V$ is what remains when this factor is taken out. The same trace, with its values on the blocks of the Hecke algebra, is studied in [the Jones–Markov trace](#thm:jones-markov-trace).
