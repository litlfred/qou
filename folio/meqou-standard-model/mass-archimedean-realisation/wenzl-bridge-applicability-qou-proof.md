The loop value forces the crossing to be Kauffman's, and a Kauffman crossing is a Hecke generator up to a scalar. The closure of a braid then has the Markov property by a picture: the last crossing is a curl. What takes an argument is that the closure is *cyclic*, since nothing in the hypotheses says so. The proof avoids the question. It compares the closure with a Markov trace that is known to exist.

**Items 1 and 2.** The [theorem on the crossing](#meqou-foundations:thm:crossing-from-loop-value) gives fullness, the unit $a$ with $\beta_{V,V} = a + a^{-1} e$, the twist $a^3$ and $\delta = -(a^2 + a^{-2})$. Then $g = a\,\beta_{V,V} = a^2 + e$. Since $e^2 = \delta e$,
$$
  g^2 = a^4 + (2a^2 + \delta)\, e = a^4 + (a^2 - a^{-2})\, e = (a^2 - a^{-2})\, g + 1 .
$$
The braid relations are homogeneous, so they hold for $g$ as they do for $\beta$, and $\rho_n$ exists.

**Closing one strand.** For $f \in \mathrm{End}(Y \otimes V)$ let $\varepsilon(f) \in \mathrm{End}(Y)$ be the closure of the last strand. It is $R$-linear, and three rules follow by sliding maps along the strands:

- a map $h$ of $Y$ passes through, $\varepsilon((h \otimes 1) f) = h\,\varepsilon(f)$ and $\varepsilon(f (h \otimes 1)) = \varepsilon(f)\, h$;
- the closure of the identity is a loop, $\varepsilon(1) = \delta$;
- the closure of $e$ on the last two strands is the identity. The picture is a strand with two bends, which the two snake identities straighten.

So the closure of $g = a^2 + e$ on the last two strands is $a^2 \delta + 1 = -a^4$. Divided by $\delta$ it is
$$
  \frac{a^4}{a^2 + a^{-2}} = \frac{a^6}{a^4 + 1} = \frac{q^3}{q^2 + 1} = z .
$$

**A Markov trace exists.** Since $q^2 + 1 = -q\delta$ is a unit, the [Jimbo model](#prop:wenzl-bridge-jimbo-model) for $d = 2$ has a normalised Markov trace $M$ with parameter $z$.

**Item 3.** We show $M_n(x) = \delta^{-(n+1)} \mathrm{cl}(\rho_n(x))$ by induction on $n$. For $n = 0$ the algebra is $R$, and both sides are $1$ at $x = 1$, because the closure of one strand is $\delta$. For the step, $H_{n+2}$ is spanned by the elements $w$ and $w \sigma t$, where $w, t \in H_{n+1}$ and $\sigma$ is the last generator. Close the last strand first.

- For $w$ the closure is $\delta\,\rho_n(w)$, so after division by one more factor $\delta$ the right side is the one for $w \in H_{n+1}$. The same holds for $M$, because $M$ is compatible with the inclusions.
- For $w \sigma t$ the maps $\rho_n(w)$ and $\rho_n(t)$ pass through, and the closure is $z\delta\, \rho_n(w)\rho_n(t) = z \delta\, \rho_n(wt)$. By induction the right side is $z\,M_n(wt)$. The trace $M$ is cyclic, so $M_{n+1}(w \sigma t) = M_{n+1}(t w \sigma) = z\,M_n(tw) = z\, M_n(wt)$.

The two sides agree on a spanning set and are linear, so they are equal. The argument used only that $M$ is some Markov trace with parameter $z$. So every such trace is the normalised closure, there is only one, and the closure is cyclic because $M$ is. $\square$
