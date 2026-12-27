*Let $\pi \colon \mathrm{BMW}_n(R) \to H_n(R, q)$ be the quotient by the ideal of the cup-caps, and let $s \colon H_n(R, q) \to \mathrm{BMW}_n(R)$ be the linear section that sends each standard basis element $T_w$ to the product of the $t_i$ along a reduced word for $w$, so that $\pi \circ s = \mathrm{id}$. The **curvature** of $x \in \mathrm{BMW}_n(R)$ is $C(x) = x - s(\pi x)$; it lies in the ideal of the cup-caps. Write the Kauffman trace of $\mathrm{BMW}_n(R)$ in block form, $\mathrm{tr}_K = \sum_\mu y_\mu \chi^\mu$, where the block $\mu = (k, \lambda)$, $\lambda \vdash n - 2k$, has $k$ cup-caps. The **:defterm[curvature-rank]{#curvature-rank}** of $x$ is the least number of cup-caps of a block on which the trace of its curvature has a nonzero term,*

$$
  r(x) \;:=\; \min\{\, k : \mu = (k, \lambda),\; y_\mu\, \chi^\mu\bigl(C(x)\bigr) \neq 0 \,\},
$$

*and $r(x) := \infty$ when there is no such block. For a braid word $\beta$, $r(\beta)$ is the curvature rank of its image in $\mathrm{BMW}_n(R)$.*

When the characters of the blocks without cup-caps factor through $\pi$, every curvature rank is at least $1$, since the curvature is zero in $H_n(R, q)$. A word already in normal form is in the image of $s$, so it has no curvature and its rank is $\infty$.
