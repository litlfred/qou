The leading bias of $\hat c_k$ is $c_{k+1}^{\mathrm{alg}}\,u_0$, which involves
the next algebraic coefficient. That coefficient is not known, but its
extracted value $\hat c_{k+1}$ is, and it differs from
$c_{k+1}^{\mathrm{alg}}$ only by a term of order $u_0$. Subtracting
$\hat c_{k+1}\,u_0$ therefore removes the bias up to an error of order
$u_0 \cdot u_0$. The computation makes this exact.

Write the bias hypothesis, $\hat c_j = c_j^{\mathrm{alg}} + c_{j+1}^{\mathrm{alg}}\,u_0$,
for $j = k$ and for $j = k+1$, and substitute both into the definition of
the corrected value:

$$
\hat c_k^{\mathrm{corr}}
\;=\; \hat c_k - \hat c_{k+1}\,u_0
\;=\; \bigl(c_k^{\mathrm{alg}} + c_{k+1}^{\mathrm{alg}}\,u_0\bigr)
    - \bigl(c_{k+1}^{\mathrm{alg}} + c_{k+2}^{\mathrm{alg}}\,u_0\bigr)\,u_0 .
$$

Expanding, the two terms $\pm\,c_{k+1}^{\mathrm{alg}}\,u_0$ cancel, which is
the purpose of the correction, and what is left is

$$
\hat c_k^{\mathrm{corr}} \;=\; c_k^{\mathrm{alg}} - c_{k+2}^{\mathrm{alg}}\,u_0^2 .
$$

The remainder $-c_{k+2}^{\mathrm{alg}}\,u_0^2$ is the linear bias of
$\hat c_{k+1}$ carried along by the factor $u_0$ (vanishing identically when
the ladder terminates with $c_{k+2}^{\mathrm{alg}} = 0$). Only commutative-ring
operations are used, so the identity holds for any sequence
$c^{\mathrm{alg}} \colon \mathbb{N} \to R$ and any $u_0$ in any commutative ring
$R$; no extracted number enters the argument.
$\blacksquare$
