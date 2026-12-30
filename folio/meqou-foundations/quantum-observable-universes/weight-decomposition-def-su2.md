Let the diagonal torus $T = \mathrm{U}(1) \subset \mathrm{SU}(2)$ act by right translation. The entries of the Maurer--Cartan form
$$
  g^{-1} dg = \begin{pmatrix} \omega_0 & \omega_- \\ \omega_+ & -\omega_0 \end{pmatrix}
$$
are a basis of the module $\Omega^1(\mathcal{O}(\mathrm{SU}(2)))$. The form $\omega_0$ has torus weight $0$ and is dual to the Cartan generator along the Hopf fibre. The forms $\omega_\pm$ have torus weights $\pm 2$ and span the complexified cotangent directions transverse to $T$. Writing an arbitrary $1$-form as $\alpha = f_0\,\omega_0 + f_+\,\omega_+ + f_-\,\omega_-$ and expanding each coefficient $f_\bullet = \sum_{m \in \mathbb{Z}} f_{\bullet, m}$ into $T$-characters, the weight projections $\mathrm{wt}_0$ and $\mathrm{wt}_{\neq 0}$ isolate the total-weight-zero and non-zero-weight pieces:

$$
  \alpha_0 = \mathrm{wt}_0(\alpha) = f_{0, 0}\,\omega_0 + f_{+, -2}\,\omega_+ + f_{-, 2}\,\omega_-, \qquad
  \alpha_{\neq 0} = \mathrm{wt}_{\neq 0}(\alpha) = \alpha - \alpha_0.
$$

In particular, a left-invariant $1$-form with constant coefficients ($f_\bullet \in \mathbb{C}$) splits as $\mathrm{wt}_0(c_0\omega_0 + c_+\omega_+ + c_-\omega_-) = c_0\omega_0$ and $\mathrm{wt}_{\neq 0}(c_0\omega_0 + c_+\omega_+ + c_-\omega_-) = c_+\omega_+ + c_-\omega_-$, separating the Cartan direction from the root directions of $\mathfrak{su}(2)^*$.

The same holds over every commutative ring $R$, for the coordinate algebra $R[x_0, x_1, x_2, x_3]/(x_0 x_3 - x_1 x_2 - 1)$ of $\mathrm{SL}_2$, with the torus of the matrices $\mathrm{diag}(u, u^{-1})$. The part of weight $m$ of $\alpha$ is $f_{0,m}\,\omega_0 + f_{+,m-2}\,\omega_+ + f_{-,m+2}\,\omega_-$.
