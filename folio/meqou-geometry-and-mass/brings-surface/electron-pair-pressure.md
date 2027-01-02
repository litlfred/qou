**Problem.** Take the smallest network on which a charge can change the [quantum pressure](#def:quantum-pressure): a region of one site $x$, and one added site $v$, with symmetric kernel $G(x,x) = a$, $G(v,v) = d$, $G(x,v) = G(v,x) = c$. The knot states are the :refterm[electron]{#meqou-standard-model:electron-knot} $e^-$ (charge $-1$, traced weight $w_-$) and the positron $e^+$ (charge $+1$, weight $w_+$). Compute the two-knot partition functions of [the interacting pressure](#prop:interacting-quantum-pressure) on $\{x\}$ and on $\{x, v\}$, and the defect of the volume step between them.

**Solution.** *Step 1: pair energies.* A source $J = (J_x, J_v)$ has pair energy $J^{\mathsf T} G J = J_x^2 a + 2J_xJ_v c + J_v^2 d$. Two like charges on one site have $J = (\pm 2, 0)$ or $(0, \pm 2)$ and energy $4a$ or $4d$; a neutral pair on one site has $J = 0$ and energy $0$; like charges split over the two sites have energy $a + d + 2c$; opposite charges split have $a + d - 2c$.

*Step 2: the partition functions.* A configuration is a multiset of two labels in $\mathrm{sites} \times \{e^-, e^+\}$, weighted by $\prod \gamma_{k(x,s)}(w_s)$ and by the Boltzmann series $\mathcal{B}$ of its pair energy, with $\mathcal{B}(0) = 1$. Write $\Gamma = \gamma_2(w_-) + \gamma_2(w_+)$. On $\{x\}$ there are three configurations:
$$
  Z_2(\{x\}) = \Gamma\,\mathcal{B}(4a) + w_-w_+ .
$$
On $\{x, v\}$ there are ten. Using $w_\pm^2 = 2\gamma_2(w_\pm)$ for the split like pairs,
$$
  Z_2(\{x, v\}) = \Gamma\bigl(\mathcal{B}(4a) + \mathcal{B}(4d) + 2\mathcal{B}(a + d + 2c)\bigr) + 2w_-w_+\bigl(1 + \mathcal{B}(a + d - 2c)\bigr).
$$

*Step 3: the volume defect.* For free knots the volume step is $|U|^N Z(U') = |U'|^N Z(U)$; here $N = 2$, $|U| = 1$, $|U'| = 2$, so it reads $Z_2(\{x,v\}) = 4Z_2(\{x\})$. Subtracting,
$$
  Z_2(\{x, v\}) - 4Z_2(\{x\}) = \Gamma\bigl(\mathcal{B}(4d) - 3\mathcal{B}(4a) + 2\mathcal{B}(a + d + 2c)\bigr) + 2w_-w_+\bigl(\mathcal{B}(a + d - 2c) - 1\bigr).
$$
With no interaction, $\mathcal{B} \equiv 1$, the defect is $0$: the ideal-gas law $P_qV_q = 2T_q$. On a homogeneous network ($d = a$) it is $2\Gamma\bigl(\mathcal{B}(2a + 2c) - \mathcal{B}(4a)\bigr) + 2w_-w_+\bigl(\mathcal{B}(2a - 2c) - 1\bigr)$.

**Reading.** The defect has two parts. Like charges gain from spreading out: two electrons on one site cost $4a$, split they cost $2a + 2c$. Opposite charges lose from spreading out: a neutral pair on one site costs nothing, split it costs $2a - 2c$. The interacting pressure of the pair is the balance of the two, and no factorial is inverted. In the two-photon aether of [the previous problem](#ex:two-photon-crystal-pressure), this pair can appear only when the product $\gamma_A\gamma_B$ is [not a number](#meqou-standard-model:prop:pair-inactive). Its electron channel is [the trace that the electron word reads](#meqou-standard-model:def:breit-wheeler-pair-production). That is the route by which the six colour weights reach the thermodynamic pressure.
