*Part 1* (`cubeRootPhase_sq_add_add_one`, `cubeRootPhase_cube`). $\Omega$ is the value at $J$ of the polynomial $h(sX - 1)$ (`cubeRootPhase_eq_aeval`). With $s^2 = 3$ and $2h = 1$, the polynomial identity $\bigl(h(sX-1)\bigr)^2 + h(sX - 1) + 1 = 3h^2(X^2 + 1)$ holds (`poly_identity`), and $J^2 + 1 = 0$. Then $\Omega^3 - 1 = (\Omega - 1)(\Omega^2 + \Omega + 1) = 0$.

*Part 2* (`cubeRootPhase_commute`). $\Omega$ is a polynomial in $J$.

*Part 3* (`no_rational_cubeRoot_phase`). Using $J^2 = -1$, $(a + bJ)^2 + (a + bJ) + 1 = (a^2 - b^2 + a + 1) + (2ab + b)J$. Independence of $1, J$ forces $b(2a + 1) = 0$ and $a^2 - b^2 + a + 1 = 0$. If $b = 0$ then $a^2 + a + 1 = 0$, which has no rational root. If $a = -\tfrac12$ then $b^2 = \tfrac34$, which has no rational root. The octonionic case applies this to $J_6$ (`colourTriple_no_rational_cubeRoot_phase`). $\square$
