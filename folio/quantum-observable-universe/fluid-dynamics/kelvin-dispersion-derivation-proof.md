The eigenvalue part is exact and comes from one computation with the symmetric $q$-derivative; the dispersion relation and decay rate are then read off the linearised equation once that eigenvalue is put where the classical $k^2$ stands.

*Eigenvalues.* On the circle, write $L$-periodic functions in the variable $z = e^{2\pi i s/L}$, so that the Fourier modes are the monomials $z^k$. The symmetric $q$-derivative $D_q f(z) = \bigl(f(qz) - f(q^{-1}z)\bigr)/\bigl((q - q^{-1})z\bigr)$ acts on a monomial by
$$
  z D_q\, z^k = \frac{q^k - q^{-k}}{q - q^{-1}}\, z^k = [k]_q\, z^k ,
$$
so each $z^k$ is an eigenvector of $zD_q$ with eigenvalue $[k]_q$, and of the $q$-Laplacian, the square of $zD_q$ up to sign, with eigenvalue $[k]_q^2$ in magnitude. The modes $z^k$ span the $L$-periodic functions, so these are all the eigenvalues. In Lean, `zDq_monomial` proves the monomial computation in division-free form, $(qz)^k - (q^{-1}z)^k = (q - q^{-1})\,[k]_q\,z^k$ with $[k]_q = \sum_{j<k} q^{j} q^{-(k-1-j)}$, and `zDq_monomial_twice` applies it twice; `kelvin_dispersion_derivation` records the Laplacian step with the sign convention $\Delta_q = -(zD_q)^2$, giving $-[k]_q^2$; the statement uses the nonnegative operator, with eigenvalue $[k]_q^2$. Restoring units multiplies by $\hbar_q/L_q^2$, which gives $\lambda_k^{(q)}$.

*Decay rate.* The viscous term of the [q-Navier–Stokes equation](#def:q-navier-stokes) is $\nu_q\Delta_q v$ with $\nu_q = \tfrac12(1 - q^{-1})$. On the mode $k$ it is proportional to $\nu_q[k]_q^2/L_q^2$, so the decay rate scales as the eigenvalue. The prefactor $\tfrac12$ in $\gamma_k^{(q)} = \tfrac{\nu_q}{2}[k]_q^2/L_q^2$ is that of the classical Kelvin-wave model and is taken from it, not derived here. Since $\hbar_q = (q - 1)/q = 1 - q^{-1} = 2\nu_q$, this equals $\tfrac{\hbar_q}{4}[k]_q^2/L_q^2$.

*Dispersion.* The frequency $\omega_k^{(q)}$ is the classical thin-core Kelvin frequency with $k$ replaced by $[k]_q$, the circulation by $\Gamma_q$ and the core radius by $a_q$. In Lean the dispersion and decay relations are fields of `KelvinDispersionContext`, so this part is assumed there and not derived from the linearised equation.

*Ultraviolet behaviour.* For $q > 1$, $[k]_q \geq q^{k-1}$, so $\tau_k = 4L_q^2/(\hbar_q[k]_q^2)$ falls at least like $q^{-2k}$, and the factor $e^{-t/\tau_k}$ at a fixed time $t > 0$ is doubly exponentially small in $k$. $\square$
