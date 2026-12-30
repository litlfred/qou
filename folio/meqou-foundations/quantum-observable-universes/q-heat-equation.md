Let $\mathbf{C}$ be the category of a :refterm[quantum observable universe]{#quantum-observable-universe} with [state bundle](#ex:c-quantum-universe) $\mathcal{S}$ and $q$-Laplacian $\Delta_q$. The **:defterm[$q$-heat equation]{#q-heat-equation}** is the evolution equation

$$
  \partial_t u \;=\; -\Delta_q u
$$

for a time-dependent section $u \colon \mathbb{R}_{\ge 0} \times \mathcal{S} \to \emptystrand_{\mathbf{C}}$, where $t$ is the Reeb-flow parameter evaluated in units of the Planck step $t_P(q) = q/(q - 1)$. One Reeb step advances the Reeb phase $s$ by $\hbar_q$, so $t = t_P\,s$ counts steps. In this time the equation is the normalised heat flow $u(t) = e^{-t\Delta_q}u(0)$, with coefficient $1$. It is not Nelson's diffusion of the density, whose coefficient in the same time is $\hbar_q/2$.
