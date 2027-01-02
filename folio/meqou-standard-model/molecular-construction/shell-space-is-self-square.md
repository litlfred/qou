*Write $V_j$ for the $\mathrm{SU}(2)_q$ irrep of spin $j$, of $q$-dimension $[2j+1]_q$, and let* $j_n = (n-1)/2$ *be the spin of the* **angular object** *of principal shell $n$, so that $\dim_q V_{j_n} = [n]_q$. The* **orbital object** *of shell $n$ is taken to be the self-fusion of that one object with itself,*

$$
  \mathcal{O}_n \;:=\; V_{j_n} \otimes V_{j_n} ,
$$

*the second tensor factor being a copy of the first, tied to it by the coproduct. In particular $\dim_q \mathcal{O}_n = [n]_q^2$.*

Here $V_\ell$ denotes the sub-shell irrep of dimension $2\ell+1$, which is $V_j$ at integer $j = \ell$.

This identification is the one step of the $2n^2$ shell-capacity account that is chosen and not derived. Everything downstream of it is exact.

**What the identification is not.** It is not a claim that a second symmetry group acts. The $(j,j)$ doubling that the hydrogenic shell classically receives from $\mathrm{SO}(4) = \mathrm{SU}(2)\times\mathrm{SU}(2)$ and its Runge–Lenz vector is here internal to a single object. The compact ($\cos/\sin$, root of unity) and non-compact ($\cosh/\sinh$, real $q$) pictures are the two real forms of one $\mathfrak{sl}(2,\mathbb{C})$, so no second compact $\mathrm{SU}(2)$ is required or postulated.

**What follows exactly.** Given the identification, the $q$-Clebsch–Gordan rule decomposes the self-square into the sub-shells,

$$
  V_{j_n} \otimes V_{j_n} \;\cong\; \bigoplus_{\ell=0}^{n-1} V_\ell ,
  \qquad\text{hence}\qquad
  [n]_q^2 \;=\; \sum_{\ell=0}^{n-1} [2\ell+1]_q ,
$$

which is [Shell capacity $2n^2$ as the self-square of the angular $q$-dimension](#prop:shell-capacity-self-square) and, at $q = 1$, the periodic-table capacities $2n^2 = 2,8,18,32,\ldots$. Clearing the common denominator $(q - q^{-1})$ turns this into a polynomial identity over $\mathbb{Z}[q,q^{-1}]$, proved for every $n$.

**What the identification commits to.** It asserts more than a coincidence of counts. It fixes the sub-shell multiplicities as the $q$-integers $[2\ell+1]_q$, and not only their $q \to 1$ values $2\ell+1$; a resolved sub-shell structure departing from $[2\ell+1]_q$ at $q \neq 1$ would refute it. The sub-shell decomposition is derived from the identification and not assumed alongside it, and a concrete counterexample shows that an arbitrary dimension function does not satisfy it.
