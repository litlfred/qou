The one-parameter recurrence
([Symplectic prolongation (det B = 1) gives a one-parameter recurrence](#prop:sl2-prolongation-recurrence))

$$
a_D^{(n+2)} = \tau\,a_D^{(n+1)} - a_D^{(n)},
\qquad \tau = \mathrm{tr}\, B,\ \Lambda^2 B = 1,
$$

on the prolonged Seiberg--Witten periods admits a **conserved first integral** —
the discrete energy of the Lucas/Chebyshev orbit, equivalently the cup-product
symplectic form evaluated on consecutive periods:

$$
\boxed{\;
H_n := \bigl(a_D^{(n+1)}\bigr)^2 - \tau\,a_D^{(n+1)}a_D^{(n)} + \bigl(a_D^{(n)}\bigr)^2
\quad\text{satisfies}\quad H_{n+1} = H_n
\;}
$$

so $H_n = H_0$ for every $n$. The invariant exists because $B \in \mathrm{SL}_2$ is unimodular: it is the
quadratic form fixed by $B \in \mathrm{SL}_2$ acting on $(a_D^{(n)}, a_D^{(n+1)})$.

**Fork consequence (conditional on factorial growth of the periods).** A genuine
depth-$2$, unimodular orbit keeps $H_n$ constant and grows at most geometrically;
in the hyperbolic case $\tau = 2\cosh\theta > 2$ with $a_D^{(n)}$ eventually of one
sign, the conic $H_n = H_0$ forces the ratio $a_D^{(n+1)}/a_D^{(n)}$ to a root
$e^{\pm\theta}$ of $x^2 - \tau x + 1$. Suppose now that the prolonged period, the
residue sum
([The Seiberg–Witten period is an algebraic residue sum](#meqou-geometry-and-mass:prop:sw-period-residue-sum))
$a_D^{(n)} = \sum_{\lambda} \dim_q$, grows factorially, so that
$\limsup_n |a_D^{(n)}|^{1/n} = \infty$. Then it satisfies **no** depth-$2$
recurrence for any fixed $\tau$: the $\tau$ fitted from three residue weights,
$\tau = (a_D^{(2)} + a_D^{(4)})/a_D^{(3)}$, is an effective germ matching $n\le 4$,
not the period recurrence, and the prolongation kernel is the $q$-difference
operator of the residue sum
([The binding generating function's q-difference equation gives a depth-d recurrence](#prop:binding-genfun-qdifference)), not a
$2\times 2$ Cayley--Hamilton relation.
