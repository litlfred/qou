*Part 1.* Put $b = 1$ in the twist relation: $\lambda(a) = \lambda(a \cdot 1) = \lambda(1 \cdot \nu(a)) = \lambda(\nu(a))$.

*Part 2.* Since the right radical is zero, it suffices to show that $\nu(a^{\ddagger})$ and $(\nu^{-1}(a))^{\ddagger}$ give the same value of $\lambda(x\,\cdot\,)$ for every $x \in A$. As $\ddagger$ is surjective, write $x = y^{\ddagger}$. On one side, the twist relation with $a^{\ddagger}$ in the first slot, then the reversal of products and the action on values, give
$$
  \lambda\bigl(y^{\ddagger}\,\nu(a^{\ddagger})\bigr)
  = \lambda\bigl(a^{\ddagger} y^{\ddagger}\bigr)
  = \lambda\bigl((y a)^{\ddagger}\bigr)
  = \sigma\bigl(\lambda(y a)\bigr).
$$
On the other side,
$$
  \lambda\bigl(y^{\ddagger}\,(\nu^{-1}(a))^{\ddagger}\bigr)
  = \lambda\bigl((\nu^{-1}(a)\,y)^{\ddagger}\bigr)
  = \sigma\bigl(\lambda(\nu^{-1}(a)\,y)\bigr)
  = \sigma\bigl(\lambda(y\,a)\bigr),
$$
where the last step is the twist relation applied to $\nu^{-1}(a)$ and $y$: $\lambda(\nu^{-1}(a)\,y) = \lambda(y\,\nu(\nu^{-1}(a)))$. The two values agree, so the difference lies in the right radical and is zero. Neither additivity of $\ddagger$ nor $\ddagger^2 = \mathrm{id}$ is used.
