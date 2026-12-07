**Proof sketch.** What is missing, mathematically, is the identification of the transient trace $\mathrm{tr}_{\mathrm{trans}}(\varrho, p_i)$ with the integral $\int_0^{z_i} \ln_q(1+t)\,dt/t$; the argument below asserts it and then evaluates the integral termwise.

The transient trace at the $i$-th :refterm[exceptional divisor]{#exceptional-divisor}
$E_i \cong \mathbb{P}^1(\mathbb{C})$ is the geometric integration
of the $q$-deformed expansion flow over the resolved defect.
Integrating the spectral uncertainty flow $\ln_q$ along the radial
coordinate of the :refterm[Briggs--Klein affine chart]{#briggs-klein-chart} yields:

```tex
\begin{equation}
\Phi_q(z_i) = \int_0^{z_i} \frac{\ln_q(1+t)}{t} dt = \sum_{n=1}^\infty (-1)^{n+1} \frac{z_i^n}{n [n]_q}
\end{equation}
```

where $\ln_q(1+t) = \sum_{n=1}^\infty (-1)^{n+1} \frac{t^n}{[n]_q}$ governs the continuous Reeb flow. Termwise integration of $t^{n-1}$ from $0$ to $z_i$ gives the factor $1/n$.
