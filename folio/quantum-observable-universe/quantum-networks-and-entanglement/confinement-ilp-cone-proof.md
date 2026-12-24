Every constraint is a linear form $x \mapsto \sum_i g_{k,i} x_i$, and every claim about $F(g)$ follows from linearity. The form vanishes at $0$. At $m x + n y$ it equals $m$ times its value at $x$ plus $n$ times its value at $y$, by distributing the finite sum. Both values are nonnegative, and $m, n \ge 0$, so the sum is nonnegative. This gives part 1.

For part 2, take $x \in F(g')$ and a row $g_k$. Since $g_k = g'_{f(k)}$, the constraint for $k$ is literally the constraint for $f(k)$ in $g'$, which $x$ satisfies. So every constraint of $g$ holds at $x$.

For part 3, each term $c_e (x_{\mathrm{src}(e)} - x_{\mathrm{tgt}(e)})^2$ is a nonnegative conductance times a square, so it is nonnegative and so is the sum. The form is linear in $c$ because each term is, which gives additivity. These are the same two facts as part 1, now for the cone of conductances in place of the cone of potentials.

For part 4, $3n = 1$ has no integer solution because $3$ does not divide $1$. The triangle conductance has the sum $c_a + c_b + c_c$ in its denominator, so the move keeps the cone of nonnegative conductances but leaves its lattice of integer points. Integer points survive only on a sublattice that clears that denominator: at $(3,3,3)$ the triangle edge is $9/9 = 1$.
