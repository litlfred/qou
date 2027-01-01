*For real $x, y > 0$ with $x \neq y$, put $L(x, y) = (y - x)/(\log y - \log x)$. Then*

$$
  L(x, y)\,\bigl(\log y - \log x\bigr) = y - x .
$$

*So on an edge $e = (x \to y)$ of a mesh, with $\bar\rho_e = L(\rho(x), \rho(y))$, the discrete osmotic flux $\bar\rho_e\,(d_0 \log\rho)(e)$ equals $(d_0\rho)(e)$ exactly.*

**Proof.** Because the real logarithm is strictly increasing and hence injective on $(0, \infty)$, the hypothesis $x \neq y$ gives $\log y - \log x \neq 0$, and multiplying $L(x, y) = (y - x)/(\log y - \log x)$ by $\log y - \log x$ yields $y - x$. On an oriented mesh edge $e = (x \to y)$ with $\rho(x) \neq \rho(y)$, substituting $\rho(x)$ and $\rho(y)$ gives $\bar\rho_e\,(d_0 \log\rho)(e) = (d_0\rho)(e)$. $\square$
