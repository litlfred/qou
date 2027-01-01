*Evaluate the traces of the jet tower as regularised sums over colours, as follows. The levels are formed with the two-sided differentials $\Omega^1_n = \ker(A_n \otimes A_n \to A_n)$, so the strands of a closed braid at level $n$ carry the tensor power $A^{\otimes 2^n}$ of the Peter–Weyl algebra $A = \bigoplus_N V_N \otimes V_N^*$, in which $V_N$ has the multiplicity $[N]$. The invariant of the closure as a function of the colour $j$ of one component is written as $[j] \sum_k a_k P_k(j)$ with*
$$
  P_k(j) = \prod_{i=1}^{k} (q^{j} + q^{-j} - q^{i} - q^{-i}),
$$
*for a knot this is [Habiro's cyclotomic expansion](#meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion). The coefficients lie in a commutative ring in which $2$ and the numbers $1 - q^{m/2}$, $m \ne 0$, are invertible. The sum over the colours $N \ge 1$ is taken term by term in $k$, with $\sum_{N\ge1} q^{mN/2}$ continued to $q^{m/2}/(1-q^{m/2})$ for $m \ne 0$ and the constant family by $\zeta(0) = -\tfrac12$. The regularised trace of the transient part at level $n+1$ is the difference of the regularised traces at the levels $n+1$ and $n$. Then, for every jet level $n \ge 0$ and every braid closure, every transient part is traceless, $\mathrm{tr}\bigl((1-\hat\tau_n)\,\alpha^{(n+1)}\bigr) = 0$, and the descended component of the :refterm[mass integrand]{#meqou-geometry-and-mass:mass-identity} equals the base-level trace:*

$$
  \mathrm{tr}\bigl(\hat\tau_n(\alpha^{(n+1)})\bigr) = \mathrm{tr}\,\alpha^{(0)}.
$$

The two forms are equivalent by [the counted-once proposition](#prop:descended-counted-once). In this evaluation the trace vanishes at every level, so both sides of the display are $0$. The reason is the weight $[N]$ of the Peter–Weyl algebra and not the braid: the vanishing holds for every function of the colour in place of the invariant. So in this evaluation the display says $0 = 0$. It does not compute a mass, and it gives no information about an evaluation in which the base trace is not $0$.

The evaluation matters: the same zeta rules applied directly to the coloured Jones polynomials depend on the framing, and on the trefoil they leave a non-zero transient. In the cyclotomic expansion no Gaussian factor $q^{cN^2}$ appears, and the regularised value is the same for every framing-zero presentation.
