*Let $\hbar$, $c$, $m_e$ ($\mathrm{Cal}_e$) and $m_\pi$ ($\mathrm{Cal}_\pi$) carry their dimensions, and let $q > 1$ be the aether deformation parameter fixed by $\mathrm{Cal}_q$, with $h = q - q^{-1}$ and the two-row Markov parameter $z_0 = q^3/(q^2+1)$. Write $\lambda_C = \hbar/(m_e c)$ and $\bar\lambda_\pi = \hbar/(m_\pi c)$, and define the **:defterm[width length]{#width-length}**
$$
  L_\beta \;=\; \frac{\hbar c}{Q_\beta}, \qquad Q_\beta = \bigl|\mathrm{tr}_M^{z_0}(\Delta)\bigr|\,E_0, \qquad E_0 = \frac{m_e c^2}{q(q-1)},
$$
where $\Delta$ is the neutron–proton difference of the full-twist nucleon words of [the counit closed form](#prop:qbeta-counit-closed-form) and $\mathrm{tr}_M^{z}(\Delta)$ is its [Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace). Then:*

1. *A monomial $\hbar^a c^b m_e^d m_\pi^e$ is a length exactly when $a = 1$, $b = -1$ and $d + e = -1$; the lengths are $\lambda_C\,(m_\pi/m_e)^e$. The calibration masses give two length units and no third.*
2. *$4q^5(q^2+1)^2\,\mathrm{tr}_M^{z_0}(\Delta) = -(q^2-1)\,S_{16}(q)$ with $S_{16}(q) = q^{16} + 2q^{14} + 6q^{10} - 3q^8 + 6q^6 - 4q^4 + 4q^2 - 2$, and the $\mathrm{Cal}_q$ length is $\lambda_C$ times a rational function of $q$:*
$$
  \frac{L_\beta}{\lambda_C} \;=\; f_\beta(q) \;=\; \frac{4q^6(q^2+1)^2}{(q+1)\,S_{16}(q)}, \qquad f_\beta(q)\,\bigl|\mathrm{tr}_M^{z_0}(\Delta)\bigr| = q(q-1).
$$
*So $L_\beta$ is the length $\hbar c/E_0$ divided by one Markov trace.*

3. *(Classical point.) $5f_\beta(q) - 4 = (q-1)\,C(q)/\bigl((q+1)S_{16}(q)\bigr)$ for a polynomial $C$ with $C(1) = -264$, so $f_\beta(1) = 4/5$: at $q = 1$ the $\mathrm{Cal}_q$ length is $\tfrac45\lambda_C$. With $t = q - 1$ the first-order expansion has an exact remainder,*
$$
  f_\beta(q) \;=\; \frac45 - \frac{66}{25}\,t + \frac{2\,t^2\,N(t)}{25\,(q+1)\,S_{16}(q)},
$$
*where $N(t)$ is the degree-$16$ polynomial with positive integer coefficients*
$$
  \begin{aligned} N(t) ={}& 33t^{16} + 584t^{15} + 4902t^{14} + 25916t^{13} + 96554t^{12} + 268520t^{11} \\ &+ 575864t^{10} + 970608t^9 + 1299673t^8 + 1389428t^7 + 1184958t^6 \\ &+ 799592t^5 + 419156t^4 + 165260t^3 + 46368t^2 + 8532t + 1018. \end{aligned}
$$
*So $f_\beta(q) > \tfrac45 - \tfrac{66}{25}(q-1)$ for every $q > 1$. The first-order coefficient is the same in the deformation variable $\hbar_q = 1 - q^{-1}$ of $\widehat{\mathbb G}_m$.*
