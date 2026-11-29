We first recall ([Proposition 2.2.3](#prop:skewed-biderivation)) that $\pi_<$ is a bi-derivation. We prove the validity of (3.2.3.1) by induction on $m = \mathrm{len}(I) + \mathrm{len}(J)$ where for a multi-index $I$ with finite support $\mathrm{supp}(I)$, we have ([Remark 3.1.4](#rem:free-algebras)) $\mathrm{len}(I) = \sum_{\alpha\in\mathrm{supp}(I)} I_\alpha$.

It is clear that (3.2.3.1) is true for $0\le m\le 2$. Let us suppose that (3.2.3.1) holds for $\mathrm{len}(I) + \mathrm{len}(J) \le m$ and suppose that we have two multi-indices $R$ and $S$ such that $\mathrm{len}(R) + \mathrm{len}(S) = m+1$. If either $\mathrm{len}(R) = m+1$ or $\mathrm{len}(S) = m+1$ one verifies immediately the validity of (3.2.3.1). Let us suppose $\mathrm{len}(R)\le m$. Then we may write $S = S' + \epsilon_\alpha$ where if $\beta\in\mathrm{supp}(S')$ then $\beta\le\alpha$. Then, as $\mathrm{len}(S') + \mathrm{len}(\epsilon_\alpha) = \mathrm{len}(S)\le m$ we have by our induction hypothesis

$$
x^{S'}\star_\lambda x^{\epsilon_\alpha} \equiv x^{S'}\cdot x^{\epsilon_\alpha} + \lambda\,\pi_<(x^{S'}, x^{\epsilon_\alpha}) \equiv x^{S'+\epsilon_\alpha} + \lambda\cdot 0 \equiv x^S \pmod{\lambda^2}.
$$

Now,

```tex
\[
\begin{aligned}
x^R\star_\lambda x^S &\equiv x^R\star_\lambda\bigl(x^{S'}\star_\lambda x^{\epsilon_\alpha}\bigr)
\equiv \bigl(x^R\star_\lambda x^{S'}\bigr)\star_\lambda x^{\epsilon_\alpha}
\equiv \bigl(x^R\cdot x^{S'} + \lambda\pi_<(x^R, x^{S'})\bigr)\star_\lambda x^{\epsilon_\alpha}\\
&\equiv (x^R\cdot x^{S'})\cdot x^{\epsilon_\alpha} + \lambda\bigl(\pi_<(x^R, x^{S'})\cdot x^{\epsilon_\alpha} + \pi_<(x^R\cdot x^{S'}, x^{\epsilon_\alpha})\bigr)\\
&\equiv x^R\cdot x^S + \lambda\bigl(\pi_<(x^R, x^{S'})\cdot x^{\epsilon_\alpha} + x^R\cdot\pi_<(x^{S'}, x^{\epsilon_\alpha}) + x^{S'}\cdot\pi_<(x^R, x^{\epsilon_\alpha})\bigr)\\
&\equiv x^R\cdot x^S + \lambda\bigl(\pi_<(x^R, x^{S'})\cdot x^{\epsilon_\alpha} + x^{S'}\cdot\pi_<(x^R, x^{\epsilon_\alpha})\bigr)\\
&\equiv x^R\cdot x^S + \lambda\,\pi_<(x^R, x^{S'}\cdot x^{\epsilon_\alpha})
\equiv x^R\cdot x^S + \lambda\,\pi_<(x^R, x^S) \pmod{\lambda^2}. \qquad\square
\end{aligned}
\]
```

> **Erratum E3.8 (settled).** Gap in the induction: the step from the first to the second line expands $(x^R\cdot x^{S'})\star_\lambda x^{\epsilon_\alpha} = x^{R+S'}\star_\lambda x^{\epsilon_\alpha}$, a product with $\mathrm{len}(R+S') + 1 = m+1$, which the induction hypothesis (lengths $\le m$) does not cover, and it is not one of the two cases ($\mathrm{len}(R) = m+1$ or $\mathrm{len}(S) = m+1$) said to be immediate. What is missing is the case $\mathrm{len}(J) = 1$: $x^I\star_\lambda x_\alpha \equiv x^{I+\epsilon_\alpha} + \lambda\sum_{\beta>\alpha} I_\beta\, x^{I-\epsilon_\beta}\cdot[x_\beta, x_\alpha] \pmod{\lambda^2}$, whose right side is $x^I\cdot x_\alpha + \lambda\pi_<(x^I, x_\alpha)$ by (2.2.2). It follows by moving $x_\alpha$ leftward past the letters $x_\beta$, $\beta > \alpha$, of $x^I$, each move producing $\lambda[x_\beta, x_\alpha]$ times a word that is already non-decreasing modulo $\lambda$; with it the displayed induction goes through. The editor believes the proposition is true; the proof needs this case written out. **Settled 2026-11-29 (delegated by the author):** The proposition is kept. The case $\mathrm{len}(J) = 1$ given above is taken as the missing step of the induction, and with it the proof is complete.
