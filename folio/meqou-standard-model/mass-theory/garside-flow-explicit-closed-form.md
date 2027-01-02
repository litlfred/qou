The Garside trajectory $\sigma_1\sigma_2\sigma_1$ admits a closed-form solution by direct composition. The underlying flow is piecewise-linear in the angular coordinate.

Divide the latitude $\phi \in [0, \pi]$ into three equal sub-intervals $I_1, I_2, I_3$. The Garside word applies $\sigma_1$ on $I_1$, $\sigma_2$ on $I_2$, and $\sigma_1$ on $I_3$. The rate multiplier sequences are $(+1, -1, 0)$ for $\sigma_1$ and $(0, +1, -1)$ for $\sigma_2$. 

Applying the additive composition rule tracks the angular positions $\psi^{(s)}$ from their input values $\psi^{(s)}_0$. The red sector accumulates $q\phi$ during $I_1$ and $I_3$. The green sector decreases during $I_1$ and $I_3$, and increases during $I_2$. The blue sector remains stationary during $I_1$ and $I_3$, and decreases during $I_2$. 

Evaluating at the output boundary $\phi = \pi$ yields the net color-twist accumulated by each sector:
$\Delta\psi^{(r)} = +2q\pi/3$, $\Delta\psi^{(g)} = -q\pi/3$, and $\Delta\psi^{(b)} = -q\pi/3$. The green sector acts as the displacement carrier between the red and blue swap. The three-sector centre of mass $\Delta\psi^{(r)} + \Delta\psi^{(g)} + \Delta\psi^{(b)}$ sums to zero, confirming the transposition signature.

The flow equation $\dot\psi = k\,q$ represents a piecewise-affine ODE. The formal-algebraic solution demonstrates that the Garside trajectory crosses both Heegaard tori, although its closure is the Hopf link, whose complement is Seifert-fibered with volume zero.
