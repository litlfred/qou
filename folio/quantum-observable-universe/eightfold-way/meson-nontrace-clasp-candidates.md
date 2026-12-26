*Let $\beta(n_1, n_2) = \sigma_1^{n_1}\sigma_2^{-n_2}\sigma_1\sigma_2^{-1}$ be the clasp word, with $\pi = \beta(3, 3)$ and $K = \beta(3, 5)$, and let $M(n_1, n_2) \in SL_2(\mathbb Z)$ be its image under $B_3 \to SL_2(\mathbb Z)$.*

1. *$\operatorname{tr} M(3, 3) = 27$ and $\operatorname{tr} M(3, 5) = 41$* (`clasp_traces`)*, and $41 \neq 12 \cdot 27$, $41^2 \neq 12 \cdot 27^2$* (`trace_ratio_ne`).
2. *In a commutative ring, if $ad - bc = 1$ then $\det(I - M) = 2 - (a + d)$ for $M = \begin{pmatrix} a & b \\ c & d \end{pmatrix}$* (`det_one_sub`)*. Further $|2 - 27| = 25$, $|2 - 41| = 39$ and $39 \neq 12 \cdot 25$* (`determinant_ratio_ne`).
3. *In a strictly ordered commutative ring, if $\tau \ge 3$, $\lambda \ge 1$ and $\lambda^2 - \tau\lambda + 1 = 0$, then $\tau - 1 < \lambda \le \tau$* (`dilatation_bounds`).
4. *In a strictly ordered commutative ring, if $\lambda_\pi, \lambda_K \ge 1$ with $\lambda_\pi^2 - 27\lambda_\pi + 1 = 0$ and $\lambda_K^2 - 41\lambda_K + 1 = 0$, then $\lambda_K < 12\lambda_\pi$ and $\lambda_K^2 < 12\lambda_\pi^2$* (`dilatation_ratio_ne`).

These are three candidates for a meson mass that is not the trace of [the mass identity](#def:mass-identity): the trace of the $SL_2(\mathbb Z)$ monodromy, the value $|2 - \operatorname{tr} M|$, which is $|\det(I - M)|$ by item 2, and the dilatation, the root $\lambda \ge 1$ of the characteristic polynomial. For none of them is the kaon value $12$ times the pion value, nor its square $12$ times the pion square. They were explored and none is adopted; the mass identity stays the trace.

> **Scope.** The clasp words and their $SL_2(\mathbb Z)$ images are definitions. Reading $|\det(I - M)|$ as the determinant of the closed link is not formalised here. The Alexander polynomial and the Burau determinant, which also give ratio $1$ at $q = 1$, are checked in a computational probe, not in Lean. The candidates were preregistered. The measured $m_K^2/m_\pi^2 \approx 12$ is only a comparator.
