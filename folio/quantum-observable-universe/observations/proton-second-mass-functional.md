Write the [proton calibration identity](#conj:proton-borromean-assembly) in units of $m_e$ as

$$
  P(q) = P_2(q) + P_0, \qquad P_2(q) = \frac{2\,\mathrm{Vol}(4_1)\,F_{\mathrm{Bor}}(q)}{\hbar_q^{2}}, \qquad P_0 = -12,
$$

with $\hbar_q = 1 - q^{-1}$ and $F_{\mathrm{Bor}}$ the [Borromean observable](#def:f-bor-borromean-observable). Call a map from braid words to masses a **second mass functional** when $\hbar_q^{2}$ times it tends to a nonzero multiple of $m_e$ as $q \to 1$: its pole at $q = 1$ has order exactly two. The rest masses of the [ruled mass tower](#rem:mtower-assumed-principles) have pole order at most one there.

**Proposition.** Let $1 < q \le 21/20$.

1. $\hbar_q^{2} P(q) = 2\,\mathrm{Vol}(4_1)\,F_{\mathrm{Bor}}(q) - 12\,\hbar_q^{2}$, and at $q = 1$ this equals $12\,\mathrm{Vol}(4_1) \neq 0$, because $F_{\mathrm{Bor}}(1) = 6$. So $P$ has pole order two.
2. If $20(q - 1) < \mathrm{Vol}(4_1)$, then $P(q)\,m_e$ is not the rest mass of any word of the ruled tower, at any truncation.
3. Since $\mathrm{Vol}(4_1) \ge 2$, $P(q)\,m_e$ is not the product, over $m_e$, of the rest masses of two words of the ruled tower.
4. The constant has the size of a tower mass: $12\,m_e$ satisfies the ruled tower bound $12\,q^{2}(q^{2}-1) \le ([2]_q^{2} - 1)(q^{4}+1)$ for every $1 < q \le 23/20$, a range that contains both pins of $q_0$.

So the proton identity is not a value of the tower: it is a second mass functional, and the two functionals differ in the pole term $P_2$. The constant $P_0$ lies inside the range the tower allows, but no tower word is known to produce it; its value is the hypothesis of the [Borromean assembly conjecture](#conj:proton-borromean-assembly).
