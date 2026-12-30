Let $V$ be a finite set, $K$ a commutative ring, $\kappa \colon V \times V \to K$ edge weights, and $U \colon V \times V \to K$ a *twist*, one element $U_{AB}$ per edge. For an amplitude $a \colon V \to K$ with $a_A$ a unit, the **twisted graph Laplacian** and the **twisted discrete quantum pressure** are
$$
  (\Delta_U a)_A = \sum_B \kappa_{AB}\,(U_{AB}\, a_B - a_A), \qquad Q^U_A(a) = -\frac{(\Delta_U a)_A}{a_A}.
$$
On a lattice, $U_{AB}$ is the Peierls phase of a gauge field along the edge, and $\Delta_U$ is the magnetic Laplacian. The twist multiplies the whole amplitude $a$, the section of a module in the sense of the [module connection](#meqou-foundations:def:categorical-module-connection), and never a factor of it.

**Proposition.**

*(a)* With $U_{AB} = 1$ on every edge, $\Delta_U$ and $Q^U$ are the Laplacian and the [discrete quantum pressure](#prop:discrete-quantum-pressure).

*(b)* (Gauge invariance.) For units $g_A \in K^\times$, replacing $a_A \mapsto g_A a_A$ and $U_{AB} \mapsto g_A\, U_{AB}\, g_B^{-1}$ multiplies $(\Delta_U a)_A$ by $g_A$ and leaves $Q^U_A(a)$ unchanged.

*(c)* (A pure-gauge twist only relabels.) If $U_{AB} = g_A^{-1} g_B$ for units $g_A$, then $Q^U(a) = Q(g a)$, the untwisted pressure of the amplitude $g a$.

*(d)* (Holonomy.) The holonomy $U_{AB} U_{BC} U_{CA}$ around a triangle is unchanged by the gauge transformation of (b).

*(e)* (Bohm's balance.) If $-(\Delta_U a)_A + W_A\, a_A = E\, a_A$, then $Q^U_A(a) = E - W_A$.

So a pure-gauge twist is removed by (c), and a twist with a holonomy different from $1$ cannot be, since by (d) every gauge transform of the trivial twist has all its holonomies equal to $1$. The [pressure-balance reading of the hydrogen levels](#meqou-standard-model:prop:rydberg-scale-balance) uses the trivial twist, the case with no magnetic field. A magnetic field, which the Zeeman sector needs, is a twist with holonomies different from $1$.
