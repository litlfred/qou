**Conjecture.**
The stability pairs $\{2, 8, 20, 28, 50, 82, 126\}$ arise from the harmonic oscillator shell structure of nucleons in the nuclear mean field, with one sub-shell lowered by spin-orbit coupling from level $N = 3$ on, and that threshold is the number of strands of the :refterm[Borromean baryon]{#borromean-baryon}, which is three.

The closure numbers follow from the threshold by arithmetic, which is proved. That the threshold equals the strand count is the conjecture, and nothing here derives it.

**1. Harmonic oscillator levels.**
Each nucleon (a Borromean baryon $\mathcal{B}_3$) vibrates in the nuclear mean field created by all other nucleons. The 3D harmonic oscillator has shell sizes
$$
  s_N =  (N + 1)(N + 2),
  \qquad N = 0, 1, 2, \ldots
$$
and cumulative closures
$$
  C_N =  \sum_{k=0}^{N} (k+1)(k+2)
  =  \frac{(N+1)(N+2)(N+3)}{3}.
$$
See [Table 1](#tbl:shell-transition-knot-table1-data).

Without spin-orbit coupling, the shell closures would be $\{2, 8, 20, 40, 70, 112, 168\}$, which contradicts observation.

**2. Spin-orbit coupling from the Borromean structure.**
At HO level $N$, the orbital angular momentum ranges over $\ell = N, N-2, N-4, \ldots$ (same parity as $N$). Each $\ell \geq 1$ splits into two sub-levels with total angular momentum
$$
  j = \ell + \tfrac{1}{2}
  \qquad\text{and}\qquad
  j = \ell - \tfrac{1}{2}
$$
having $2j + 1$ states each. The spin-orbit coupling energy is proportional to the $q$-Laplacian eigenvalue:
$$
  E_{\mathrm{SO}}(\ell, j)
   \propto 
  [\ell]_q [\ell + 1]_q
  \cdot (j - \ell)
$$
where $j - \ell = +\tfrac{1}{2}$ for the high-$j$ level (pushed down in energy) and $j - \ell = -\tfrac{1}{2}$ for the low-$j$ level (pushed up).

**3. The threshold.**
The highest-$j$ sub-level at level $N$ has $j = N + \tfrac{1}{2}$ and $2(N+1)$ states. Suppose that for every $N \geq t$ it drops below the gap and joins the previous shell closure. This is the shell-transition level, and $t$ is the threshold.

The Borromean baryon is the closure of $(\sigma_0\sigma_1^{-1})^3$, which has six crossings and three strands. The conjecture is that the three strands set $t = 3$.

The threshold is an assumption, not a consequence of the coupling above. If the coupling strength is taken as three times the orbital $q$-Laplacian eigenvalue and is required to exceed the shell-size increment, the criterion is
$$
  3 \cdot [\ell]_q [\ell + 1]_q  >  2(N + 1).
$$
At $q = 1$ and $\ell = N$ this reads $3N(N+1) > 2(N+1)$, which holds from $N = 1$ on, not from $N = 3$.

**4. The closures, given the threshold.**
For $N < t$ the closure is $C_N$. For $N \geq t$ it is the previous oscillator closure together with the lowered sub-level:
$$
  C_{N-1} + 2(N+1)  =  \frac{N(N+1)(N+2)}{3} + 2(N+1).
$$
With $t = 3$ the levels $N = 3, 4, 5, 6$ give $20 + 8$, $40 + 10$, $70 + 12$ and $112 + 14$, so the first seven closures are $\{2, 8, 20, 28, 50, 82, 126\}$. No other threshold gives this list: a smaller $t$ changes one of the closures $2$, $8$, $20$, and a larger one leaves $C_3 = 40$ in place of $28$. The level assignments are in [Table 2](#tbl:shell-transition-knot-table2-data) and the state counts $2(N+1)$ in [Table 3](#tbl:shell-transition-knot-table3-data).

The closed form, the list at $t = 3$, its uniqueness and the range of the criterion are proved in Lean (`QOU.Conjectures.three_mul_shellClosure`, `shellClosure_eq_stabilityPairs_iff`, `spinOrbit_criterion_iff`).
