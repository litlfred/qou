The eigenvalue part is exact and comes from one computation with the symmetric $q$-derivative. The frequency and the decay rate are hypotheses of the model, so for them there is only the equality of the two forms of $\gamma_k^{(q)}$ to check, and then the estimate for large $k$.

*Eigenvalues.* On the circle, write $L$-periodic functions in the variable $z = e^{2\pi i s/L}$, so that the Fourier modes are the monomials $z^k$. The symmetric $q$-derivative $D_q f(z) = \bigl(f(qz) - f(q^{-1}z)\bigr)/\bigl((q - q^{-1})z\bigr)$ acts on a monomial by
$$
  z D_q\, z^k = \frac{q^k - q^{-k}}{q - q^{-1}}\, z^k = [k]_q\, z^k ,
$$
so each $z^k$ is an eigenvector of $zD_q$ with eigenvalue $[k]_q$, and of the $q$-Laplacian, the square of $zD_q$ up to sign, with eigenvalue $[k]_q^2$ in magnitude. The modes $z^k$ span the trigonometric polynomials, so on these there are no other eigenvalues. In division-free form, $(qz)^k - (q^{-1}z)^k = (q - q^{-1})\,[k]_q\,z^k$ with $[k]_q = \sum_{j<k} q^{j} q^{-(k-1-j)}$, and applying the operator twice with the sign convention $\Delta_q = -(zD_q)^2$ gives $-[k]_q^2$, so the nonnegative operator has eigenvalue $[k]_q^2$. Restoring units multiplies by $\hbar_q/L_q^2$, which gives $\lambda_k^{(q)}$.

*Decay rate.* The viscous term of the [q-Navier–Stokes equation](#def:q-navier-stokes) is $\nu_q\Delta_q v$ with $\nu_q = \tfrac12(1 - q^{-1})$. On the mode $k$ it is proportional to $\nu_q[k]_q^2/L_q^2$, which is the reason for the form of the hypothesis on $\gamma_k^{(q)}$; its prefactor $\tfrac12$ is the one of [the assumed damped wave equation](#rem:kelvin-dispersion-derivation-steps), where the rate is half the coefficient of $\partial_t\eta$. Since $\hbar_q = (q - 1)/q = 1 - q^{-1} = 2\nu_q$, this equals $\tfrac{\hbar_q}{4}[k]_q^2/L_q^2$.

*Dispersion.* The hypothesis on $\omega_k^{(q)}$ is the undamped frequency of the same wave equation. Nothing further is claimed about it.

*Large $k$.* For $q > 1$ and $k \geq 1$ every term of $[k]_q = \sum_{j<k} q^{2j-k+1}$ is positive and the last is $q^{k-1}$, so $[k]_q \geq q^{k-1}$, so $\tau_k = 4L_q^2/(\hbar_q[k]_q^2)$ falls at least like $q^{-2k}$, and the factor $e^{-t/\tau_k}$ at a fixed time $t > 0$ is doubly exponentially small in $k$. $\square$
