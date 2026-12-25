In each case the rank is found by exhibiting a subspace that holds every contraction and is spanned by contractions. Write $e^i$ for the dual basis and $e^{ijk}$ for contraction by $e^i$, $e^j$, $e^k$. Contracting a basis 4-vector $e_{abcd}$ by $e^{ijk}$ gives $0$ unless $\{i,j,k\}\subset\{a,b,c,d\}$, and then $\pm$ the remaining basis vector.

*Rank $4$.* Every contraction of $e_{0123}$ lies in $\langle e_0,\dots,e_3\rangle$, and $e^{123}$, $e^{023}$, $e^{013}$, $e^{012}$ give $\pm e_0,\dots,\pm e_3$. So the image is that span, which is free of rank $4$.

*Rank $6$.* This is the counterexample of [erratum E3.1](#rem:rank-divisible-by-four-withdrawn): every contraction of $e_{0123}+e_{2345}$ lies in $\langle e_0,\dots,e_5\rangle$, and each of $e_0,\dots,e_5$ is reached up to sign.

*Rank $7$.* Every contraction of $e_{0123}+e_{3456}$ lies in $\langle e_0,\dots,e_6\rangle$. The covectors $e^{123}$, $e^{023}$, $e^{013}$, $e^{012}$ meet only the first term and give $\pm e_0,\dots,\pm e_3$; the covectors $e^{356}$, $e^{346}$, $e^{345}$ meet only the second and give $\pm e_4$, $\pm e_5$, $\pm e_6$. So the image is free of rank $7$. All coefficients are $0$ or $\pm1$, so this holds over every commutative ring.

The Lean proof follows the same pattern: one lemma reduces the rank to these two facts, containment and reaching each basis vector, and each case is a finite computation. $\square$
