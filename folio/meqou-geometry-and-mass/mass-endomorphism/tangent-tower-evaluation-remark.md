The lift by zero sections is the one that belongs to the tower: transition functions at all levels $n \ge 1$ that every coface map preserves are the images under the zero sections of exactly one family in $G$ ([twisted cocycles lift](#meqou-foundations:prop:twisted-cocycle-lift)). The tower also has [no obstruction classes](#meqou-foundations:prop:tangent-torsor-lifting). So a natural evaluation gets no contribution from the levels above $0$.

The same holds for the hyperbolic volume. Near the complete structure the volume is a smooth function of the flat connection, and such a function extends to coefficients with $\varepsilon_i^2 = 0$ by its Taylor expansion. At a point with constant coefficients every derivative term is zero, so the value on the lift by zero sections is the volume itself, and the brane tower does not split it.

Another way to split a volume is by powers of the shape parameters. The complement of the figure-eight knot consists of two ideal tetrahedra with shape parameter $e^{i\pi/3}$ \cite{thurston1978}, and the $n$-th powers contribute $\Psi_n$ to

$$
  \mathrm{Vol}(4_1) = 2\,\mathrm{Im}\,\mathrm{Li}_2(e^{i\pi/3}) = \sum_{n \ge 1} \Psi_n, \qquad \Psi_n = \frac{2 \sin(n\pi/3)}{n^2}.
$$

These terms do not follow the Kummer obstruction classes. For the unit tangent circle bundle of :refterm[Bring's surface]{#meqou-foundations:brings-surface}, which has Euler number $-6$, the obstruction to an $n$-th root is the class of $-6$ in $\mathbb{Z}/n$, which is non-zero for every $n \nmid 6$ ([structural properties](#meqou-foundations:thm:qu-to-qou)), whereas $\Psi_n = 0$ whenever $3 \mid n$. At $n = 9$ the class is non-zero and the contribution is zero, and the same happens at every multiple of $3$ from there on.
