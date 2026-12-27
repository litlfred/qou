Let $R$ be a commutative ring, $V$ a finite set, $c : V \times V \to R$ any function and $e_x \in R^V$ the unit vectors. For $A \subseteq V$ and $b : V \to V$, let $M$ have row $e_{b(a)}$ at $a \in A$ and the Laplacian row $\sum_{z} c(x,z)\,(e_x - e_z)$ at $x \notin A$. Then (Chaiken \cite{chaiken1982})
$$
  \det M = \sum_{f} \Bigl( \prod_{x \notin A} c\bigl(x, f(x)\bigr) \Bigr) \det M_f ,
$$
where $f$ runs over the maps $V \to V$ that fix $A$ pointwise and whose root map $\rho_f = f^{|V|}$ lands in $A$ (the spanning forests with edges $x \to f(x)$ and roots in $A$), and $M_f$ has row $e_{\rho_f(b(a))}$ at $a \in A$ and $e_x$ at $x \notin A$.

By Laplace expansion along the unit rows (not formalised separately), $\det M_f$ is the sign of $a \mapsto \rho_f(b(a))$ if this permutes $A$, else $0$; for $b$ injective on $A$, $\det M$ is $\pm$ the Laplacian minor without the rows $A$ and the columns $b(A)$. The case $A = \{r\}$ with symmetric weights is Kirchhoff's matrix-tree theorem \cite{biggs1993}, formalised separately.
