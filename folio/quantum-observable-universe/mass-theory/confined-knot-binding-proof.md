**Proof sketch.** The argument below proves the cancellation of the extremal channels and the form of $\hat{V}_{\mathrm{pn}}$ for the Wedderburn weights $W_\lambda = w_\lambda = d_q(\lambda)^2/[n]_q!$. It does not prove that the standard representation generates the pair term $\delta_\times$, nor any statement about the product of character ratios across levels, which the statement itself records as not evaluable in one convention. For the Markov weights $y_\lambda$ at $z = q^3/(q^2+1)$ the first step fails, since $y_{(1,1,1)} = 0 \neq y_{(3)}$. The quantity $\chi_{\mathrm{std}}$ is the transfer-matrix value, not the ordinary character: $\mathrm{tr}_{V_{(2,1)}}(\sigma_i - h_{\mathrm{A}}/2) = (q - q^{-1}) - h_{\mathrm{A}} = 0$.

With $W_\lambda = w_\lambda$, the equality $W_{\mathrm{sym}} = W_{\mathrm{alt}}$ follows from
$\dim_q(\lambda_{\mathrm{sym}}) = \dim_q(\lambda_{\mathrm{alt}}) = 1$
for the one-dimensional representations of $H_3(R, q)$.
The Wedderburn weight is $w_\lambda = d_q(\lambda)^2 / [n]_q!$,
and $d_q((3)) = d_q((1,1,1)) = 1$.

For the symmetric crossing $(c, d) = (1, -h_{\mathrm{A}}/2)$:

$$
  \chi_{\mathrm{sym}} + \chi_{\mathrm{alt}}
  = (q - h_{\mathrm{A}}/2) + (-q^{-1} - h_{\mathrm{A}}/2)
  = q - q^{-1} - h_{\mathrm{A}} = 0
$$

since $h_{\mathrm{A}} = q - q^{-1}$.  Therefore the weighted sum vanishes:
$W_{\mathrm{sym}} \cdot \chi_{\mathrm{sym}} +
W_{\mathrm{alt}} \cdot \chi_{\mathrm{alt}}
= W_{\mathrm{sym}}(\chi_{\mathrm{sym}} + \chi_{\mathrm{alt}}) = 0$.

The standard-representation volume $z - h_{\mathrm{A}}/2$ follows from the
:refterm[transfer matrix]{#transfer-matrix-operator} with initial condition $(a_0, b_0) = (0, 1)$:
$(a, b) = (1, -h_{\mathrm{A}}/2)$, giving
$\chi_{\mathrm{std}} = z \cdot 1 + (-h_{\mathrm{A}}/2) = z - h_{\mathrm{A}}/2$. $\square$
