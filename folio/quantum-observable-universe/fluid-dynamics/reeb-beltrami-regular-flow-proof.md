The group $\Gamma$ acts on $\mathrm{PSL}_2(\mathbb{R})$ on the left, so left-invariant vector fields, forms and metrics on $\mathrm{PSL}_2(\mathbb{R})$ descend to $M$. The Levi-Civita connection of a left-invariant metric maps pairs of left-invariant fields to left-invariant fields, so every quantity in items 1 and 2 is computed on the Lie algebra. The field $V$ generates the fibre rotation because $\exp(\theta V)$ rotates unit tangent vectors by the angle $\theta$.

Items 1 and 2 are computations in the orthonormal frame $e_1 = X$, $e_2 = Y$, $e_3 = V/s$, for which
$$
  [e_1,e_2] = s\,e_3, \qquad [e_2,e_3] = -\tfrac1s\,e_1, \qquad [e_3,e_1] = -\tfrac1s\,e_2 .
$$
Put $\mu_1 = \mu_2 = \tfrac s2$ and $\mu_3 = -\tfrac s2 - \tfrac1s$. The Koszul formula $2g(\nabla_A B, C) = g([A,B],C) - g([B,C],A) + g([C,A],B)$ on left-invariant fields gives $\nabla_{e_i}e_i = 0$ and
$$
  \nabla_{e_1}e_2 = \mu_1 e_3,\;\; \nabla_{e_1}e_3 = -\mu_1 e_2,\;\;
  \nabla_{e_2}e_3 = \mu_2 e_1,\;\; \nabla_{e_2}e_1 = -\mu_2 e_3,\;\;
  \nabla_{e_3}e_1 = \mu_3 e_2,\;\; \nabla_{e_3}e_2 = -\mu_3 e_1 ;
$$
for instance $2g(\nabla_{e_1}e_2, e_3) = s - (-\tfrac1s) + (-\tfrac1s) = s$.

*Item 1.* $\mathrm{ad}_V$ sends $X \mapsto -Y$, $Y \mapsto X$, $V \mapsto 0$, and $g_s(\mathrm{ad}_V X, Y) + g_s(X, \mathrm{ad}_V Y) = -1 + 1 = 0$, so $\mathrm{ad}_V$ is skew. Hence the right translations $\exp(tV)$, which are the flow of the left-invariant field $V$, are isometries: $V$ is Killing, $\nabla V$ is skew and $\mathrm{div}\,V = \mathrm{tr}\,\nabla V = 0$. From the table, $\nabla_V V = s^2\nabla_{e_3}e_3 = 0$. For the curl let $(\theta^1,\theta^2,\theta^3)$ be the coframe dual to $(e_1,e_2,e_3)$. For a left-invariant form $d\theta(A,B) = -\theta([A,B])$, so $d\theta^3 = -s\,\theta^1\wedge\theta^2$. With $V^\flat = s\,\theta^3$ and $\star(\theta^1\wedge\theta^2) = \theta^3$ we get $\star\,dV^\flat = -s^2\theta^3 = -s\,V^\flat$, that is $\mathrm{curl}\,V = -s\,V$; the equation for $V/s$ follows by linearity.

*Item 2.* Applying item 1 twice, $\mathrm{curl}\,\mathrm{curl}\,V = s^2 V$. For the Ricci curvature, $R(e_1,e_3)e_3 = -\nabla_{e_3}\nabla_{e_1}e_3 - \nabla_{[e_1,e_3]}e_3 = -\mu_1\mu_3\,e_1 - \tfrac1s\mu_2\,e_1$, since $\nabla_{e_3}e_3 = 0$ and $[e_1,e_3] = \tfrac1s e_2$. So $K(e_1,e_3) = -\mu_1\mu_3 - \mu_2/s = \tfrac{s^2}{4}$, likewise $K(e_2,e_3) = \tfrac{s^2}{4}$, and the same computation shows the off-diagonal entries $\mathrm{Ric}(e_3,e_1)$, $\mathrm{Ric}(e_3,e_2)$ vanish. Thus $\mathrm{Ric}(V) = \tfrac{s^2}{2}V$. Since $\nabla_{e_i}e_i = 0$, the rough Laplacian of a left-invariant field is $\nabla^*\nabla W = -\sum_i \nabla_{e_i}\nabla_{e_i}W$; for $W = e_3$ the table gives $\nabla_{e_1}\nabla_{e_1}e_3 = -\mu_1^2 e_3$, $\nabla_{e_2}\nabla_{e_2}e_3 = -\mu_2^2 e_3$ and $\nabla_{e_3}\nabla_{e_3}e_3 = 0$, so $\nabla^*\nabla V = (\mu_1^2 + \mu_2^2)V = \tfrac{s^2}{2}V$. As a check, the Weitzenböck identity gives $\Delta_H V = \nabla^*\nabla V + \mathrm{Ric}(V) = s^2 V = \mathrm{curl}\,\mathrm{curl}\,V$, as it must for a divergence-free field.

For item 3 write $u(t) = a(t)\,V$. Then $\mathrm{div}\,u = 0$ and $\nabla_u u = a^2\,\nabla_V V = 0$ by item 1, so with constant $p$ the equations reduce to $a'(t)\,V = \nu\,a(t)\,L V$. By items 1 and 2, $L_{\mathrm{Def}} V = -(s^2 - s^2)\,V = 0$, $L_H V = -s^2 V$ and $L_B V = -\tfrac{s^2}{2} V$. This gives $a' = 0$, $a' = -\nu s^2 a$ and $a' = -\tfrac{\nu s^2}{2} a$ respectively, with the stated solutions. Each $u(t)$ is a smooth multiple of the smooth field $V$ for all $t$.

The Lean theorem `reeb_beltrami_regular_flow` checks items 1 and 2 and the reduction of item 3 on the Lie algebra: `viscous_V` computes the three operators on multiples of $V$, and `ns_V` checks that each flow makes the Navier--Stokes residual $\partial_t u + \nabla_u u - \nu L u$ vanish.

Two standard facts are used throughout: left-invariant vector fields, forms and metrics on $\mathrm{PSL}_2(\mathbb{R})$ descend to $\Gamma\backslash\mathrm{PSL}_2(\mathbb{R})$, and on left-invariant fields the operators $\nabla$, $\mathrm{Ric}$, $\nabla^*\nabla$ and $\Delta_H$ of $(M, g_s)$ are computed in the Lie algebra, as above. $\square$
