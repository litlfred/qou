One verifies the structural properties of the main theorem for $G = \mathrm{SU}(2)$, extending [quantum lifting for SU(2)](#ex:yekutieli-lifting-su2).

**Hypotheses.** The :refterm[quantum universe]{#quantum-universe} is $(\mathrm{Rep}(\mathrm{SU}(2)), \mathcal{O}(\mathrm{SU}(2)), \tau)$ with :refterm[aether deformation parameter]{#aether-parameter} $q$ ([SU(2) QOU](#ex:qou-su2)). Observability holds: $\mathrm{Hom}(\mathbf{1}, \mathrm{Ad}(A)) = 0$ because $\mathrm{Ad}(\mathrm{SU}(2)) \cong \mathfrak{su}(2)$ has no trivial sub-representation. The adjoint representation is irreducible.

**(1) :refterm[Descent]{#descent} terminates.** The center of the endomorphism algebra is $Z(\mathrm{End}_{\mathbf{C}}(A)) \cong \mathcal{O}(\mathrm{SU}(2))^{\mathrm{SU}(2)}$. This ring of $\mathrm{SU}(2)$-invariant functions has Krull dimension $\mathrm{rank}(\mathrm{SU}(2)) = 1$. The geometric :refterm[descent]{#descent} tower is:
$$
  \mathbb{CP}^1  \longrightarrow  \mathrm{pt},
$$
which terminates in $1$ step. At each step, the $G_q$-action is faithful. Observability ensures strict dimension reduction.

**(2) First obstruction equals the Euler class.** The :refterm[Reeb bundle]{#reeb-bundle} is the unit tangent bundle $\xi$ of $\mathbb{CP}^1 \cong S^2$, whose total space is $\mathrm{SO}(3) \cong \mathbb{RP}^3$. Its obstruction to lifting along $\mathbb{Z} \to \mathbb{R} \to \mathrm{U}(1)$ is
$$
  \kappa_0 = c_1(\xi) = e(\xi) = \chi(\mathbb{CP}^1) = 2
  \in H^2(\mathbb{CP}^1, \mathbb{Z}) \cong \mathbb{Z}.
$$
The Hopf fibration $\mathrm{SU}(2) \to \mathbb{CP}^1$ is a different circle bundle, with $c_1 = \pm 1$ depending on orientation.

**(3) Kummer persistence.** Since $\chi(\mathbb{CP}^1) = 2$, the bundle $\xi$ has an $n$-th root exactly when $n \mid 2$. Its square root is the Hopf bundle: $2 \cdot c_1(\text{Hopf}) = \pm 2 = \pm c_1(\xi)$, the spin structure of $S^2$. For every $n \geq 3$ the obstruction $2 \bmod n \in H^2(\mathbb{CP}^1, \mu_n)$ is non-zero and no $n$-th root exists; by contrast, additive jet-tower corrections on $\mathbb{CP}^1$ lie in $H^2(\mathbb{CP}^1, \mathcal{O}_{\mathbb{CP}^1}) = 0$.

**(4) Branch point formula.** The :refterm[projective line object]{#projective-line-object} is $\mathbb{P}(V) = \mathbb{CP}^1$, and the covering is the identity $S = \mathbb{CP}^1 \to \mathbb{CP}^1$, of degree $d = 1$. The Riemann--Hurwitz formula gives
$$
  R_{\mathrm{tot}} = 2d - \chi(S) = 2 \cdot 1 - 2 = 0,
$$
so the covering is unramified and has no branch points, as every degree-one map of closed surfaces must. The distinguished points of $\mathbb{CP}^1$ are instead the two fixed points $\{0, \infty\}$ of the maximal torus $\mathrm{U}(1) \subset \mathrm{SU}(2)$ acting by rotation about the $e_3$-axis, the north and south poles of $\mathbb{CP}^1 \cong S^2$.

**Terminal fibre data** ([remark on terminal fibres](#rem:qu-to-qou-terminal-fibre)). At each torus-fixed point $p \in \{0, \infty\} \subset \mathbb{CP}^1$, the QOU reduces to fiber data $(\mathcal{O}(\mathrm{SU}(2)), \tau, q(p))$ with the involution:
$$
  \sigma \colon \mathbb{CP}^1
   \hookrightarrow 
  \mathrm{Ad}(\mathrm{SU}(2))
  =  \mathfrak{su}(2).
$$
This embedding realizes $\mathbb{CP}^1 \cong S^2$ as the unit sphere in $\mathfrak{su}(2) \cong \mathbb{R}^3$. At the north pole $p = 0$, the involution acts as $\sigma(v) = e_3 v e_3^{-1}$. This is the identity on $\mathrm{U}(1)$-invariant sections and negation on off-diagonal components. The fiber data at $p = \infty$ is conjugate via the Weyl group element $w \colon e_3 \mapsto -e_3$.

**Conclusion.** Properties (1)–(4) hold for $\mathrm{SU}(2)$, with (4) holding in the degenerate form $R_{\mathrm{tot}} = 0$, and the terminal fibre data is read at the torus-fixed points. The quantum universe $(\mathrm{Rep}(\mathrm{SU}(2)), \mathcal{O}(\mathrm{SU}(2)), \tau)$ with observability and the :refterm[Quantum lifting condition]{#yekutieli-lifting-condition} is a :refterm[quantum observable universe]{#quantum-observable-universe}. Descent terminates in $1$ step, the Reeb bundle has a square root (the Hopf bundle) but no $n$-th root for $n \geq 3$, the identity covering of $\mathbb{CP}^1$ is unramified ($R_{\mathrm{tot}} = 0$), its two torus-fixed points carry the terminal fibre data, and the fiber data is governed by the adjoint embedding $S^2 \hookrightarrow \mathfrak{su}(2)$.
