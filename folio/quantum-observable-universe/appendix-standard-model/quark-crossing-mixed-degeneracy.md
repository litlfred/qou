*Let $R$ be a commutative ring with $q_V q_V^{-1} = 1$ and $q_W q_W^{-1} = 1$. Write $\lambda_{\pm\pm}$ for the four products*
$$
\lambda_{++} = q_Wq_V, \quad \lambda_{+-} = -q_Wq_V^{-1}, \quad \lambda_{-+} = -q_W^{-1}q_V, \quad \lambda_{--} = q_W^{-1}q_V^{-1}.
$$
*(for Hecke crossings $R_V$, $R_W$ with eigenvalues $q_V, -q_V^{-1}$ and $q_W, -q_W^{-1}$ these are the eigenvalues of $R_W \otimes R_V$ on $W \boxtimes V$; that identification is standard and not part of the Lean statement).*

1. *(Factorisations.) $\lambda_{+-} - \lambda_{-+} = -q_W^{-1}q_V^{-1}(q_W - q_V)(q_W + q_V)$ and $\lambda_{++} - \lambda_{--} = q_W^{-1}q_V^{-1}(q_Wq_V - 1)(q_Wq_V + 1)$.*
2. *(Special points.) If $q_W = q_V$ then $\lambda_{+-} = \lambda_{-+} = -1$. If $q_W = q_V^{-1}$ then $\lambda_{++} = \lambda_{--} = 1$ and $\lambda_{+-} - \lambda_{-+} = q_V^2 - q_V^{-2}$.*
3. *(Degeneracy criterion.) Over a strictly ordered commutative ring with $q_V, q_W > 0$: $\lambda_{+-} = \lambda_{-+}$ if and only if $q_W = q_V$.*
4. *(Opposite chirality.) If moreover $1 < q_V$ and $q_W = q_V^{-1}$, then $\lambda_{-+} = -q_V^2 < -q_V^{-2} = \lambda_{+-}$.*

So among positive parameters the two mixed eigenvalues $\lambda_{+-}, \lambda_{-+}$ of the product crossing are degenerate only for equal parameters, where both equal the Fermi sign $-1$; inverse parameters instead make the two pure eigenvalues equal to $+1$ and split the mixed pair. The corpus reads $W$ as the colour strand and $V$ as the weak strand of a quark, so that equal exponents ($s = 1$ in the Cartan equation $a(3s + 1) = 3s$, forced at $a = 3/4$) give a degenerate Fermi crossing; that reading, and the identification of $a$ with the Cartan normalisation on $5 = V \oplus W^*$, are interpretation and not part of the statement.
