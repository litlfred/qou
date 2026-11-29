Let $G$ be a formal group in the sense of (Def. 2) and denote by $m$ the co-multiplication map on its ring of formal functions $k[[G]]$, and $e\colon k[[G]]\to k$ the co-unit.

**4.1.8.1.** $k[[G]]$ is complete with respect to the $\mathfrak{m}$-adic topology where $\mathfrak{m}$ is the (maximal) ideal of functions which vanish at the identity, $\mathfrak{m} = \{f\in k[[G]] \mid e\circ f = 0\}$, so that $k[[G]] = \varprojlim_i k[[G]]/\mathfrak{m}^i$ exhibits $k[[G]]$ as a profinite $k$-algebra.

**4.1.8.2.** If we make a choice of a coordinate system $x = \{x_1,\dots,x_n\}$ for $G$ we may identify $k[[G]] = k[[x_1,\dots,x_n]]$. Then we have that $\mathfrak{m} = (x_1,\dots,x_n)$ and $k[[G]] = \varprojlim_i k[[x_1,\dots,x_n]]/(x_1,\dots,x_n)^i$. If we order the coordinates $\{x_1 < \dots < x_n\}$, we obtain a formal group law from $G$ by

$$
F_i(x) := m(x_i)\in k[[x, y]] = k[[x]]\,\hat\otimes\, k[[x]] = k[[G]]\,\hat\otimes\, k[[G]]
$$

where we have identified $x_i$ with $x_i\otimes 1$ and $y_i$ with $1\otimes x_i$. We will usually choose to write the co-multiplication map $m$ in the form

$$
x_i\mapsto x_i\otimes 1 + 1\otimes x_i + \sum_{J,K} c^i_{J,K}\, x^J\otimes x^K = x_i + y_i + \sum_{J,K} c^i_{J,K}\, x^Jy^K = F_i.
$$

> **Erratum E4.7.** "(Def. 2)" refers to [Definition 4.1.7](#def:co-group-object), 4.1.7.2 (the co-group description, which has a co-multiplication on $k[[G]]$), not to Definition 4.1.2; the two are equivalent, so nothing else changes.
