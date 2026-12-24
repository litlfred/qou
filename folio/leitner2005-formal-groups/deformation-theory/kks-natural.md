To understand the naturalness of considering the KKS-Poisson bracket on $S\mathfrak{g}$, let us assume for this section that $A$ is a commutative $k$-algebra with multiplication $\cdot$. We follow \cite{cannasdasilvaweinstein1999} 19.4.

**2.2.1.1.** Suppose that $\star_1 \colon A\otimes A \to A$ is a bi-derivation; then $\star_1$ is a $\delta_\cdot$-co-cycle, as

```tex
\[
\begin{aligned}
\delta_\cdot\star_1(a,b,c) &= a\cdot\star_1(b,c) - \star_1(a\cdot b,c) + \star_1(a,b\cdot c) - \star_1(a,b)\cdot c\\
&= a\cdot\star_1(b,c) - a\cdot\star_1(b,c) - \star_1(a,c)\cdot b + b\cdot\star_1(a,c) + \star_1(a,b)\cdot c - \star_1(a,b)\cdot c\\
&= -\star_1(a,c)\cdot b + b\cdot\star_1(a,c) = 0.
\end{aligned}
\]
```

**2.2.1.2.** Now let us drop the assumption that $\star_1$ is a bi-derivation, but suppose that $\star_1$ is a skew-symmetric $\delta_\cdot$-co-cycle. Then we can compute

```tex
\[
\begin{aligned}
\delta_\cdot\star_1(a,b,c) &= a\cdot\star_1(b,c) - \star_1(a\cdot b,c) + \star_1(a,b\cdot c) - \star_1(a,b)\cdot c\\
-\delta_\cdot\star_1(a,c,b) &= -a\cdot\star_1(c,b) + \star_1(a\cdot c,b) - \star_1(a,c\cdot b) + \star_1(a,c)\cdot b\\
+\delta_\cdot\star_1(c,a,b) &= c\cdot\star_1(a,b) - \star_1(c\cdot a,b) + \star_1(a,a\cdot b) - \star_1(c,a)\cdot b\\
0 &= 2\bigl(a\cdot\star_1(b,c) + \star_1(a,c)\cdot b - \star_1(a\cdot b,c)\bigr)
\end{aligned}
\]
```

so that if the characteristic is not 2 we have the Leibniz rule and we see that $\star_1$ is a bi-derivation.

**2.2.1.3.** Now let us consider the $\lambda^2$ term in a lift $\cdot + \lambda\star_1 + \lambda^2\star_2$ of $\cdot + \lambda\star_1$ where $\star_1$ is a skew-symmetric bi-derivation. Summing over cyclic permutations of $(a, b, c)$ and assuming that $\star_2$ is symmetric, we have according to (2.1.3.3.1)

```tex
\[
\begin{aligned}
\star_1(\star_1(a,b),c) - \star_1(a,\star_1(b,c)) &= a\cdot\star_2(b,c) - \star_2(a\cdot b,c) + \star_2(a,b\cdot c) - \star_2(a,b)\cdot c\\
\star_1(\star_1(b,c),a) - \star_1(b,\star_1(c,a)) &= b\cdot\star_2(c,a) - \star_2(b\cdot c,a) + \star_2(b,c\cdot a) - \star_2(b,c)\cdot a\\
\star_1(\star_1(c,a),b) - \star_1(c,\star_1(a,b)) &= c\cdot\star_2(a,b) - \star_2(c\cdot a,b) + \star_2(c,a\cdot b) - \star_2(c,a)\cdot b\\
2\bigl(\star_1(\star_1(a,b),c) + \star_1(\star_1(b,c),a) + \star_1(\star_1(c,a),b)\bigr) &= 0
\end{aligned}
\]
```

so that if the characteristic is not 2 we have the Jacobi identity for $\star_1$. These two calculations indicate the naturalness of considering Poisson structures on $S\mathfrak{g}$.

> **Erratum E2.7.** In 2.2.1.2 the third line is printed with $\star_1(a, a\cdot b)$; it is $\star_1(c, a\cdot b)$, the third term of $\delta_\cdot\star_1(c,a,b)$. With that correction the sum of the three lines is the displayed last line: using skew-symmetry and commutativity, the terms $\star_1(a,b\cdot c) - \star_1(a,c\cdot b)$, $\star_1(a\cdot c,b) - \star_1(c\cdot a,b)$ and $c\cdot\star_1(a,b) - \star_1(a,b)\cdot c$ cancel, $\star_1(a,c)\cdot b - \star_1(c,a)\cdot b = 2\star_1(a,c)\cdot b$, and $\star_1(c,a\cdot b) = -\star_1(a\cdot b,c)$. (Checked by the editor.) The opening sentence lacks "a" before "commutative $k$-algebra".


**Corrected computation 2.2.1.2 (this edition, erratum E2.7).**

```tex
\[
\begin{aligned}
\delta_\cdot\star_1(a,b,c) &= a\cdot\star_1(b,c) - \star_1(a\cdot b,c) + \star_1(a,b\cdot c) - \star_1(a,b)\cdot c\\
-\delta_\cdot\star_1(a,c,b) &= -a\cdot\star_1(c,b) + \star_1(a\cdot c,b) - \star_1(a,c\cdot b) + \star_1(a,c)\cdot b\\
+\delta_\cdot\star_1(c,a,b) &= c\cdot\star_1(a,b) - \star_1(c\cdot a,b) + \star_1(c,a\cdot b) - \star_1(c,a)\cdot b\\
0 &= 2\bigl(a\cdot\star_1(b,c) + \star_1(a,c)\cdot b - \star_1(a\cdot b,c)\bigr)
\end{aligned}
\]
```

The last line is the sum of the first three for every skew-symmetric $\star_1$ on a commutative algebra; it is $0$ when $\star_1$ is a cocycle. If $2$ is invertible, $\star_1(a\cdot b, c) = a\cdot\star_1(b,c) + \star_1(a,c)\cdot b$. (Lean: `Leitner2005.Thesis.kks_three_line_sum`, `Leitner2005.Thesis.leibniz_of_skew_cocycle`.)
