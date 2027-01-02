**$\mathfrak{Q}_\beta$ cos-resummation (the trace identity holds for any operator with the eigenphases $\pm\alpha$ on $V_{(2,1)}$; whether the $\beta$-decay :refterm[transfer matrix]{#meqou-standard-model:transfer-matrix-operator} is one is open).**
*Let $z = q^3/(q^2+1)$ be the Markov parameter and $h = q - q^{-1}$. The cos-resummation dresses a $\mathfrak{Q}_\beta$ base by the classical cosine of the half eigenphase:*
$$
  \mathfrak{Q}_\beta^{\mathrm{cos}}
  \;:=\;
  \mathfrak{Q}_\beta^{\mathrm{base}} \cdot \cos\alpha,
  \qquad
  \alpha = \tfrac{(z-1)\,h}{2},
  \quad
  z = \tfrac{q^3}{q^2+1},
  \quad
  h = q - q^{-1}.
$$
*Since $|\cos\alpha| \le 1$, the factor is a contraction: it can only lower $|\mathfrak{Q}_\beta^{\mathrm{base}}|$.*

If an operator $M$ has eigenvalues $e^{+i\alpha}$ and $e^{-i\alpha}$ on the $2$-dimensional irreducible representation $V_{(2,1)}$ of $H_3(q)$, the Markov trace symmetrizes the two eigenphases:
$$
  \tfrac12\,\mathrm{tr}\bigl(M|_{V_{(2,1)}}\bigr)
  \;=\;
  \cos\alpha
  \;=\;
  \cos\!\bigl(\tfrac{(z-1)\,h}{2}\bigr).
$$
That the $\beta$-decay transfer operator is such an $M$ is [a conjecture](#conj:q-beta-transfer-eigenphase), and [no element of $H_3(q)$ with coefficients rational in $q$](#prop:q-beta-eigenphase-hecke-obstruction) can be.

**Non-invariance under the :refterm[bar involution]{#meqou-foundations:bar-involution}.** Deriving an even resummation factor from $q \mapsto q^{-1}$ would require $z(q^{-1}) = z(q)$ so that $\alpha \mapsto -\alpha$. For $z(q) = q^3/(q^2+1)$, however, $z(q^{-1}) = 1/(q^3+q) \neq z(q)$ for every $q > 0$ with $q \neq 1$ (equality holds exactly when $q^4 = 1$) (unlike bar-symmetric expressions such as $1/(q+q^{-1})$). Consequently, the bar involution does not negate $\alpha$ at $z = q^3/(q^2+1)$, and the cosine factor is stated as a tested definition rather than a consequence of bar symmetry.
