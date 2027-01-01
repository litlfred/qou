Let $b \in \mathbb{C}$ and $\Phi \colon \mathbb{C} \to \mathbb{C}$. Say that $\Phi$ *solves the Faddeev shift equations at $b$* if

- (a) $\mathrm{Re}\, b > 0$;
- (b) for every $z \in \mathbb{C}$, $\;\Phi\bigl(z - \tfrac{ib}{2}\bigr) = \bigl(1 + e^{2\pi b z}\bigr)\, \Phi\bigl(z + \tfrac{ib}{2}\bigr)$;
- (c) for every $z \in \mathbb{C}$ with $1 + e^{2\pi z/b} \ne 0$, $\;\Phi\bigl(z - \tfrac{i}{2b}\bigr) = \bigl(1 + e^{2\pi z/b}\bigr)\, \Phi\bigl(z + \tfrac{i}{2b}\bigr)$.

No continuity, analyticity, growth or divisor condition is imposed on $\Phi$. Suppose $\Phi$ solves the Faddeev shift equations at $b$, and let $e \colon \mathbb{C} \to \mathbb{C}$ be any function with
$$
  e(w + ib) = e(w) \quad\text{and}\quad e(w + i/b) = e(w) \qquad \text{for all } w \in \mathbb{C}.
$$
Then the product $z \mapsto e(z)\,\Phi(z)$ also solves the Faddeev shift equations at $b$.

These are the two shift equations of Faddeev's non-compact quantum dilogarithm \cite{faddeev1995,faddeev-kashaev-volkov2000}. So, given one solution that is nonzero at some point of the lattice $\mathbb{Z}\,ib + \mathbb{Z}\,i/b$ and at some point off it (for instance the product $\Phi_b$ of Proposition \ref{prop:faddeev-phib-uniqueness} for generic $b$), the equations alone do not determine $\Phi$ up to a constant factor: any function periodic for that lattice can be multiplied in. For instance, the indicator function of that lattice, equal to $1$ on it and $0$ off it, is periodic in this sense, so it can be multiplied in, although it is not continuous. This is why the uniqueness statement of Proposition \ref{prop:faddeev-phib-uniqueness} asks, besides the shift equations, for comparability with the canonical product and for meromorphy: these extra hypotheses are what exclude a non-constant periodic factor.
