*The :refterm[equivariant polarised Hodge data]{#equivariant-polarised-hodge-datum} on $\mathbb{R}^2 \otimes W$ are in bijection with $\mathbb{R}^{\times} \times \mathbb{H}$, where $\mathbb{H}$ is the upper half-plane. The bijection sends $(\lambda, \tau)$, $\tau = x + iy$, to*

$$
  Q = \lambda\,\varepsilon \otimes g, \qquad
  J = \operatorname{sgn}(\lambda)\, j_\tau \otimes 1, \qquad
  j_\tau = \frac{1}{y}\begin{pmatrix} -x & -(x^2 + y^2) \\ 1 & x \end{pmatrix},
$$

*where $\varepsilon$ is the standard symplectic form on $\mathbb{R}^2$ and $g$ is the invariant form on the :refterm[standard representation of $S_5$]{#standard-representation-of-s5}. So the family has exactly three real parameters: the scale $|\lambda|$ and the two real coordinates $(x, y)$ of the period $\tau$.*

*The same holds with $W$ replaced by $W \otimes \mathrm{sgn}$. If in addition $J$ is required to anticommute with the real structure $r \otimes 1$, $r = \mathrm{diag}(1, -1)$, the family is cut down to $x = 0$, which leaves two parameters.*

**Proof.** Every $S_5$-equivariant endomorphism of $\mathbb{R}^2 \otimes W$ has the form $A \otimes 1$, and every invariant bilinear form has the form $B \otimes g$, because the commutant of $W$ is $\mathbb{R}$ and its invariant forms are multiples of $g$. So $J = j \otimes 1$ with $j^2 = -1$, and $Q = \lambda\,\varepsilon \otimes g$ with $\lambda \neq 0$, since $Q$ is alternating and $g$ is symmetric. The conditions $Q(J\cdot, J\cdot) = Q$ and $Q(v, Jv) > 0$ reduce to $\det j = 1$ and positive-definiteness of $\lambda\,\varepsilon j$. A real $2 \times 2$ matrix with $j^2 = -1$ and $\det j = 1$ is $\pm j_\tau$ for a unique $\tau \in \mathbb{H}$, and positivity fixes the sign to $\operatorname{sgn}(\lambda)$. For $W \otimes \mathrm{sgn}$, the group acts on $\mathbb{R}^2 \otimes W$ by $\operatorname{sign}(\sigma)$ times the old action; a scalar $\pm 1$ factors out of a commutator, and in the invariance condition it appears twice and squares to $1$. So the equivariance and invariance conditions on $(J, Q)$ are literally the same as for $W$, and the classification carries over word for word. For the last claim, $j_\tau r = -r j_\tau$ holds exactly when the diagonal entries of $j_\tau$ vanish, that is, when $x = 0$. ∎
