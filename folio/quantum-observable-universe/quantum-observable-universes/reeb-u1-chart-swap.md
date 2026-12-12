Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe}, and let $T_q \subseteq \mathrm{Aut}_{\mathbf{C}}(\mathbb{P}(V))$ be the image of the :refterm[maximal torus]{#maximal-torus} acting on $\mathbb{P}(V) = G_q / T_q$. Then

- **(H1)** the chart-swap subgroup is the torus: $\langle \rho_{\varTheta} : \varTheta \in U(1) \rangle = T_q$; and
- **(H2)** the Reeb-flow subgroup is the torus: $\langle \phi_t : t \in \mathbb{R} \rangle = T_q$;

so the chart-swap and Reeb-flow subgroups coincide in $\mathrm{Aut}_{\mathbf{C}}(\mathbb{P}(V))$:
$$
  \langle \rho_{\varTheta} : \varTheta \in U(1) \rangle = \langle \phi_t : t \in \mathbb{R} \rangle .
$$

**Heuristic (not a proof).** For $G_q = \mathrm{SU}_q(2)$ the argument below supports (H1) and (H2); it is not formalised, and it uses the classical torus weights without deriving them for the quantum group. Left multiplication by $T_q$ commutes with the right action defining $G_q / T_q$, so it descends to $\mathbb{P}(V)$; its kernel is the centre $\{\pm 1\}$, and its image is again a circle. For (H2), the Reeb generator of the [constructive Reeb derivation on Bring's coordinate ring](#ex:categorical-reeb-brings) is $\xi = e_3 = \tfrac{i}{2}\mathrm{diag}(1, -1) \in \mathfrak{su}(2)$, which spans the Lie algebra of $T_q$, so $\{\exp(t\xi)\}$ is $T_q$. For (H1), the chart-swap family $\rho_\varTheta \colon Z \mapsto e^{i\varTheta} Z$ of the [affine-chart origin of $i$ and $q$](#rem:affine-chart-origin-of-i-and-q) rotates the coordinate $Z = y x^{-1}$ of the [contact affine chart](#def:contact-affine-chart); the torus gives $x$ weight $+\tfrac12$ and $y$ weight $-\tfrac12$, so $Z$ has weight $-1$, and every phase occurs. The same weights give the dictionary $\phi_t \cdot Z = e^{-it} Z = \rho_{-t}(Z)$. The flow is a rotation because $\xi$ is anti-Hermitian; the Hermitian element $-i\xi = \tfrac12 \mathrm{diag}(1, -1) \in \mathfrak{sl}_2(\mathbb{C})$ instead generates the real dilation $Z \mapsto e^{-t} Z$, which is not in $T_q$, and the two are exchanged by the Wick rotation $t \mapsto -it$.
