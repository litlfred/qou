The obstruction comes from the pole of the deformed kernel. At $q \neq 1$ the
pairwise kernel of the categorical mass has a pole at separation $\hbar_q$
rather than at $0$, so the divergence that forbids a crossing sets in when two
non-adjacent strands come down to the distance $\hbar_q$ from each other. The
proof shows that this approach makes the two-point integral diverge
logarithmically. It is conditional on the two hypotheses of the statement: the kernel
identification (K) of [the $q$-deformed kernel lemma](#lem:nsi-q-deformed-kernel),
and (B), that the rest of the two-point integral stays bounded below while the
approach takes place.

*Where the non-cocommutativity enters.* The universal $R$-matrix
$\mathcal{R} \in \mathcal{U}_q(\mathfrak{su}(2)) \hat{\otimes} \mathcal{U}_q(\mathfrak{su}(2))$
([Remark](#rem:r-matrix-braiding)) measures the failure of
$\sigma \circ \Delta = \Delta$. At $q = 1$ it is $1 \otimes 1$, the
comultiplication is cocommutative, $\hbar_q = 1 - q^{-1}$ vanishes, and the
kernel reduces to a multiple of the classical $1/r^2$, whose singularity sits
at $r = 0$. For $q \neq 1$, $\hbar_q \neq 0$, and by the lemma the kernel
becomes $[2]_q/(r^2 - \hbar_q^2)$ with a simple pole at $r = \hbar_q$ (at
$r = \lvert \hbar_q \rvert$ when $q < 1$). The nonzero length $\hbar_q$ is the
trace of non-cocommutativity in the kernel: it is the scale at which strands
start to repel without bound.

*The divergence.* Write $h = \lvert \hbar_q \rvert > 0$, so that by (K) the
kernel is $[2]_q/(r^2 - h^2)$. Let two non-adjacent arcs of $\varrho$, near
parameters $s_0$ and $t_0$, have closest separation $d > h$, and write
$d = h + \eta$ with $\eta > 0$. In local coordinates $(\sigma, \tau)$
around $(s_0, t_0)$ the squared separation is
$r^2 = d^2 + Q(\sigma, \tau) + \dots$, where $Q$ is a positive semidefinite
quadratic form (positive definite when the arcs cross transversally). Then

$$
  r^2 - h^2 = 2h\eta + \eta^2 + Q(\sigma, \tau) + \dots,
$$

which is positive; since $q[2]_q = q^2 + 1 > 0$, the numerator $[2]_q$ has the
sign of $q$, so for $q > 0$, as in the statement, the kernel is positive on this neighbourhood and no
cancellation of sign occurs there. Its integral over a small disc is
comparable to

$$
  \iint \frac{d\sigma\, d\tau}{2h\eta + Q(\sigma, \tau)}
  \;\sim\; \frac{\pi}{\sqrt{\det Q}}\,\log\frac{1}{\eta}
  \qquad (\eta \to 0)
$$

in the transversal case, and grows faster when the arcs approach in parallel,
since $Q$ then degenerates. Either way the contribution of the approaching
pair tends to $+\infty$ as $d \downarrow h$. By (B) the remainder of the
two-point integral is bounded below, so $\mathfrak{m}(\varrho) \to \infty$.

The Lean declaration `QOU.BraidsAndKnots.non_self_intersection_of_divergent_bound` checks the last step over an ordered field, with bounds in place of limits: if the mass is at least $g(d) + B_0$ for every $d > h$, where $g$ is the contribution of the approaching pair and exceeds every bound as $d \downarrow h$, then so does $\mathfrak{m}(\varrho)$. The disc estimate that makes $g$ grow like $\log(1/\eta)$ is not formalised.

*Reading.* A filament that starts with all non-adjacent strands farther apart
than $\hbar_q$ cannot be deformed, at finite categorical mass, into one where
two of them meet: they would first have to pass through separation $\hbar_q$.
The same mechanism is classical at $q = 1$, where the Möbius energy itself
diverges at a double point; the deformation moves the barrier from $r = 0$ out
to the finite radius $\hbar_q$. $\square$
