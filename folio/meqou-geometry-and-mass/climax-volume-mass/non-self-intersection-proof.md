The obstruction comes from the pole of the deformed kernel. At $q \neq 1$ the
pairwise kernel of the categorical mass has a pole at separation $\lvert \hbar_q \rvert$
rather than at $0$, so the divergence that forbids a crossing sets in when two
non-adjacent strands come down to the distance $\lvert \hbar_q \rvert$ from each other. The
proof shows that this approach makes the two-point integral diverge
at least logarithmically. It is conditional on the three hypotheses of the statement: the kernel
identification (K) of [the $q$-deformed kernel lemma](#lem:nsi-q-deformed-kernel);
(B), that the rest of the two-point integral stays bounded below while the
approach takes place; and (C), that the arcs stay uniformly flat at the closest pair.

*Where the non-cocommutativity enters.* The universal $R$-matrix
$\mathcal{R} \in \mathcal{U}_q(\mathfrak{su}(2)) \hat{\otimes} \mathcal{U}_q(\mathfrak{su}(2))$
([Remark](#meqou-foundations:rem:r-matrix-braiding)) measures the failure of
$\sigma \circ \Delta = \Delta$. At $q = 1$ it is $1 \otimes 1$, the
comultiplication is cocommutative, $\hbar_q = 1 - q^{-1}$ vanishes, and the
kernel reduces to a multiple of the classical $1/r^2$, whose singularity sits
at $r = 0$. For $q \neq 1$, $\hbar_q \neq 0$, and by the lemma the kernel
becomes $[2]_q/(r^2 - \hbar_q^2)$ with a simple pole at $r = \hbar_q$ (at
$r = \lvert \hbar_q \rvert$ when $q < 1$). The nonzero length $\hbar_q$ is the
trace of non-cocommutativity in the kernel: it is the scale at which strands
start to repel without bound.

*The divergence.* Write $h = \lvert \hbar_q \rvert > 0$ and
$\varepsilon = d^2 - h^2$, which is positive for $d > h$ and tends to $0$ as
$d \downarrow h$. On the parameter square $[0, \rho]^2$ of (C) the denominator of the
kernel satisfies
$$
  0 < \varepsilon \leq r^2 - h^2 \leq \varepsilon + C(\sigma^2 + \tau^2).
$$
For $q > 0$ the numerator $[2]_q = q + q^{-1}$ is positive, so the kernel is positive on
the square and is bounded below by $[2]_q/(\varepsilon + C(\sigma^2 + \tau^2))$. It remains
to see that the integral of this comparison function diverges. For fixed $\sigma$, keep
only $0 \leq \tau \leq \sigma$, where $\tau^2 \leq \sigma^2$; the integral over $\tau$ is at least
$[2]_q\,\sigma/(\varepsilon + 2C\sigma^2)$, and the integral of that over $\sigma$ is elementary:
$$
  \iint_{[0,\rho]^2} \frac{[2]_q\, d\sigma\, d\tau}{r^2 - h^2}
  \;\geq\; \int_0^\rho \frac{[2]_q\,\sigma\, d\sigma}{\varepsilon + 2C\sigma^2}
  \;=\; \frac{[2]_q}{4C}\,\log\frac{\varepsilon + 2C\rho^2}{\varepsilon}.
$$
The two-dimensional measure is what makes the outcome a logarithm: the area
$\sigma\,d\sigma$ just fails to absorb the $1/\sigma^2$ singularity that the kernel acquires at
$\varepsilon = 0$. As $d \downarrow h$ the right-hand side tends to $+\infty$, because $C$ and
$\rho$ do not depend on $d$. By (B) the rest of the two-point integral is bounded below, so
$\mathfrak{m}(\varrho) \to \infty$.

*Where (C) comes from.* The lower bound says that $d$ is the closest separation. For
the upper bound, let the arcs be twice differentiable with speed at most $V$ and
acceleration at most $K$, let the closest pair be interior to both, and let $r \leq L$ on the
square. The first derivatives of $r^2$ vanish at the closest pair, and its second derivatives
are at most $2V^2 + 2LK$ in absolute value, so Taylor's formula gives the bound with
$C = 2(V^2 + LK)$. A family of arcs with uniformly bounded speed and acceleration therefore satisfies
(C). Some uniformity is needed: if the arcs sharpen to two corners meeting tip to
tip, $r$ grows linearly in $\lvert\sigma\rvert + \lvert\tau\rvert$ in the limit, and the
integral of the kernel near the closest pair stays bounded.

*Reading.* A filament that starts with all non-adjacent strands farther apart
than $\lvert \hbar_q \rvert$ cannot be deformed, at finite categorical mass, into one where
two of them meet: they would first have to pass through separation $\lvert \hbar_q \rvert$.
The same mechanism is classical at $q = 1$, where the Möbius energy itself
diverges at a double point; the deformation moves the barrier from $r = 0$ out
to the finite radius $\lvert \hbar_q \rvert$. $\square$
