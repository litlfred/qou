We now will discuss the effect of the choice of the ordering $<$. Let us give the following example.

**Example 6.3.4.** Let $G$ be the (completion of the) upper triangular $2\times 2$ matrices of determinant $1$. Choose a generating family $\mathbb{G}_m\hookrightarrow G$ and $\mathbb{G}_a\hookrightarrow G$ of one parameter subgroups corresponding to the diagonal and the upper right hand corner respectively. Let us choose coordinates of the form

```tex
\[
\begin{pmatrix} 1+x & y\\ 0 & (1+x)^{-1}\end{pmatrix}.
\]
```

Then we have for $\mathfrak{g}_c$:

```tex
\[
\begin{pmatrix} 1+x & y\\ 0 & 1+x\end{pmatrix}\quad (x < y),\qquad
\begin{pmatrix} (1+x)^{-1} & y\\ 0 & (1+x)^{-1}\end{pmatrix}\quad (x > y).
\]
```

> **Erratum E6.28 (settled).** The two matrices given for $\mathfrak{g}_c$ have determinant $(1+x)^2$ and $(1+x)^{-2}$, so they do not lie in $G$, and the example does not say how they arise or what they show. Matrices of the form $\begin{pmatrix} u & y\\ 0 & u\end{pmatrix}$ do form a commutative group, but in the coordinates $(x, y)$ its law is $y\mapsto(1+x)\otimes y + y\otimes(1+x)$, which is not the product law of $\mathbb{G}_m\times\mathbb{G}_a$ that $\mathfrak{g}_c$ should carry. The intended content (presumably the commutative approximation for the two orderings, and how it differs) needs to be supplied by the author. **Settled 2026-11-29 (delegated by the author):** The example is kept as printed, and qou draws no claim from it. The two matrices given for $\mathfrak{g}_c$ are not in $G$.
