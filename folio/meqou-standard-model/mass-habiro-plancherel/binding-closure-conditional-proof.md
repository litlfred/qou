The two inputs do different jobs: (C) says the binding is a sum over body orders, and (B) says every term of that sum carries the same factor $m_e$. A common factor of a finite sum can be taken outside it, and nothing more is needed for the first formula.

By (C), $B(K)=\sum_{n} B_n$, a finite sum. By (B), $B_n = m_e\,a_D^{(n)}$ for each $n$. Hence

$$
B(K) \;=\; \sum_n B_n \;=\; \sum_n m_e\,a_D^{(n)} \;=\; m_e\sum_n a_D^{(n)} .
$$

For the second formula, each $\gamma_n$ bounds a region containing exactly the poles in $E_n$, so [the residue form of the period](#meqou-geometry-and-mass:prop:sw-period-residue-sum) gives $a_D^{(n)} = 2\pi i\sum_{p\in E_n}\mathrm{Res}_p\,\lambda_{\mathrm{SW}}^{(n)}$. Substituting this into the first formula term by term gives the second. $\qquad\blacksquare$
