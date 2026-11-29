*(One-line ring identity.)*

Substitute the bias hypothesis for both $\hat c_k$ and $\hat c_{k+1}$:

$$
\hat c_k^{\mathrm{corr}}
\;=\; \hat c_k - \hat c_{k+1} \cdot u_0
\;=\; (c_k^{\mathrm{alg}} + c_{k+1}^{\mathrm{alg}} \cdot u_0)
    - (c_{k+1}^{\mathrm{alg}} + c_{k+2}^{\mathrm{alg}} \cdot u_0) \cdot u_0
$$

$$
\;=\; c_k^{\mathrm{alg}} + c_{k+1}^{\mathrm{alg}} \cdot u_0
    - c_{k+1}^{\mathrm{alg}} \cdot u_0 - c_{k+2}^{\mathrm{alg}} \cdot u_0^2
\;=\; c_k^{\mathrm{alg}} - c_{k+2}^{\mathrm{alg}} \cdot u_0^2.
$$

The cross-talk at order $u_0^2$ remains; modulo $u_0^2$, the
bias-corrected value equals $c_k^{\mathrm{alg}}$. $\blacksquare$
