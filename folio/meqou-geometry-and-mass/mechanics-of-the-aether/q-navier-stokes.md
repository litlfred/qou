The [quantum Euler equation](#rem:madelung-fluid) models inviscid flow in the :refterm[brane]{#meqou-annexes:brane} fluid. Dissipation degrades coherent vortex motion irreversibly into thermal fluctuations. To account for it, the **:defterm[$q$-deformed Navier--Stokes equation]{#q-navier-stokes}** is introduced.

**Categorical formulation.**
Let $(\mathbf{C}, A, \tau)$ be a [QOU](#meqou-foundations:def:quantum-observable-universe) with [aether deformation parameter](#meqou-foundations:def:aether-parameter) $q \in \mathrm{End}(\emptystrand)$, where $q > 1$. Let $\Omega^k(A)$ be the [differential forms](#meqou-foundations:def:higher-forms) on the Frobenius--Hopf object $A$, governed by the [q-exterior derivative](#meqou-foundations:def:categorical-q-ext-deriv) $d_q \colon \Omega^k(A) \to \Omega^{k+1}(A)$ and minus its adjoint, the divergence $\delta_q \colon \Omega^{k+1}(A) \to \Omega^k(A)$ under the [Frobenius pairing](#meqou-foundations:def:frobenius-pairing). The [$q$-Laplacian](#meqou-foundations:rem:q-laplacian-interpretation) operates as $\Delta_q = d_q\delta_q + \delta_q d_q$.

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
- $\nabla_q$ is the [q-connection](#meqou-foundations:def:categorical-q-connection),
- $\mu \colon A \otimes A \to A$ is the multiplication on $A$,
- $Q_q = -\tfrac{1}{2}(1-q^{-1})^2 \Delta_q(\rho^{1/2}) \cdot \rho^{-1/2} \in A$ is the [Madelung quantum potential](#rem:madelung-fluid) (not the thermodynamic :refterm[quantum pressure]{#quantum-pressure}),
- $\boldsymbol{\sigma}_q = (1-q^{-1})\rho \bigl(d_q v + (d_q v)^\dagger - \tfrac{2}{3}(\delta_q v)\mathrm{id}_A\bigr) \in \Omega^2(A)$ supplies the viscous stress,
- and the dagger $(-)^\dagger$ signals the [Frobenius pairing](#meqou-foundations:def:frobenius-pairing).

The kinematic viscosity $\nu_q = \frac{1}{2}(1 - q^{-1}) = \hbar_q/2$ is measured in units with $c_q = 1$. It is not an independent constant. ([Why $\nu_q = \hbar_q/2$](#rem:q-navier-stokes-viscosity).)

**Incompressibility.**
The constraint $\delta_q v = 0$ ($v \in \ker(\delta_q|_{\Omega^1})$) stands in for the classical $\nabla \cdot v = 0$. The [observability condition](#meqou-foundations:def:quantum-observable-universe) $\mathrm{Hom}_{\mathbf{C}}(\emptystrand, \mathrm{Ad}(A)) = 0$ prevents trivial gauge modes from fulfilling this constraint.

**Historical note.** The classical equation is named after Navier and Stokes. Saint-Venant gave the correct derivation in 1843 \cite{saint-venant1843}, two years before Stokes.
