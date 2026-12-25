The proposed strategy for [global regularity](#conj:q-ns-wellposedness) rests on
three mechanisms available in the $q$-deformed model when $q > 1$.

**Step 1: Exponential UV damping.**
The $q$-Laplacian eigenvalues $[k]_q^2$ grow as
$q^{2k}/(q-q^{-1})^2$ for large $k$
([Kelvin dispersion](#prop:kelvin-dispersion-derivation)).
Mode $k$ dissipates at rate
$\gamma_k = \nu_q [k]_q^2 / L_q^2$, growing exponentially in
$k$.  The enstrophy $\Omega(t) = \sum_k [k]_q^2 |\hat{v}_k|^2$
satisfies $d\Omega/dt \leq -\nu_q [1]_q^2\Omega + C\Omega^{3/2}$.
At $q = 1$ the damping coefficient vanishes; at $q > 1$ it
provides a linear restoring term.

**Step 2: Effective cascade cutoff.**
For a flow spanning $N$ grains, the [Planck--Reynolds number](#rem:planck-reynolds)
$\mathrm{Re}(N) = 2N$ bounds the inertial-range modes via
$N_{\mathrm{eff}} \leq \lfloor \log_q(\mathrm{Re}(N)^{3/4})
\rfloor < \infty$.  Modes above $N_{\mathrm{eff}}$ lie in the
exponential dissipation tail, motivating finite-dimensional Galerkin
truncations that are globally well-posed by Picard--Lindelöf before
passing to the full modal hierarchy.

**Step 3: Parabolic bootstrap.**
On any truncated modal system, parabolic damping yields $v \in C^\infty$
for $t > 0$, with uniform-in-truncation control sought from the
exponential $[k]_q^2$ weights.

| Mechanism | Role | Failure at $q = 1$ |
|---|---|---|
| Exponential eigenvalue growth | UV regularisation | $[k]_1 = k$ (polynomial) |
| Positive viscosity $\nu_q > 0$ | Enstrophy damping | $\nu_1 = 0$ |
| Finite cascade depth | Dimensional reduction | $N_{\mathrm{eff}} \to \infty$ |

The dissipation term $2\nu_q\sum_k [k]_q^2 |\hat{v}_k|^2$ in
the energy inequality converges absolutely for $q > 1$ because
$[k]_q^2 |\hat{v}_k|^2$ decays faster than any geometric
series.  This absolute convergence — absent at $q = 1$ — is
the analytic content of the exponential UV cutoff.
