Denoting conjugate transpose by $(\cdot)^\ast$, we have the Lie group

$$
\mathrm{Sp}(n) := \{ g\in\mathrm{GL}_n(\mathbb{H}) \mid g^\ast g = 1 \}.
$$

We also identify the corresponding Lie algebra

$$
\mathfrak{sp}_n := \{ X\in\mathfrak{gl}_n(\mathbb{H}) \mid X + X^\ast = 0 \}
$$

with $\mathrm{T}_x\mathrm{Sp}(n)$ for $x\in\mathrm{GL}_n(\mathbb{H})$ by left translation. One knows that matrices in $\mathrm{Sp}(n)$ have Dieudonné determinant 1, and thus lie inside the semi-simple group

$$
\mathrm{SL}(n) := \{ g\in\mathrm{GL}_n(\mathbb{H}) \mid \det g = 1 \}.
$$

> **Erratum E2.2 (gap).** "One knows that matrices in $\mathrm{Sp}(n)$ have Dieudonné determinant 1" is stated without proof or citation. It is true: the Dieudonné determinant of $g$ is the class of the positive real number $|\mathrm{Nrd}(g)|^{1/2}$ in $\mathbb{R}_+$, and $g^\ast g = 1$ forces this to be $1$. A reference is wanted; the Dieudonné determinant is not yet in Mathlib, so this is not formalised.
