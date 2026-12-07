The idea is to test a would-be skein relation on one crossing of the figure-eight knot. Changing or smoothing that crossing produces links with no hyperbolic volume, so a volume-proportional mass vanishes on them and the relation collapses to a multiple of the mass of $4_1$ alone. Since $4_1$ does have volume, the relation can only hold with zero coefficients.

Take any volume-proportional ansatz $\mathfrak{m}(K) = m_e\,\mathrm{Vol}(K)\,\rho(K)/\hbar_q^2$ (including $\rho \equiv 1$),
with $m_e \neq 0$ and $\rho(4_1) \neq 0$, and suppose a relation

$$
  a\,\mathfrak{m}(L_+) + b\,\mathfrak{m}(L_-) = c\,\mathfrak{m}(L_0)
$$

held for every skein triple, with $(a, b) \neq (0, 0)$.

In the standard diagram of the figure-eight knot $4_1$ there is a
crossing $x$ such that changing $x$ gives the unknot and smoothing $x$
gives the Hopf link; this is the first step of the Conway skein
computation of $\nabla_{4_1}$ \cite{lickorish1997}. Orient $4_1$ so that
$x$ is positive; then $(L_+, L_-, L_0) = (4_1, 0_1, \mathrm{Hopf})$. The
complements of the unknot and of the Hopf link are a solid torus and
$T^2 \times I$, which carry no hyperbolic structure, so their hyperbolic
volume is $0$ \cite{thurston1978}. The relation gives
$a\,\mathfrak{m}(4_1) = 0$.

The figure-eight knot is amphichiral, and mirroring reverses the sign of
every crossing while preserving hyperbolic volume. Applying the mirror to
the triple above produces a triple $(L_+, L_-, L_0) = (0_1, 4_1, \mathrm{Hopf}^*)$
in which every term other than $4_1$ again has volume $0$, so
$b\,\mathfrak{m}(4_1) = 0$.

Since $(a, b) \neq (0, 0)$, $\mathfrak{m}(4_1) = 0$. But the complement of
$4_1$ is hyperbolic with $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3) > 0$,
and $m_e$, $\rho(4_1)$ are non-zero, so $\mathfrak{m}(4_1) \neq 0$. Hence no
such relation exists. In Lean this step is `QOU.Experimental.no_skein_relation_volume`, over any field, with the three volumes as inputs.

For $\mathfrak{m} = |\mathrm{tr}_M(\cdot)|$, the Hecke skein relation gives
$\mathrm{tr}_M(L_+) - \mathrm{tr}_M(L_-) = (q - q^{-1})\,\mathrm{tr}_M(L_0)$ up
to framing and normalisation; taking absolute values yields only the
inequality $\bigl|\mathfrak{m}(L_+) - \mathfrak{m}(L_-)\bigr| \le |q - q^{-1}|\,\mathfrak{m}(L_0)$,
not a linear relation among the masses.

The second paragraph of the remark requires no proof: the relation
$m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$ is the second calibration
([three-calibration discipline](#def:three-calibration-discipline)), the
equation that defines $q_0$, not a consequence of the formula. $\square$
