On the matrix generators $U = \bigl(\begin{smallmatrix}\alpha & \beta \\ \gamma & \delta\end{smallmatrix}\bigr)$ with coproduct $\Delta(U_{ij}) = \sum_k U_{ik} \otimes U_{kj}$, right convolution $R_{\chi_v} = (\mathrm{id} \otimes \chi_v) \circ \Delta$ multiplies column $0$ by $v$ and column $1$ by $v^{-1}$, sending $(\alpha, \beta, \gamma, \delta) \mapsto (v\alpha, v^{-1}\beta, v\gamma, v^{-1}\delta)$, while left convolution $L_{\chi_u} = (\chi_u \otimes \mathrm{id}) \circ \Delta$ multiplies row $0$ by $u$ and row $1$ by $u^{-1}$, sending $(\alpha, \beta, \gamma, \delta) \mapsto (u\alpha, u\beta, u^{-1}\gamma, u^{-1}\delta)$. Both $L_{\chi_u}$ and $R_{\chi_v}$ are $R$-algebra homomorphisms, so their composite $L_{\chi_u} \circ R_{\chi_v}$ is the $R$-algebra homomorphism sending

$$
  (\alpha, \beta, \gamma, \delta) \;\longmapsto\; \bigl(uv\,\alpha,\; uv^{-1}\beta,\; u^{-1}v\,\gamma,\; u^{-1}v^{-1}\delta\bigr).
$$

Specialising to $u = v = q^{-1}$ yields $(q^{-2}\alpha, \beta, \gamma, q^2\delta)$, which agrees with $\sigma$ on all four generators $(\alpha, \beta, \gamma, \delta)$. By universal uniqueness of $R$-algebra homomorphisms out of $\mathcal{O}_q(\mathrm{SU}(2))$, $\sigma = L_{\chi_{q^{-1}}} \circ R_{\chi_{q^{-1}}}$.
