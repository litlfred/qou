**The finiteness inequality**

*The Skein polynomial of a nuclear configuration $\mathcal{N}(p, n)$ is positive,*

$$
  P_{\mathcal{N}(p,n)}(q)  >  0,
$$

*when, for each generator $i = 0, \ldots, A-2$, the traced volume is positive,*

$$
  \hat{V}_i(q)  >  0
  \qquad (i = 0, \ldots, A-2),
$$

*where $\hat{V}_i = z \cdot M_{21}^{(i)} + M_{22}^{(i)}$ is the traced volume of generator $\sigma_i$ ([transfer matrix](#prop:skein-polynomial-transfer-matrix)), $P = \prod_i \hat{V}_i$, and $k_i = A-1-i$. For a chain of one crossing type, $M^{(i)} = T^{k_i}$ is a power of a single crossing matrix $T$, whose eigenvalues $\lambda_\pm$ are real and opposite in sign ($\det T < 0$), and the traced volume is a sum of two eigenvalue powers,*

$$
  \hat{V}_i(q) = 
  c_+^{(i)}\lambda_+^{k_i}
  + 
  c_-^{(i)}\lambda_-^{k_i}.
$$

Positivity of every $\hat{V}_i$ is sufficient for $P > 0$ but not necessary, and it is not automatic: for a chain of one crossing type it is a condition on the coefficients $c_\pm^{(i)}$. Separately from $P$, the trace of the full nuclear normal form, a sum over reduced words, can change sign through Yang--Baxter cross-terms. That sign flip is compared, heuristically, with the $q$-deformed finiteness inequality

$$
  \boxed{[A-1]_q!  >  [2]_q^{A-1}},
  \qquad
  [n]_q! = \prod_{k=1}^{n} [k]_q,
  \quad
  [k]_q = \frac{q^k - q^{-k}}{q - q^{-1}},
$$

the $q$-analogue of the classical comparison $(A-1)! > 2^{A-1}$; it is not derived from the Markov trace, whose own estimate at $z = q^3/(q^2+1)$ reads $(A-1)! > ([2]_q\,q^{-2})^{A-1}$. The boxed inequality holds exactly when $A \geq 5$, for every $q > 1$. In the sequential build of [shell closure](#prop:shell-closure-normal-form), the trace of the full normal form changes sign at $A = 6$, one step later, and shell closures re-stabilise it; these are observations of the build, not consequences of the inequality.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real- or complex-analytic constructs, real-valued physical observables, real-analytic bounds, transcendental constants, or numerical evaluation at the aether deformation parameter $q_0$. Any generic categorical or $q$-deformation identities it draws on remain valid over an abstract coefficient ring. Only their archimedean realisation is specialised here.
