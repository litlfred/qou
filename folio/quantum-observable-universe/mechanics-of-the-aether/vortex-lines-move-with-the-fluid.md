A vortex line is a curve that is tangent to the vorticity at each of its points. Helmholtz's theorem says that in an ideal fluid the particles that form a vortex line at one time form a vortex line at every time \cite{helmholtz1858}. We state it with all its assumptions, and derive it from the equations of motion.

**Setting.** Let $I$ be an open interval of times with $0 \in I$. On $I \times \mathbb{R}^3$ let $v$ be a velocity field and $h$ a function, both twice continuously differentiable, and let $\rho$ be a differentiable function without zeros. They satisfy the Euler equation of a barotropic fluid and the conservation of mass:
$$
  \partial_t v + (v \cdot \nabla) v = -\nabla h, \qquad
  \partial_t \rho + v \cdot \nabla \rho + \rho \operatorname{div} v = 0 .
$$
For a pressure $p$ that depends on the density alone, $\nabla h = \rho^{-1} \nabla p$. For a fluid of constant density take $\rho = 1$; the second equation is then $\operatorname{div} v = 0$. Let $\varphi_t(x)$ be the position at time $t$ of the particle that starts at $x$. So $\varphi_0(x) = x$ and $\partial_t \varphi_t(x) = v(t, \varphi_t(x))$. We assume that $\varphi_t(x)$ exists for all $t \in I$ and all $x$, and that $\varphi$ is twice continuously differentiable. Write $\omega_t = \operatorname{curl} v(t, \cdot)$ and $\rho_t = \rho(t, \cdot)$.

1. *The vector field $\omega/\rho$ is carried by the fluid: for all $t \in I$ and $x \in \mathbb{R}^3$,*
$$
  \frac{\omega_t(\varphi_t(x))}{\rho_t(\varphi_t(x))} = D\varphi_t(x)\, \frac{\omega_0(x)}{\rho_0(x)} .
$$
2. *Vortex lines go to vortex lines. If a curve $\gamma$ satisfies $\gamma' = (\omega_0/\rho_0)(\gamma)$, then the curve $\gamma_t = \varphi_t \circ \gamma$ satisfies $\gamma_t' = (\omega_t/\rho_t)(\gamma_t)$.*
3. *The fluid moves links by isotopy. Let $L \subset \mathbb{R}^3$ be compact and let $J \subset I$ be a compact interval with $0 \in J$. There are homeomorphisms $\psi_s$ of $\mathbb{R}^3$, for $s \in J$, with $\psi_s(x)$ continuous in $(s, x)$, such that $\psi_0$ is the identity and $\psi_s(x) = \varphi_s(x)$ for all $x \in L$.*
4. *Two particles never meet: $\varphi_t$ is injective for every $t \in I$. The derivative $D\varphi_t(x)$ is invertible at every point.*

Take for $L$ a link whose components are closed vortex lines at time $0$. By items 2 and 3 the link $\varphi_t(L)$ consists of closed vortex lines at time $t$, and it is ambient isotopic to $L$. So the type of the link does not change.

The first step of the proof holds in every real normed space $E$ with a symmetric continuous bilinear form $B$ in place of the scalar product. Let $v$, $h$ and $\varphi$ be defined on $I \times E$, with the same smoothness as before. For vectors $a$, $b$ put
$$
  \Omega_t(a, b) = B(\partial_a v, b) - B(\partial_b v, a),
$$
where the derivatives are taken at time $t$. *If $B(\partial_t v + (v \cdot \nabla) v, c) = -\partial_c h$ for all $c \in E$, then*
$$
  \Omega_t(D\varphi_t\, a, D\varphi_t\, b) \text{ at the point } \varphi_t(x) \text{ does not depend on } t \in I .
$$
