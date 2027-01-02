**Problem.** An aether holds only two :refterm[photons]{#meqou-standard-model:photon} $A$ and $B$ at one point, $\gamma_A = \gamma(\varphi_0^A, \varphi_1^A, \varphi_{01}^A)$ and $\gamma_B = \gamma(\varphi_0^B, \varphi_1^B, \varphi_{01}^B)$. Express their quantum pressure in the six colour weights $\varphi_*^A$, $\varphi_*^B$.

**Solution.** *Step 1: the thermodynamic pressure does not see the weights.* With two free knots in a region of $|U|$ sites, the [quantum pressure](#def:quantum-pressure) has $Z_q = \gamma_2(|U|\,z)$ with $z = \mathrm{tr}_M(b_A) + \mathrm{tr}_M(b_B)$. The colour weights enter only through $z$, and $\ln \gamma_2(|U| z) = 2\ln|U| + \ln\gamma_2(z)$, whose second term does not depend on the volume. So $P_q V_q = 2T_q$ whatever the six weights are. Photons carry no charge, so the pair energy of [the interacting pressure](#prop:interacting-quantum-pressure) is zero and does not change this.

*Step 2: one photon on the crystal.* On the three-site crystal of [the electron problem](#ex:electron-crystal-pressure), every photon has $\gamma v = c(\gamma)\,v$ with $c(\gamma) = 1 + q\varphi_0 + q\varphi_1 + \varphi_{01}$ ([the crystal invariant](#meqou-standard-model:prop:crystal-photon-collision-invariant)), so its relational pressure is $Q(\gamma) = \gamma\mathbf{1} - c(\gamma)\mathbf{1}$. Writing out the rows, with $\hbar_q = 1 - q^{-1}$,
$$
  Q(\gamma) = \hbar_q\,\Bigl(-\bigl(q\varphi_0 + (q + 1)\varphi_{01}\bigr),\; -\bigl(q\varphi_1 - \varphi_0 + (q^2 - 1 - q^{-1})\varphi_{01}\bigr),\; q\varphi_{01} + \varphi_1\Bigr),
$$
$$
  \sum_X Q_X(\gamma) = -\hbar_q^2\,\bigl(q\varphi_0 + q\varphi_1 + (q^2 + q + 1)\,\varphi_{01}\bigr).
$$
Each site carries pressure of order $\hbar_q$ and the total is of order $\hbar_q^2$, as for the electron. The bare photon $\gamma(0, 0, 0) = \mathbf{1}$ exerts none.

*Step 3: the pair.* The photon is linear, so the cocycle of [the electron–photon problem](#ex:electron-photon-crystal-pressure) applies with $A = \gamma_A$ and $B = \gamma_B$:
$$
  Q(\gamma_A\gamma_B) = \gamma_A\,Q(\gamma_B) + c(\gamma_B)\,Q(\gamma_A).
$$
With Step 2 this is an explicit polynomial in $q$, $q^{-1}$ and the six weights, bilinear in $(\varphi_*^A, \varphi_*^B)$ apart from the two one-photon terms.

**Reading.** The pressure of the pair is not the sum of the two pressures. Photon $B$'s pressure is carried through photon $A$, and photon $A$'s is scaled by the eigenvalue of $B$; the order matters because $\gamma_A$ and $\gamma_B$ need not commute. Whether the pair can produce charge is read off the product: if $\gamma_A\gamma_B$ is a number, [the pair is empty](#meqou-standard-model:prop:pair-inactive) and no charge appears, and otherwise the electron channel is [the trace that the electron word reads](#meqou-standard-model:def:breit-wheeler-pair-production), a function of all six weights. When a charged pair appears, the thermodynamic pressure starts to depend on the weights through the pair of [the next problem](#ex:electron-pair-pressure).
