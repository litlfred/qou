We have already discussed the isomorphism of $\mathrm{Dist}(H_{x_<})$ and $\mathrm{Dist}(H_{y_<})$ as DVPS-bialgebras in [Remark 6.2.3](#rem:tensor-decomposition). As $x_i$ and $y_i$ are two choices of a coordinate for $H_i$ we may write $y_i = \varphi_i(x_i)\in k[[x_i]]$. Then $f$ is obtained as the product of the $f_i$, the transpose of $\varphi_i$, so that on our usual choice of generators $\delta_{x_i^{p^r}}$ for $\mathrm{Dist}(H_{x_<})$ we may write

$$
f(\delta_{x_i^{p^r}}) = f_i(\delta_{x_i^{p^r}}) = \sum_{m\ge 0}\langle\delta_{x_i^{p^r}}, \varphi_i(x_i^m)\rangle\,\delta^{\epsilon_i m}_{y_<} = \sum_{m\ge 0} c^{i,r}_m\,\delta^{\epsilon_i m}_{y_<}.
$$

Denote by $\star$ the multiplication of $\mathrm{Dist}(G)$. For $\eta > \zeta\in X$ we have $\pi_{x_<}(\eta,\zeta) = \eta\star\zeta - \zeta\star\eta$ and $\pi_{x_<}(\zeta,\eta) = 0$, so that

$$
f\circ\tilde\pi_{x_<}(\eta,\zeta)\equiv f(\eta\star\zeta - \zeta\star\eta)\equiv f(\eta)f(\zeta) - f(\zeta)f(\eta), \qquad f\circ\tilde\pi_{x_<}(\zeta,\eta)\equiv f(0)\equiv 0 \pmod{I'}
$$

where $I'$ is the ideal $(G_{\eta,\zeta}, F_\eta \mid \eta > \zeta\in Y)$ as in [Lemma 6.2.6](#lem:commutator-lemma) for $Y := \{\delta_{y_i^{p^r}} \mid 1\le i\le n,\ r\ge 0\}$. Because the ordering $<$ is preserved for both coordinate systems we may apply Lemma 6.2.6 to obtain

$$
\tilde\pi_{y_<}(f(\eta), f(\zeta))\equiv f(\eta)f(\zeta) - f(\zeta)f(\eta), \qquad \tilde\pi_{y_<}(f(\eta), f(\zeta))\equiv 0 \pmod{I'}
$$

so that the induced map $f$ is skew-Poisson. $\square$

> **Erratum E6.24.** The second congruence of the last display should be $\tilde\pi_{y_<}(f(\zeta), f(\eta))\equiv 0$ (the arguments are swapped as printed, which would contradict the first congruence). Typographical: an unclosed parenthesis in "$\mathrm{Dist}(H_{x_<}$ and".

> **Erratum E6.25 (settled).** The coefficient formula reads $\langle\delta_{x_i^{p^r}}, \varphi_i(x_i^m)\rangle$. The transpose of the coordinate change pairs with powers of the new coordinate, $y_i^m = \varphi_i(x_i)^m$, so the formula should presumably read $\langle\delta_{x_i^{p^r}}, \varphi_i(x_i)^m\rangle$. Also, $f$ is defined on $\mathrm{Dist}(H_{x_<})$ but applied to products $\eta\star\zeta$ in $\mathrm{Dist}(G)$; the proof treats $f$ as the identity of $\mathrm{Dist}(G)$ rewritten in the $y$-basis, which should be said. **Settled 2026-11-29 (delegated by the author):** The formula is corrected to $\langle\delta_{x_i^{p^r}}, \varphi_i(x_i)^m\rangle$, and $f$ is read as the identity of $\mathrm{Dist}(G)$ written in the $y$-basis. **Added 2026-12-22:** these pairings are the coefficients in the divided-power basis, so $\delta^{\epsilon_i m}_{y_<}$ in the formula should be $\delta_{y_i^m}$. For $p = 3$, $H = \mathbb{G}_a$ and $y = x + x^2$, the coefficient of $\delta_{x^3}$ at $m = 2$ is $2$, while $\delta_y^2 = 2\delta_{y^2} + \cdots$. The proof uses only that $f(\delta_{x_i^{p^r}})$ lies in $\mathrm{Dist}(H_i)$. Also, Lemma 6.2.6 applies when $\eta$ and $\zeta$ belong to different $H_i$. When they belong to the same $H_i$, all terms vanish: $\mathrm{Dist}(H_i)$ is commutative, and $\tilde\pi_{y_<}$ is zero on words in the letters of one $H_i$ by internal symmetry.

**Proof (this edition, errata E6.24 and E6.25 applied).** A distribution on $H_i$ does not depend on a coordinate; only its expansion does. So $f$ is an identity map written in two bases, and the content of the proposition is that the two brackets, which are defined through the bases, correspond.

*The isomorphism.* Write $y_i = \varphi_i(x_i)$, where $\varphi_i$ is an invertible power series. Its transpose $f_i$ sends a distribution on $H_i$ written in the basis $\delta_{x_i^a}$ to the same distribution written in the basis $\delta_{y_i^m}$. It is an isomorphism of bialgebras, since product, coproduct and counit of $\mathrm{Dist}(H_i)$ are defined without a coordinate. Hence $f := \bigotimes_i f_i$ is an isomorphism of bialgebras from $\mathrm{Dist}(H_{x_<})$ to $\mathrm{Dist}(H_{y_<})$, with inverse $\bigotimes_i f_i^{-1}$. For a letter $\eta = \delta_{x_i^{p^r}}$, the element $f(\eta)$ lies in $\mathrm{Dist}(H_i)$.

*The two presentations of $\mathrm{Dist}(G)$.* By [Proposition 5.2.2](#prop:dist-presentation), $\mathrm{Dist}(G)$ is $TX/I$ and also $TY/I'$. Let $\tilde F\colon TX\to TY$ be the algebra map that sends a letter $\eta\in X_i$ to $\iota_<f(\eta)$, a combination of words in the letters $Y_i$ of the same $H_i$. The map $TX\to TY\to\mathrm{Dist}(G)$ and the quotient map $TX\to\mathrm{Dist}(G)$ are algebra maps that agree on letters, because both send $\eta$ to the distribution $\eta\in\mathrm{Dist}(H_i)\subseteq\mathrm{Dist}(G)$. So they are equal, and $\tilde F$ maps $I$ into $I'$.

*The brackets.* We must show $\tilde\pi_{y_<}(\tilde F\eta,\tilde F\zeta)\equiv\tilde F\,\pi_{x_<}(\eta,\zeta) \pmod{I'}$ for letters $\eta\in X_i$ and $\zeta\in X_j$.

- If $i > j$, every letter of $\tilde F\eta$ is larger than every letter of $\tilde F\zeta$, because both coordinate systems are ordered by the order of the $H_i$. By [Lemma 6.2.6](#lem:commutator-lemma) the left side is $\tilde F\eta\,\tilde F\zeta - \tilde F\zeta\,\tilde F\eta$. On the right side $\pi_{x_<}(\eta,\zeta)\equiv\eta\zeta - \zeta\eta \pmod I$, and $\tilde F$ is an algebra map with $\tilde F(I)\subseteq I'$, so the right side is the same.
- If $i = j$, both brackets vanish on letters of one $H_i$ ([Proposition 6.2.5](#prop:skew-poisson-from-group), part 1), and by the bi-derivation law $\tilde\pi_{y_<}$ vanishes on words in the letters of one $H_i$. Both sides are $0$.
- If $i < j$, both brackets vanish on the pairs of letters that occur, since these are increasing. Both sides are $0$.

So $f$ is skew-Poisson. The same argument applies to $f^{-1}$. $\square$
