On a circle of length $L$, write $L$-periodic functions in the variable $z = e^{2\pi i s/L}$, and let $\Delta_q = -(zD_q)^2$ be the $q$-Laplacian. Each Fourier mode $z^k$ is an eigenvector,

$$
  \Delta_q\, z^k = -[k]_q^2\, z^k,
  \qquad
  [k]_q = \frac{q^k - q^{-k}}{q - q^{-1}}.
$$

With units restored by the factor $\hbar_q/L_q^2$, the eigenvalues of $-\Delta_q$ are

$$
  \lambda_k^{(q)} = [k]_q^2 \cdot \frac{\hbar_q}{L_q^2},
$$

as for [the $q$-Laplacian on a vortex filament](#prop:vortex-filament-q-laplacian) of length $L$.

Let $q > 1$ and $k \geq 1$. The $q$-deformed Kelvin-wave model adds two hypotheses about mode $k$. They are the undamped frequency and the decay rate of an oscillating mode in [an assumed damped wave equation](#rem:kelvin-dispersion-derivation-steps), and they are not derived from the [q-Navier--Stokes equation](#def:q-navier-stokes). The frequency and the viscous decay rate are supposed to be

$$
  \omega_k^{(q)}
  = 
  \frac{\Gamma_q^{1/2}}{2\sqrt{\pi}a_q}
  \frac{[k]_q}{L_q},
  \qquad
  \gamma_k^{(q)}
  = 
  \frac{\nu_q}{2}\frac{[k]_q^2}{L_q^2}
  = 
  \frac{\hbar_q}{4}\frac{[k]_q^2}{L_q^2},
$$

where $\Gamma_q = [j]_q[j+1]_q$ is the quantised circulation at intensity level $j$, $a_q$ the $q$-deformed core radius and $\nu_q = \hbar_q/2$ the viscosity, read as one through the identification [N75](#meqou-foundations:named-choice-n75).

Under these hypotheses mode $k$ decays on the timescale $\tau_k = 1/\gamma_k^{(q)} = 4L_q^2 / (\hbar_q[k]_q^2)$. Since $[k]_q \geq q^{k-1}$, this timescale falls at least like $q^{-2k}$, and the factor $e^{-t/\tau_k}$ at a fixed time $t > 0$ is **doubly exponentially** small in $k$.
