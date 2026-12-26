The [quantum Euler equation](#rem:madelung-fluid) models inviscid flow in the :refterm[brane]{#brane} fluid. To account for dissipation — the irreversible degradation of coherent vortex motion into thermal fluctuations — the **:defterm[$q$-deformed Navier--Stokes equation]{#q-navier-stokes}** is introduced.

**Categorical formulation.**
Let $(\mathbf{C}, A, \tau)$ be a [QOU](#def:quantum-observable-universe) with [aether deformation parameter](#def:aether-parameter) $q \in \mathrm{End}(\mathbf{1})$, where $q > 1$. Let $\Omega^k(A)$ be the [differential forms](#def:higher-forms) on the Frobenius--Hopf object $A$, governed by the [q-exterior derivative](#def:categorical-q-ext-deriv) $d_q \colon \Omega^k(A) \to \Omega^{k+1}(A)$ and minus its adjoint, the divergence $\delta_q \colon \Omega^{k+1}(A) \to \Omega^k(A)$ under the [Frobenius pairing](#def:frobenius-pairing). The [$q$-Laplacian](#rem:q-laplacian-interpretation) operates as $\Delta_q = d_q\delta_q + \delta_q d_q$.

The **$q$-Navier--Stokes system** is the pair of morphisms in $\mathbf{C}$:

$$
  \partial_t v
  + \mu \circ (v \otimes \nabla_q v)
  = 
  -\rho^{-1}d_qp
  -  d_qQ_q
  +  \tfrac{1}{2}(1 - q^{-1})\Delta_qv
  +  \rho^{-1}\delta_q\boldsymbol{\sigma}_q,
$$

$$
  \partial_t\rho + \delta_q(\rho \cdot v) = 0,
$$

where:

- $v \in \Omega^1(A)$ is the velocity 1-form,
- $\rho \in A$ is the density (0-form),
- $p \in A$ is the pressure,
- $\nabla_q$ is the [q-connection](#def:categorical-q-connection),
- $\mu \colon A \otimes A \to A$ is the multiplication on $A$,
- $Q_q = -\tfrac{1}{2}(1-q^{-1})^2 \Delta_q(\rho^{1/2}) \cdot \rho^{-1/2} \in A$ is the [Madelung quantum potential](#rem:madelung-fluid) (not the thermodynamic :refterm[quantum pressure]{#quantum-pressure}),
- $\boldsymbol{\sigma}_q = (1-q^{-1})\rho \bigl(d_q v + (d_q v)^\dagger - \tfrac{2}{3}(\delta_q v)\mathrm{id}_A\bigr) \in \Omega^2(A)$ supplies the viscous stress,
- and the dagger $(-)^\dagger$ signals the [Frobenius pairing](#def:frobenius-pairing).

The kinematic viscosity $\nu_q = \frac{1}{2}(1 - q^{-1}) = \hbar_q/2$ is measured in units with $c_q = 1$. It is not an independent constant. Take the viscosity to be Nelson's diffusion constant $D = \hbar/(2m)$, and read the [$q$-Schrödinger equation](#rem:schrodinger-jet-coaction) in the chart of the [$q$-connection](#ex:q-connection). There one step advances the Reeb phase by $\hbar_q$ and reaches the adjacent fibre with weight $q^{-1}$, so light crosses one edge per step, at $c_q = 1/(q-1)$ edges per unit of Reeb phase. In that chart $\nu = \hbar_q c_q^2/2$, which is $\hbar_q/2$ in units with $c_q = 1$. The factor $\tfrac12$ is Nelson's $D\,m/\hbar = \tfrac12$, which holds in every normalisation; the factor $\hbar_q$ is fixed by the chart.

**Incompressibility.**
The constraint $\delta_q v = 0$ ($v \in \ker(\delta_q|_{\Omega^1})$) stands in for the classical $\nabla \cdot v = 0$. The [observability condition](#def:quantum-observable-universe) $\mathrm{Hom}_{\mathbf{C}}(\mathbf{1}, \mathrm{Ad}(A)) = 0$ prevents trivial gauge modes from fulfilling this constraint.
