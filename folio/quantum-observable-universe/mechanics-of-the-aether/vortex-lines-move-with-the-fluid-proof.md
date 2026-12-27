The idea is to follow the particles. In the coordinates of the starting points the force is still a gradient, and a gradient has no curl. So the curl of the velocity, seen as a form on pairs of vectors, cannot change. The conservation of mass then turns this form into a vector field.

**The vorticity form is constant along the flow.** Fix $x$ and vectors $a$, $b$. Let $u(t, x) = v(t, \varphi_t(x)) = \partial_t \varphi_t(x)$ be the velocity of the particle, and let $a_t = D\varphi_t(x)\,a$ and $b_t = D\varphi_t(x)\,b$. By the chain rule the derivative of $u$ in the direction $a$ is the derivative of $v$ in the direction $a_t$. So
$$
  \Omega_t(a_t, b_t) = B(\partial_a u, b_t) - B(\partial_b u, a_t).
$$
Since $\varphi$ and $u$ are twice continuously differentiable, derivatives in $t$ and in $x$ can be exchanged. This gives $\partial_t a_t = \partial_a u$, $\partial_t b_t = \partial_b u$ and $\partial_t \partial_a u = \partial_a \partial_t u$. Hence
$$
  \frac{d}{dt}\, \Omega_t(a_t, b_t)
  = B(\partial_a \partial_t u, b_t) - B(\partial_b \partial_t u, a_t)
  + B(\partial_a u, \partial_b u) - B(\partial_b u, \partial_a u).
$$
The last two terms cancel, because $B$ is symmetric. For the first two, the acceleration $\partial_t u$ is $\partial_t v + (v \cdot \nabla) v$ at the point $\varphi_t(x)$. By the Euler equation $B(\partial_t u, c) = -(\partial_c h)(t, \varphi_t(x))$ for every fixed $c$. We differentiate in the direction $a$ and put $c = b_t$:
$$
  B(\partial_a \partial_t u, b_t) = -D^2 h(a_t, b_t).
$$
The second derivative of $h$ is symmetric, so the first two terms cancel as well. The derivative is zero on the interval $I$, and the form is constant.

**From the form to the vorticity vector.** In $\mathbb{R}^3$ with the scalar product,
$$
  \Omega_t(a, b) = \omega_t \cdot (a \times b),
$$
as one sees by writing out both sides in the entries $\partial_j v_i$. At $t = 0$ the flow is the identity, so the first step says
$$
  \omega_t(\varphi_t(x)) \cdot (a_t \times b_t) = \omega_0(x) \cdot (a \times b).
$$

**Volumes.** Let $c$ be a third vector and $c_t = D\varphi_t(x)\,c$. The equation $\partial_t a_t = \partial_a u$ says that $a_t$, $b_t$ and $c_t$ all satisfy the linear equation $\partial_t a_t = Dv\,a_t$. The derivative of the volume $a_t \cdot (b_t \times c_t)$ is therefore $\operatorname{div} v$ times this volume. By the conservation of mass, the derivative of $\rho_t(\varphi_t(x))$ is $-\operatorname{div} v$ times $\rho_t(\varphi_t(x))$. The product of the two is constant:
$$
  \rho_t(\varphi_t(x))\; a_t \cdot (b_t \times c_t) = \rho_0(x)\; a \cdot (b \times c).
$$
For the coordinate vectors $a = e_1$, $b = e_2$, $c = e_3$ the right side is $\rho_0(x) \neq 0$. So the images of the three coordinate vectors are linearly independent, and $D\varphi_t(x)$ is invertible.

**Item 1.** Every vector $w$ in $\mathbb{R}^3$ is recovered from its products with the three vector products:
$$
  \bigl(w \cdot (b \times c)\bigr)\, a + \bigl(w \cdot (c \times a)\bigr)\, b + \bigl(w \cdot (a \times b)\bigr)\, c
  = \bigl(a \cdot (b \times c)\bigr)\, w .
$$
Take $w = \omega_t(\varphi_t(x))$ and for $a, b, c$ the images of $e_1, e_2, e_3$. By the second step the three coefficients on the left are the coordinates of $\omega_0(x)$. The left side is then $D\varphi_t(x)\,\omega_0(x)$. By the third step the factor on the right is $\rho_0(x)/\rho_t(\varphi_t(x))$. Division by $\rho_0(x)$ gives item 1.

**Item 2.** By the chain rule and item 1,
$$
  \gamma_t' = D\varphi_t(\gamma)\, \gamma' = D\varphi_t(\gamma)\, \frac{\omega_0(\gamma)}{\rho_0(\gamma)}
  = \frac{\omega_t(\gamma_t)}{\rho_t(\gamma_t)} .
$$

**Item 3.** Suppose that $\varphi_t(x) = \varphi_t(y)$. The two paths $s \mapsto \varphi_s(x)$ and $s \mapsto \varphi_s(y)$ solve the same differential equation $z' = v(s, z)$, and they agree at time $t$. On a compact interval in $I$ around $0$ and $t$ both paths stay in a closed ball. There $Dv$ is bounded, so $v$ satisfies a Lipschitz condition in the space variable. By the uniqueness theorem for differential equations the two paths agree at every time of the interval, and at time $0$ this says $x = y$. The derivative is invertible by the step on volumes.

**Item 4.** By items 2 and 3 the images of the components of $L$ are disjoint closed vortex lines without self-intersections, and $\omega_t \neq 0$ on them. Let $t > 0$; the case $t < 0$ is the same. The set of all points $\varphi_s(x)$ with $0 \le s \le t$ and $x \in L$ is compact. Choose a smooth function $\chi$ on $\mathbb{R}^3$ with compact support that is $1$ in a neighbourhood of this set. The field $\chi v$ is twice continuously differentiable, and it vanishes outside a compact set. So its flow $\psi_s$, with $\psi_0$ the identity, is defined on all of $\mathbb{R}^3$ for $0 \le s \le t$ and consists of diffeomorphisms of class $C^2$. For $x \in L$ the path $s \mapsto \varphi_s(x)$ stays where $\chi = 1$, so it also solves the equation of the field $\chi v$. By uniqueness $\psi_s(x) = \varphi_s(x)$. Hence $\psi_s$ is an ambient isotopy from the identity to a diffeomorphism $\psi_t$ with $\psi_t(L) = \varphi_t(L)$.
