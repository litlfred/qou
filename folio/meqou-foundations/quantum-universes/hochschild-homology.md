Let $A$ be an associative algebra over a commutative ring $R$, and write $A^{e} = A \otimes_R A^{\mathrm{op}}$ for its enveloping algebra, so that a bimodule over $A$ is the same thing as a left module over $A^{e}$; $A$ itself is one.

The **:defterm[Hochschild homology]{#hochschild-homology}** of $A$ is the graded $R$-module

$$
  HH_{n}(A) \;=\; \operatorname{Tor}^{A^{e}}_{n}(A, A), \qquad n \geq 0 .
$$

When $A$ is flat as an $R$-module, it is computed by the Hochschild complex $C_{n}(A) = A^{\otimes (n+1)}$ with the boundary

$$
  b(a_0 \otimes a_1 \otimes \cdots \otimes a_n)
  = \sum_{i=0}^{n-1} (-1)^{i}\, a_0 \otimes \cdots \otimes a_i a_{i+1} \otimes \cdots \otimes a_n
  \;+\; (-1)^{n}\, a_n a_0 \otimes a_1 \otimes \cdots \otimes a_{n-1},
$$

whose last term wraps the tensor around: it is the cyclic structure of the complex, and the reason its homology deserves the name of a trace. The companion groups $HH^{n}(A, M) = \operatorname{Ext}^{n}_{A^{e}}(A, M)$, for a bimodule $M$, are the Hochschild cohomology; $HH^{n}(A) := HH^{n}(A, A)$, and when $A$ is projective as an $R$-module, it is $HH^{2}(A, M)$ that classifies first-order deformations of the multiplication of $A$ with values in $M$ \cite{gerstenhaber1964,weibel1994}.

In degree zero $HH_0(A) = A/[A,A]$ is the cocenter, through which every symmetric trace factors, and for commutative $A$ one has $HH_1(A) = \Omega^1_{A/R}$; the category version $HH_0(\mathbf{C})$ is the target of the character map ([low degrees and the category version](#rem:hochschild-homology-low-degrees)).
