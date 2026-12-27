Each shift equation relates the values of $\Phi$ at two points that differ by exactly one period of $e$. So $e$ takes the same value at both points, and multiplying the equation by that common value turns it into the same equation for $e\Phi$.

Condition (a) does not involve $\Phi$, so it holds for $e\Phi$ as it does for $\Phi$.

For (b), fix $z$. The two points $z - \tfrac{ib}{2}$ and $z + \tfrac{ib}{2}$ differ by $ib$, so the first period relation, applied at $w = z - \tfrac{ib}{2}$, gives $e\bigl(z - \tfrac{ib}{2}\bigr) = e\bigl(z + \tfrac{ib}{2}\bigr)$. Using (b) for $\Phi$,
$$
  (e\Phi)\bigl(z - \tfrac{ib}{2}\bigr)
  = e\bigl(z - \tfrac{ib}{2}\bigr)\bigl(1 + e^{2\pi b z}\bigr)\Phi\bigl(z + \tfrac{ib}{2}\bigr)
  = \bigl(1 + e^{2\pi b z}\bigr)\,(e\Phi)\bigl(z + \tfrac{ib}{2}\bigr).
$$

For (c), first note $b \ne 0$, since $\mathrm{Re}\, b > 0$; so $i/b$ and $i/(2b)$ make sense and $\bigl(z - \tfrac{i}{2b}\bigr) + \tfrac{i}{b} = z + \tfrac{i}{2b}$. Fix $z$ with $1 + e^{2\pi z/b} \ne 0$. The second period relation at $w = z - \tfrac{i}{2b}$ gives $e\bigl(z - \tfrac{i}{2b}\bigr) = e\bigl(z + \tfrac{i}{2b}\bigr)$, and the same computation as for (b), now using (c) for $\Phi$ at this $z$, gives (c) for $e\Phi$.

Nothing else about $e$ was used: it need not be continuous, meromorphic or bounded. That is the whole content of the lemma, and it is why any uniqueness theorem for these equations needs an extra hypothesis that a non-constant periodic factor violates.
