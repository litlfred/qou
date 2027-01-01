**Problem.** Let $R$ be a commutative ring with a unit $q$, inverse $q^{-1}$, and $h = q - q^{-1}$. Take the three-site crystal of [the crystal photon invariant](#meqou-standard-model:prop:crystal-photon-collision-invariant): $H_3(R, q)$ acts on $R^3$ by $\sigma_i e_i = e_{i+1}$, $\sigma_i e_{i+1} = e_i + h\, e_{i+1}$ and $\sigma_i e_j = q\, e_j$ otherwise, with amplitude $v = (1, q, q^2)$. Compute the relational quantum pressure of the :refterm[electron]{#meqou-standard-model:electron-knot} $e^- = \sigma_0\sigma_1\sigma_0$ at each site and in total.

For an operator $M$ with $Mv = c\,v$, use the [relational quantum pressure](#prop:relational-quantum-pressure-gradient) $Q_X(a) = -\sum_{Y} \kappa_{XY}\,(a_Y a_X^{-1} - 1)$ with amplitude $a = v$ and conductances $\kappa_{XY} = M_{XY}$ for $X \neq Y$: the operator's own off-diagonal entries are the edge weights. This choice of $\kappa$ is the assumption of the problem.

**Solution.** *Step 1: the pressure of an eigen-amplitude is a row sum.* Since $Mv = c\,v$, the weighted Laplacian at $X$ is $\sum_Y M_{XY}(v_Y - v_X) = c\,v_X - v_X \sum_Y M_{XY}$; the diagonal term contributes $M_{XX}(v_X - v_X) = 0$, so summing over all $Y$ is the same as summing over $Y \neq X$. Dividing by the unit $v_X$,
$$
  Q_X(M) = \sum_Y M_{XY} - c, \qquad\text{that is}\qquad Q(M) = M\mathbf{1} - c\,\mathbf{1}.
$$
The pressure is how far each row sum of $M$ is from its eigenvalue on $v$.

*Step 2: the electron.* Multiplying the three generator matrices gives
$$
  e^- = \begin{pmatrix} 0 & 0 & q \\ 0 & q & q^2 - 1 \\ q & q^2 - 1 & q^3 - q \end{pmatrix},
$$
a symmetric matrix with $e^- v = q^3 v$, so $c(e^-) = q^3$. Its row sums are $q$, $q^2 + q - 1$ and $q^3 + q^2 - 1$. Subtracting $q^3$,
$$
  Q(e^-) = (q^2 - 1)\,\bigl(-q,\; 1 - q,\; 1\bigr), \qquad \sum_X Q_X(e^-) = -2\,(q - 1)^2 (q + 1).
$$

**Reading.** At $q = 1$ the electron is the permutation matrix of the transposition $(0\,2)$ and every row sums to $1 = c$, so the pressure vanishes. For $q \neq 1$ each site carries pressure of order $q - 1$, with the two end sites pushing in opposite directions, while the total is of order $(q - 1)^2$. This is the order of the bulk pressure $Q_{\mathrm{bulk}} = 2 - [2]_q = -q\,\hbar_q^2$ of [the relational pressure](#prop:relational-quantum-pressure-gradient); exactly, $\sum_X Q_X(e^-) = 2q(q + 1)\,Q_{\mathrm{bulk}}$. Because $e^-$ is symmetric, $v$ is also a left eigenvector, so conjugating a state by $e^-$ preserves $\operatorname{tr}(v v^{\mathsf T}\psi)$, exactly as a photon does in [the crystal invariant](#meqou-standard-model:prop:crystal-photon-collision-invariant).

For the thermodynamic [quantum pressure](#def:quantum-pressure) a single knot is an ideal gas, $P_q V_q = T_q$, whatever its word. A charge only changes the pressure through a pair energy, which needs at least two charged knots ([the interacting pressure](#prop:interacting-quantum-pressure)). The relational pressure above is the one that already sees a single electron.
