Three elementary facts are sometimes read as steps toward asymptotic freedom or a lattice continuum limit. The first is integer arithmetic and the other two are proved over strictly ordered commutative rings; each stops short of the physical claim.

*The one-loop sign.* The number $33 - 2n$ of [the two-loop proposition](#prop:exact-two-loop-qcd-upward-compression) is positive exactly for $n \leq 16$ flavours. The standard spin factor $12s^2 - 1$ is $11$ for spin $s = 1$ and $-1$ for $s = 0$, and $33 - 12 = 21$ at $n = 6$ splits as $11 \cdot 3 - 2 \cdot 6$ (`gwp_threeBetaZero_sign_and_spin1_split`). The first formula is the one-loop calculation of \cite{gross-wilczek1973} \cite{politzer1973}; the second is the later reading of its sign through the spin of the particle in the loop, due to Nielsen and Hughes \cite{nielsen1981,hughes1980,hughes1981}. Neither is derived from the model.

*Heat steps.* Let $1 < q_1 < q_2$, $m \geq 1$, $\tau > 0$ and $\tau(q_2 - 1)^2 < 1$. Then

$$
  0 < \bigl(1 - \tau(q_2 - 1)^2\bigr)^m < \bigl(1 - \tau(q_1 - 1)^2\bigr)^m ,
$$

so the linearised heat step decays faster at the larger $q$. With three times the $\mathrm{SU}(3)$ Casimirs, $3C_F = 4$ and $3C_A = 9$, in place of $(q - 1)^2$, the adjoint step $1 - 9\tau$ lies below the fundamental step $1 - 4\tau$ (`qLaplacian_heat_step_monotone_and_casimir_screening`). This scalar comparison contains no spin term, so it does not produce the $11$. A relation between $\tau$ and the logarithm of a renormalisation scale would be a separate assumption; it is not stated here.

*A positive form on three channels.* For weights $w_1, w_2, w_3 > 0$, the form $\langle f, g \rangle = \sum_i w_i f_i g_i$ is positive definite and satisfies the Cauchy–Schwarz inequality, and each $w_i$ is less than $w_1 + w_2 + w_3$ (`os_reflection_positivity_cauchy_schwarz_and_simplex`). For $q > 1$ with $q^4 < q^2 + 1$, the polynomials $q^2 + 1$, $q^4 + q^2 + 1$, $q^4 - q^2 + 1$ and $q^2 + 1 - q^4$ are positive (`hecke3_plancherel_weights_pos_below_golden`). A diagonal form with positive weights is much less than reflection positivity. That is proved for the Haar state on the [thermal circle](#meqou-geometry-and-mass:prop:haar-state-thermal-reflection-positivity), and for [a field on that circle with space](#prop:os-reflection-positivity-from-reeb), in which separate points are independent. The form here has no time reflection and no continuum limit.

In $(\sigma_1\sigma_2^{-1})^3$ the three strands return to their places with every pairwise linking sum and every self-crossing sum equal to $0$ (`borromean_pure_braid_zero_pairwise_and_self_writhe_with_quartic_skein`).

> **Scope.** Three named premise classes mark the places where a scale relation, a continuum limit and a crossing-balanced word for a single quark would enter. Their formal content is much weaker than these names: the first asks only that a number equal $11N - 2n$ and be positive, the second that a given number be positive, the third that a given word have writhe $0$. Each is satisfied by sample values, which is a consistency check, and no instance is given. The scale relation and the continuum limit themselves are not formalised.
