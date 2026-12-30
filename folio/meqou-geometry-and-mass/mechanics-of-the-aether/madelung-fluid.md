**The Madelung split.**
Decomposing $\psi = \sqrt{\rho}\exp(JS/\hbar_q)$ following Erwin Madelung \cite{madelung1927} separates the [q-deformed Schrödinger equation](#meqou-foundations:rem:schrodinger-jet-coaction) into two real equations. Setting the velocity $v = \nabla_A S$ and fluid density $\rho = |\psi|^2$ yields:

- **Continuity:** $\partial_t \rho + \nabla_A\cdot(\rho v) = 0$.
- **Quantum Euler equation:**

$$
  \partial_t v + (v\cdot\nabla_A)v
  =  -\nabla_A\!\left(\frac{\delta\mathcal{H}}{\delta\rho}\right)
  -  \nabla_A Q_q,
  \qquad
  Q_q =  -\frac{\hbar_q^2}{2}\frac{\Delta_q\sqrt{\rho}}{\sqrt{\rho}},
$$

where $Q_q$ is the $q$-deformed Bohm quantum potential, called the quantum pressure term in Madelung hydrodynamics. It is a scalar potential in the Euler equation, not the thermodynamic :refterm[quantum pressure]{#quantum-pressure} $P_q = -\partial F_q/\partial V_q$ of [the first section](#sec:aether-quantum-pressure). Its discrete form is the discrete quantum pressure.

**Chart.** The [$q$-deformed Schrödinger equation](#meqou-foundations:rem:schrodinger-jet-coaction) is written in the Reeb phase $s$, with kinetic term $-\tfrac12\hbar_q\Delta_q$. In a fluid time $t = c\,s$ its Madelung split has quantum-potential prefactor $\hbar_q/(2c)$ and effective mass $m = \hbar_q c$. The prefactor $\hbar_q^2/2$ above, and a unit coefficient on the kinetic term $\tfrac12\lVert\nabla_A S\rVert^2$ of the phase equation, are this split in the chart $c = t_P = 1/\hbar_q$, that is, in units with $c_q = 1$, where $m = 1$. In Reeb time ($c = 1$) the same split has $m = \hbar_q$. The mass is fixed by the chart, not by a separate constant.

**The chart.**
These equations are written in the [$q$-connection](#meqou-foundations:ex:q-connection) chart in units with $c_q = 1$, in which one Reeb step and one edge both have length $\hbar_q$. In that chart the kinetic coefficient $\tfrac{1}{2}\hbar_q$ of the [$q$-deformed Schrödinger equation](#meqou-foundations:rem:schrodinger-jet-coaction) becomes $\hbar_q^2/2$. The mass parameter of the split is therefore $m = 1$, which is the rest energy $m c_q^2 = 1$ of the chart and not an inertial mass. This is why the velocity is $v = \nabla_A S$ with no mass factor and the prefactor of $Q_q$ is $\hbar_q^2/(2m) = \hbar_q^2/2$. Nelson's diffusion constant of the split is $D = \hbar_q/(2m) = \hbar_q/2$.

**$|\psi|^2$ as fluid density; $q$ as :refterm[brane]{#meqou-annexes:brane} thickness.**
The [aether deformation parameter](#meqou-foundations:def:aether-parameter) $q$ modulates the effective thickness of the quantum fluid. The prefactor of $Q_q$ is $\hbar_q^2/2$ with $\hbar_q = 1 - q^{-1}$. As $q \to 1$ it tends to $0$ and the Euler equation loses the $Q_q$ term; as $q \to \infty$ it increases to $1/2$. No relation between $Q_q$ and inertial mass is derived.

**The state $\psi = 0$.**
At $\psi = 0$ the density is $\rho = 0$, the phase $S$ is undefined, and $Q_q$ is undefined because it divides by $\sqrt{\rho}$. The Madelung variables $(\rho, v)$ therefore do not cover $\psi = 0$, and the quantum potential assigns it no value. The discrete form requires the same: the discrete quantum pressure is defined only where the amplitude is nonzero.

**Geodesics as stable vortex filaments.**
Bosonic modes follow straight null geodesics of the acoustic metric $g_{\mathrm{ac}}$. Fermionic modes spiral around the zeros of $\psi$, forming stable vortex filaments $\varrho$ whose mass follows

$$
  m  \propto  \oint_\varrho \|\nabla_A q\|\cdot\|L \wedge F^+\|,
$$

reproducing the [mass identity](#def:mass-identity) as a line integral of the :refterm[aether]{#meqou-annexes:aether} curvature around the vortex core. Because $\psi$ is a single complex amplitude rather than a two-component Pauli spinor, circulation is concentrated on nodal filaments $\psi = 0$ where $v = \nabla_A S$ is irrotational outside the core; this differs from the spinor hydrodynamics of Takehiko Takabayasi \cite{takabayasi1952,takabayasi1983}, in which local spin-triad gradients generate distributed bulk vorticity away from nodal lines.
