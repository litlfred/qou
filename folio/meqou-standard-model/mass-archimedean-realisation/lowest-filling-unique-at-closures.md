*Let shells with $d_1, \dots, d_N$ states and energies $E_1 < \cdots < E_N$ be given, as in [the definition](#def:lowest-shell-filling).*

*(a) A filling is a lowest filling if and only if no empty state has less energy than an occupied one.*

*(b) There is exactly one lowest filling by $n$ particles if and only if $n$ is a closure $d_1 + \cdots + d_K$.*

*(c) For the seven capacities $2, 6, 12, 8, 22, 32, 44$ the closures are $0$ and $2, 8, 20, 28, 50, 82, 126$.*

**The geometric form.** Let $V = V_1 \oplus \cdots \oplus V_N$ with $\dim V_k = d_k$, and take the energies to be integers. The multiplicative group acts on $V_k$ with weight $E_k$, and so on the Grassmannian of $n$-dimensional subspaces of $V$, for
$0 \le n \le \dim V$. The fixed components are products of Grassmannians of the $V_k$ \cite{bialynicki1973}. The component of least weight is the Grassmannian $\mathrm{Gr}(r, V_K)$, where $V_K$ is the shell that is being filled and $r$ is the number of particles in it. Its Schubert cells correspond to the lowest
fillings. This is classical. If every $d_k > 0$, the component is a point exactly for $r = 0$ and $r = d_K$, and otherwise it has cohomology in positive degree. So in this form (b) says that *the lowest component has no cohomology above degree $0$ exactly when the shells are full*.

**What the proposition does not explain.** The sizes of the shells are inputs, and so is the grouping of states into shells. Every finite increasing list of positive integers is the list of non-zero closures of some capacities. If a shell is split into subshells with different energies, the closures of the subshells are
added: with the capacities $2, 4, 2, \dots$ the number $6$ is a closure. [An arithmetic rule with one parameter](#prop:shell-transition-knot) gives these seven closures exactly when the parameter is $3$. Why nuclei have these shells is not answered here.

In particular [the shell-condensation conjecture](#conj:homological-shell-condensation) stays open. It concerns the jet algebras of the brane tower and their own torus action, and neither appears in this proposition. What the two have in common is the form of the statement: a stratification by a torus action, and a vanishing
of cohomology in positive degree at the closures. The statement here is about the lowest component only. The whole Grassmannian has cohomology in positive degree whenever $0 < n < \dim V$.
