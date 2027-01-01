Let $\lambda_1$ be the first nonzero eigenvalue of the hyperbolic Laplacian on :refterm[Bring's surface]{#meqou-foundations:brings-surface} $B$, and $m_1$ its multiplicity. Neither is known in closed form. Three theorems from the literature bracket them, and finite arithmetic combines them.

*Upper cut.* Yang and Yau \cite{yang-yau1980} proved $\lambda_1 \cdot \operatorname{area} \le 8\pi d$ for any branched holomorphic map of degree $d$ from the surface to the sphere. A curve of genus $4$ has such a map of degree $\lfloor (g+3)/2 \rfloor = 3$, and $\operatorname{area}(B) = 4\pi(g-1) = 12\pi$, so
$$
  \lambda_1(B) \le \frac{8\pi \cdot 3}{12\pi} = 2.
$$
This is the best rigorous upper cut in genus $4$; the linear-programming bound of Fortier Bourque and Petri \cite{fortierbourque2023} is $2.173806$ there and does not improve it. No rigorous lower cut is on record. The value $1.91556$ in the literature \cite{cook2021} comes from finite elements and is not a bound.

*Multiplicity.* $B$ is a $(2,4,5)$-triangle surface with $\operatorname{Isom}^{+}(B) \cong S_5$, and its area satisfies
$$
  \operatorname{area}(B)/\pi = 2 \cdot 120 \cdot \bigl(1 - \tfrac12 - \tfrac14 - \tfrac15\bigr) = 12 \;\ge\; 6 \cdot 5 \cdot \bigl(1 - \tfrac12 - \tfrac14 - \tfrac15\bigr) = \tfrac32 .
$$
By Lemma 9.2 of \cite{fortierbourque2023}, which [follows from Courant's nodal domain theorem](#prop:triangle-surface-one-dimensional-representations), no $1$-dimensional real representation of $S_5$ then occurs in the $\lambda_1$-eigenspace. The other real irreducibles of $S_5$ have degrees $4, 4, 5, 5, 6$ ([the character table](#rem:bring-symmetry-character-table)), so $m_1 = 4a + 5b + 6c$ with $a + b + c \ge 1$. Together with their linear-programming bound $m_1 \le 10$,
$$
  m_1(B) \in \{4, 5, 6, 8, 9, 10\}.
$$
In particular $m_1(B) \ge 4$ and $m_1(B) \ne 7$. The numerical value $m_1 = 6$ \cite{cook2021} is consistent with this set. In the exact combinatorial spectra of the map, $6$ is the degree of $[3,1,1]$, the type carrying the golden pair $5 \pm \sqrt5$ of the face Laplacian ([the tree–cotree remark](#rem:bring-tree-cotree)). No comparison theorem relates the two operators, so this coincidence of degrees proves nothing about $m_1$.
