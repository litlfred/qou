**Proof.** Everything reduces to one family of integrals, $\int_0^\infty r^k e^{-ar}\,dr = k!/a^{k+1}$, and to the hydrogen balance, which is already proved.

*The pairing.* The spherical average of the Green function $1/|r_1 - r_2|$ over the directions of the two electrons is $1/\max(r_1, r_2)$: a spherical shell acts outside like its total charge at the centre and is constant inside (Newton's shell theorem). So the pairing splits by which electron is farther out, and by symmetry
$$
  J = 2\int_0^\infty \frac{\rho(R)}{R}\,Q(R)\,dR, \qquad Q(R) = \int_0^R \rho = 1 - e^{-2R}(1 + 2R + 2R^2).
$$
The term $1$ in $Q$ gives $2\cdot 4\int R e^{-2R}dR = 2$. The remaining term carries $e^{-4R}$ and gives $2\cdot 4\,(1/16 + 2\cdot 2/64 + 2\cdot 6/256) = 11/8$. Hence $J = 2 - 11/8 = 5/8$. In the Lean each moment $M$ is given by its defining identity $a^{k+1}M = k!$, so no fraction is introduced and $8J = 5$ is checked by clearing the denominator $16$.

*The balance.* At scale $s$ the density of each electron is $\rho$ dilated by $s$. Pressure has degree $-2$ in $s$ and each Green-function term degree $-1$, so the kinetic term is $2\tau/s^2$ (one $\tau/s^2$ per electron, as in hydrogen), the two attractions give $-2Z\kappa/s$ (each $\langle 1/r\rangle = 4\int r e^{-2r}dr = 1$ at unit scale), and the repulsion gives $+J\kappa/s$. This is item 2.

*The minimum.* Item 2 is the hydrogen balance with $K = 2\tau$ and coupling $(2Z - J)\kappa$, whose minimum is $-(\text{coupling})^2/(4K) = -(2Z - J)^2\kappa^2/(8\tau)$. With $E_h = \kappa^2/(2\tau)$ this is $-\tfrac14(2Z - J)^2 E_h = -(Z - J/2)^2 E_h$, and $J = 5/8$ gives $-(Z - 5/16)^2 E_h$. The Lean states it cleared, $256\,E_{\min} = -(16Z - 5)^2 E_h$. $\square$
