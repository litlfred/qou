*Let $R$ be a commutative ring in which $6 \neq 0$. If $s \colon R \times R \to R$ satisfies $s(3, n) = s(3, 0)$ for every $n \in R$, then $s$ cannot coincide with the linear function $(N, n) \mapsto 11N - 2n$.*

Three standard discrete rational families depending only on a level $k$, a deformation parameter $q$, or a separation parameter $\ell$ are independent of $n$ and satisfy the following exact polynomial identities:

- *Rational weight step:* For $F(k) = (N^2 - 1)k/(k + N)$, the cleared forward difference $(k + 1)(k + N) - k(k + 1 + N)$ equals $N$, so $F(k + 1) - F(k)$ has cleared numerator $(N^2 - 1)N$ (`ocneanu_power_law_and_discrete_step`).
- *Level-$3$ branching step:* For $J(k, q) = \bigl((k + 3)q^8 + (2k + 2)q^4 + 5k - 5\bigr)/(8k q^2)$, the cleared forward difference $J(k + 1, q) - J(k, q)$ has numerator $-8 q^2 (q^2 - 1)(q^2 + 1)(3q^4 + 5)$. Over a strictly ordered ring with $q > 1$ invertible, this numerator is strictly negative at $q$ and strictly positive at $q^{-1}$ (`jmSu3_discrete_step_sign_flips_ordered`).
- *Channel Casimir gap:* For quadratic Casimirs $c_1, c_2$, the doubled exponent difference $(c_R - c_1 - c_2)$ between $c_R = N$ and $c_R = 0$ equals $N$ independently of $c_1, c_2$; the linear form $N(\kappa_1 \log \ell - \kappa_2 \theta)$ is independent of $\ell$ whenever $\kappa_1 = 0$ (`kz_real_patch_q_zero_running_and_no_resonance`).

> **Scope.** The statement excludes these three quantities as sources of the one-loop slope, as long as $k$, $q$ and $\ell$ do not themselves depend on $n$. It does not show that no quantity of the model can produce it. In the Lean development, the condition that a given slope function equals $11N - 2n$ is a named premise, with no instance; no scale variable is constructed.
