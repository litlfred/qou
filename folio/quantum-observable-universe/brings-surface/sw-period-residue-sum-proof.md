**Proof sketch.** By the [MI--SW abelianisation](#prop:mi-sw-abelianisation), the $n$-th prolonged
Seiberg--Witten differential $\lambda_{\mathrm{SW}}^{(n)}$ is the Cartan
component of the abelianised connection on the :refterm[exceptional divisor]{#exceptional-divisor}
$\mathcal{S}_c \cong \mathbb{P}^1(\mathbb{C})$. As a connection $1$-form on a
genus-zero curve it is meromorphic, with poles confined to the branch points
$z_c$ (the only points where the prolonged connection degenerates).

$\mathcal{S}_c$ is compact, so $\lambda_{\mathrm{SW}}^{(n)}$ has finitely many
poles $p_1,\dots,p_k$, all at branch points. For a cycle $\gamma$ bounding a
region whose poles are $E \subseteq \{p_1,\dots,p_k\}$, the residue theorem gives

$$
\oint_{\gamma}\lambda_{\mathrm{SW}}^{(n)}
\;=\;
2\pi i \sum_{p_j\,\in\,E}\mathrm{Res}_{p_j}\,\lambda_{\mathrm{SW}}^{(n)},
$$

the right-hand side being a finite sum of local residues. Identifying the
left-hand side with the prolonged period $a_D^{(n)}$ of
[Abelianisation of the MI integral on exceptional divisors](#prop:mi-sw-abelianisation) gives the residue-sum
shape: the period is computed by collecting residues, with no contour
integration — *once $E$ is known*.

**Scope.** The sum cannot range over all $k$ poles, nor can the period be
taken over a generating cycle of $\mathcal{S}_c$. $\mathbb{P}^1(\mathbb{C})$ has
$H_1 = 0$, so there is no generating cycle; and on a compact Riemann surface the
residues of a meromorphic $1$-form over *all* poles **sum to zero**, which would
give $a_D^{(n)} = 0$ at every level. Hence, whenever $a_D^{(n)} \neq 0$, the
enclosed set $E$ is a *proper* subset of $\{p_1,\dots,p_k\}$.

**Classical-jet vanishing.** Under the classical prolongation the level-$n$ form is
$d/dz$ applied to a meromorphic function, so it is exact, $\lambda = dg$. In a local
coordinate $t$ at any pole, the Laurent series of $g'(t)$ is the termwise derivative of
that of $g$ and has no $t^{-1}$ term. Every residue of $\lambda$ vanishes, and so does
every residue sum, whatever $E$ is.

**Bar-symmetry of the branch locus.** The sextic $D(z,1)$ has palindromic coefficients
$[16,24,35,50,35,24,16]$, so $z^6D(1/z,1)=D(z,1)$ and its zero set is stable under
$z\mapsto 1/z$. With $w=z+z^{-1}$, using $z^2+z^{-2}=w^2-2$ and $z^3+z^{-3}=w^3-3w$,
$z^{-3}D(z,1)=C(w)=16w^3+24w^2-13w+2$. Its discriminant is $-80000<0$, so $C$ has one
real root $w_0$ and a pair of complex conjugate roots; $C(-2)=-4<0<23=C(-1)$ places
$w_0\in(-2,-1)$. The two solutions of $z+z^{-1}=w_0$ are $e^{\pm i\theta}$ with
$2\cos\theta=w_0$, so they lie on the unit circle and are each fixed by $z\mapsto1/z$
(which is complex conjugation there). For a non-real root $w$ of $C$ the two solutions
of $z+z^{-1}=w$ are exchanged by $z\mapsto1/z$ and cannot lie on the unit circle, since
$|z|=1$ forces $w=z+\bar z\in\mathbb{R}$. The six branch points therefore split as
$2+4$, and the unit circle passes through two of them. $D(z,1)$ is squarefree, its
discriminant in $z$ being nonzero, so there are exactly six branch points for every $n$;
since $p(5)=7>6$, no bijection between poles and partitions of $n$ exists for $n\ge5$.

The body-order grading of the residue family (that the level-$n$ residue sum is the
$n$-body contribution, with per-block quantum-dimensional residues) and the pole-order
growth $X^{(n)}\sim(z-z_k)^{1/2-n}$ are not derived here; they require an explicit
formula for $\lambda_{\mathrm{SW}}^{(n)}$ on $J^nE$. $\qquad\blacksquare$
