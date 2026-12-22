We may proceed by induction on $\mathrm{len}(f) + \mathrm{len}(g)$. It is clear that (6.2.6.1) holds for $\mathrm{len}(f) + \mathrm{len}(g)\le 2$. Suppose that it holds for $\mathrm{len}(f) + \mathrm{len}(g)\le k$ and suppose that $r$ and $s$ are words of length $k+1$. If $r$ is a word of length $k+1$ then $s$ is a constant and it is clear that (6.2.6.1) holds. An analogous statement holds for $\mathrm{len}(s) = k+1$. Now assume that $1\le\mathrm{len}(s)\le k$. Then, we may write $s = s'\eta$ for some $\eta\in X$. We have by the bi-derivation law

```tex
\[
\begin{aligned}
\tilde\pi_<(r, s) &\equiv \tilde\pi_<(r, s'\eta) \equiv s'\tilde\pi_<(r,\eta) + \tilde\pi_<(r, s')\eta\\
&\equiv s'(r\eta - \eta r) + (rs' - s'r)\eta \equiv -s'\eta r + rs'\eta \equiv rs - sr \pmod I
\end{aligned}
\]
```

where the middle line holds by the induction hypothesis and the fact that $\max(r)\le\min(s)\le\min(s')$ and $\max(r)\le\min(s)\le\min(\eta)$. $\square$

> **Erratum E6.14.** "$r$ and $s$ are words of length $k+1$" should be "words with $\mathrm{len}(r) + \mathrm{len}(s) = k+1$". The closing inequalities are reversed: the hypothesis is $\min(r)\ge\max(s)$, and what is used is $\min(r)\ge\max(s)\ge\max(s')$ and $\min(r)\ge\max(s)\ge\eta$, so that the pairs $(r, s')$ and $(r,\eta)$ again satisfy the hypothesis. The algebra of the display was checked by the editor.

> **Erratum E6.15.** Gap: when $\mathrm{len}(s) = 1$, $s'$ is empty and the step uses $\tilde\pi_<(r,\eta)\equiv r\eta - \eta r$ with $\mathrm{len}(r) + 1 = k+1$, which the induction hypothesis does not cover. That case needs the symmetric step, writing $r = \theta r'$ and using the left-slot law $\tilde\pi_<(\theta r', \eta) = \theta\,\tilde\pi_<(r',\eta) + \tilde\pi_<(\theta,\eta)\,r'$; with it the induction closes.

**Proof (this edition, errata E6.14 and E6.15 applied).** Congruences are modulo the two-sided ideal $I$, so they may be multiplied on either side by elements of $TX$. Write $\tilde\pi = \tilde\pi_<$; the bi-derivation law reads $\tilde\pi(a, bc) = b\,\tilde\pi(a, c) + \tilde\pi(a, b)\,c$ and $\tilde\pi(ab, c) = a\,\tilde\pi(b, c) + \tilde\pi(a, c)\,b$, and $\tilde\pi$ vanishes when either argument is a constant. We induct on $\mathrm{len}(f) + \mathrm{len}(g)$.

*Base.* If $f$ or $g$ is a constant, both sides of (6.2.6.1) vanish. If $f = \eta$ and $g = \zeta$ are letters with $\eta\ge\zeta$: for $\eta > \zeta$ the left side is the generator $G_{\eta,\zeta}$ of $I$; for $\eta = \zeta$ it is $\eta\eta - \eta\eta - \pi_<(\eta,\eta) = 0$, as $\pi_<(\eta,\eta) = 0$.

*Step, $\mathrm{len}(g)\ge 2$.* Write $g = g'\zeta$ with $\zeta\in X$. Then $\max(g')\le\max(g)\le\min(f)$ and $\zeta\le\max(g)\le\min(f)$, so the induction hypothesis applies to $(f, g')$ and $(f,\zeta)$, and
$$
\tilde\pi(f, g'\zeta) = g'\,\tilde\pi(f,\zeta) + \tilde\pi(f, g')\,\zeta \equiv g'(f\zeta - \zeta f) + (fg' - g'f)\zeta = fg - gf .
$$

*Step, $\mathrm{len}(g) = 1$ and $\mathrm{len}(f)\ge 2$.* Write $g = \eta$ and $f = \theta f'$ with $\theta\in X$. Then $\min(f')\ge\min(f)\ge\eta$ and $\theta\ge\min(f)\ge\eta$, so the induction hypothesis applies to $(f',\eta)$ and $(\theta,\eta)$, and
$$
\tilde\pi(\theta f',\eta) = \theta\,\tilde\pi(f',\eta) + \tilde\pi(\theta,\eta)\,f' \equiv \theta(f'\eta - \eta f') + (\theta\eta - \eta\theta)f' = fg - gf .
$$
This covers every pair with $\mathrm{len}(f) + \mathrm{len}(g)\ge 3$, which closes the induction. The Lean proof `Leitner2005.Thesis.DistCommutator.commutator_lemma` follows these steps, with `piW` the right-slot law and `piLeft` the left-slot law. $\square$
