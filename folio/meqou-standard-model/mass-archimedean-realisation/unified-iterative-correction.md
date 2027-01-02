The unified iterative correction accumulates binding energy sequentially over the Young seminormal trace. It is a definition, and its comparison with measured binding energies is recorded separately; the one mathematical fact it rests on, the minimality of the subtrahend, is shown below. For a partition $\lambda \vdash k$ write

$$
  u_\lambda \;=\; \frac{w_\lambda}{d_\lambda} \;-\; \frac{1}{[k]_q!},
  \qquad
  \varrho_\lambda(s) \;=\; \frac{1}{\mu_\lambda + s},
  \qquad
  s_\ast \;=\; \frac{q_0 - 1}{q_0},
$$

where $w_\lambda$ is the $q$-deformed Wedderburn weight, $d_\lambda = \dim V_\lambda$, and $\mu_\lambda = \sum_{\square \in \lambda} [c(\square)]_q\,[c(\square)+1]_q$ is the Jucys–Murphy $q$-Casimir eigenvalue on the $\lambda$-block, so that $\varrho_\lambda$ is the [$q$-resolvent](#meqou-foundations:def:q-resolvent) evaluated at the Planck-step Reeb frequency $s_\ast$. The per-partition contribution is

$$
  B_\lambda(Z, N)
  = m_e \cdot H_q(\lambda) \cdot u_\lambda \cdot \varrho_\lambda(s_\ast) \cdot
    \big( \ln\big| \mathrm{tr}\, \mathbf{M}_\lambda^{(0..A)} \big| -
          \ln d_\lambda \big),
$$

and the total unified correction is defined as the sum of $B_\lambda(Z, N)$ over every enumerated $\lambda$.

Only multi-dimensional mixing partitions carry a non-zero $u_\lambda$: with $w_\lambda = \dim_q(\lambda)^2/[k]_q!$ and $q > 0$, one has $w_\lambda/d_\lambda \ge 1/[k]_q!$ for every $\lambda \vdash k$, with equality exactly when $d_\lambda = 1$, that is at $(k)$ and $(1^k)$. So $u_\lambda \ge 0$, and the subtrahend annihilates the two one-dimensional blocks at every level and nothing else.

The inequality holds because the quantum dimension $\dim_q(\lambda) = [k]_q!/\prod_{\square}[h(\square)]_q$ is a Laurent polynomial in $q$, invariant under $q \mapsto q^{-1}$, with non-negative integer coefficients summing to $d_\lambda$ (it counts the standard tableaux of shape $\lambda$ by a symmetric statistic). For $q > 0$, pairing $q^{e}$ with $q^{-e}$ and using $q^{e} + q^{-e} \ge 2$ gives $\dim_q(\lambda) \ge d_\lambda$, so

$$
  \frac{w_\lambda}{d_\lambda} = \frac{\dim_q(\lambda)^2}{d_\lambda\,[k]_q!} \;\ge\; \frac{d_\lambda}{[k]_q!} \;\ge\; \frac{1}{[k]_q!},
$$

with equality in the second step exactly when $d_\lambda = 1$, and then $\dim_q(\lambda) = 1$ gives equality in the first.

The formulation has no special cases. Each atomic step computes an energy increment from the transition trace difference, and the increments telescope, so the per-partition total depends on the running product only through its final trace. The same algebraic step is used for every value of $A$.

**No sign selection on blocks**

The sum above is unrestricted. Restricting it to those $\lambda$ with $\mathrm{tr}\, \mathbf{M}_\lambda^{(0..A)} \le 0$ is not a consequence of the Frobenius positivity constraint, as the following shows.

Complementary slackness for a Frobenius positivity constraint $\langle \Phi, \pi_\lambda \rangle \ge 0$ makes *tight* mean $\mathrm{tr} = 0$, not $\mathrm{tr} \le 0$. Under that reading every selected block contributes the same constant and the total reads nothing about the nucleus; the selected set also meets the domain of $\ln|\cdot|$ nowhere.

The [operator-selection programme](#meqou-geometry-and-mass:prop:operator-selection-lp) is degenerate as well ([its degeneracy](#meqou-geometry-and-mass:rem:operator-selection-lp-degeneracy)): its objective is bounded below by its own first constraint, its net-constraint dual vanishes whenever a zero-objective feasible point exists and the box-constraint dual $w^*$ is zero, or the Gram matrix has a radical vector with non-zero coefficient sum (as at $H_3$), and its minimiser set is then a positive-dimensional face, so complementary slackness on that programme cannot single out a partition set at all.

Nor was the restriction a perturbation. Summing over all $\lambda$ instead gives a total larger by a factor of $1.93$ at $A = 2$ and $1.95$ at $A = 4$, evaluated at the production truncation $k_{\mathrm{exact}} = 11$; at $k_{\mathrm{exact}} = 4$ the same two factors are $4.60$ and $3.40$. The quantity is strongly truncation-dependent — the unrestricted $A = 2$ total spans a factor of $43$ across $k_{\mathrm{exact}} = 4 \ldots 11$ — so neither factor means anything quoted without its tier. The two readings coincide only when the excluded blocks happen to cancel exactly.

Removing the restriction is not an accuracy improvement. At $A = 2$ the AME2020 \cite{ame2020} binding is $+2.2246\;\mathrm{MeV}$, and the restricted and unrestricted totals are both negative, the unrestricted one lying further from the measured value. What the removal discards is a selection step whose stated justification is false, not a term that was bringing the prediction closer to the data.

The name $u_\lambda$ is a per-partition weight in closed form. It is not the net-constraint dual of the operator-selection programme, which vanishes. With $g_\lambda = w_\lambda/d_\lambda$ and $m = 1/[k]_q!$ it is the reduced cost $g_\lambda - m$ of the [partition-indexed program](#prop:partition-shadow-prices): the price of the constraint $x_\lambda \ge 0$. The price of the Frobenius constraint $g_\lambda x_\lambda \ge 0$ with free variables is a different number, $u_\lambda/g_\lambda$. At $H_3$ the vector $(u_\lambda)$ is $(0,\,0.16695,\,0)$. It is written $y_\lambda$ in the compute, where it is evaluated by `hecke_core_legacy.lp_shadow_price`; it is not the Markov partition weight of the same glyph.
