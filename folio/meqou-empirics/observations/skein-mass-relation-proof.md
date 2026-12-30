The idea is to test a would-be skein relation on one crossing of the figure-eight knot. Changing or smoothing that crossing produces links with no hyperbolic volume, so a volume-proportional mass vanishes on them and the relation collapses to a multiple of the mass of $4_1$ alone. Since $4_1$ does have volume, the relation can only hold with zero coefficients.

Take any volume-proportional ansatz $\mathfrak{m}(K) = m_e\,\mathrm{Vol}(K)\,\rho(K)/\hbar_q^2$ (including $\rho \equiv 1$),
with $m_e \neq 0$ and $\rho(4_1) \neq 0$, and suppose a relation

$$
  a\,\mathfrak{m}(L_+) + b\,\mathfrak{m}(L_-) = c\,\mathfrak{m}(L_0)
$$

held for every skein triple, with $(a, b) \neq (0, 0)$.

The figure-eight knot $4_1$ is the closure of
$\sigma_0\cdot\sigma_1^{-1}\sigma_0\sigma_1^{-1}$. Let $x$ be the crossing of
the first letter, which is positive. Changing $x$ gives
$\sigma_0^{-1}\sigma_1^{-1}\sigma_0\sigma_1^{-1}$. The braid relation gives
$\sigma_0^{-1}\sigma_1^{-1}\sigma_0 = \sigma_1\sigma_0^{-1}\sigma_1^{-1}$, so this
braid is $\sigma_1\sigma_0^{-1}\sigma_1^{-2}$, which is conjugate to
$\sigma_0^{-1}\sigma_1^{-1}$; two [Markov moves](#meqou-foundations:prop:markov-theorem) remove its
two crossings, and its closure is the unknot. Smoothing $x$ gives
$\sigma_1^{-1}\sigma_0\sigma_1^{-1}$, which is conjugate to
$\sigma_0^{-2}\sigma_1$; one Markov move leaves $\sigma_0^{-2}$, whose closure is
the Hopf link. So $(L_+, L_-, L_0) = (4_1, \unknot, \mathrm{Hopf})$. The
complements of the unknot and of the Hopf link are a solid torus and
$T^2 \times I$, which carry no hyperbolic structure, so their hyperbolic
volume is $0$ \cite{thurston1978}. The relation gives
$a\,\mathfrak{m}(4_1) = 0$.

The figure-eight knot is amphichiral, and mirroring reverses the sign of
every crossing while preserving hyperbolic volume. Applying the mirror to
the triple above produces a triple $(L_+, L_-, L_0) = (\unknot, 4_1, \mathrm{Hopf}^*)$
in which every term other than $4_1$ again has volume $0$, so
$b\,\mathfrak{m}(4_1) = 0$.

Since $(a, b) \neq (0, 0)$, $\mathfrak{m}(4_1) = 0$. But the complement of
$4_1$ is [hyperbolic](#meqou-geometry-and-mass:thm:figure-eight-complement) with $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3) > 0$,
and $m_e$, $\rho(4_1)$ are non-zero, so $\mathfrak{m}(4_1) \neq 0$. Hence no
such relation exists. The step holds over any field, with the three volumes as inputs. $\square$
