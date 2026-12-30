Let $R$ be a commutative ring with invertible :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q \in R^\times$ ([aether deformation parameter](#meqou-foundations:def:aether-parameter)) and Hecke skein step $h := q - q^{-1} \in R$:

1. *Three-quark cleared-$9$ charge-square polarization and negative Cottingham shift.* For cleared quark charges $(q_1, q_2, q_3) \in R^3$ with $3 Q_u := 2$ and $3 Q_d := -1$, define the cleared-$9$ one-body self-energy sum $S_1(q_1, q_2, q_3) := q_1^2 + q_2^2 + q_3^2$ and two-body pairwise Coulomb sum $S_2(q_1, q_2, q_3) := q_1 q_2 + q_1 q_3 + q_2 q_3$. Over $R$, $(q_1 + q_2 + q_3)^2 = S_1 + 2 S_2$, evaluating on the :refterm[proton]{#categorical-proton} (`uud` $= (2, 2, -1)$) and :refterm[neutron]{#categorical-neutron} (`udd` $= (2, -1, -1)$) of [the baryon-octet weight diagram](#prop:baryon-octet-decomposition) to

$$
  \bigl(S_1(\mathfrak{p}),\,S_2(\mathfrak{p}),\,(3 Q_{\mathfrak{p}})^2\bigr) \;=\; (9,\,0,\,9),
  \qquad
  \bigl(S_1(\mathfrak{n}),\,S_2(\mathfrak{n}),\,(3 Q_{\mathfrak{n}})^2\bigr) \;=\; (6,\,-3,\,0),
$$

with equal cleared-$9$ differences $S_1(\mathfrak{n}) - S_1(\mathfrak{p}) = -3$ and $S_2(\mathfrak{n}) - S_2(\mathfrak{p}) = -3$ (both $-\tfrac{1}{3}$ after dividing by $9$). Over any strict linearly ordered commutative ring $R$, model the electromagnetic energy of a baryon (cf. the Cottingham electromagnetic self-energy \cite{cottingham1963}) by $9\,E_{\mathrm{EM}} := k_1 S_1 + k_2 S_2$, with the same kernels $k_1, k_2$ for both nucleons (this form is an assumption, not derived here). Then for all $k_1, k_2 \ge 0$ with $k_1 + k_2 > 0$, the shift satisfies $9\,\Delta E_{\mathrm{EM}}(\mathfrak{n} - \mathfrak{p}) = -3(k_1 + k_2) < 0$.

2. *Chiral strong-isospin sign opposition on locally varying $q(x) > 1$ patches and Kaplan--Manohar ratio bridge.* When $R$ is strict linearly ordered with $q > 1$, the chiral crossing gap satisfies $q - q^{-1} > 0$, so $\chi\,(q - q^{-1}) > 0$ for every susceptibility $\chi > 0$; that the strong-isospin shift has this form is an assumption, not derived here. Independently of it, the strong shift is opposite in sign to the electromagnetic one: whenever $\Delta m_{\mathfrak{n}\mathfrak{p}} = \Delta_{\mathrm{strong}} + \Delta E_{\mathrm{EM}} > 0$ with $\Delta E_{\mathrm{EM}} < 0$, one has $\Delta_{\mathrm{strong}} = \Delta m_{\mathfrak{n}\mathfrak{p}} - \Delta E_{\mathrm{EM}} > \Delta m_{\mathfrak{n}\mathfrak{p}} > 0$. Moreover, whenever cleared chiral mass ratios satisfy $4 Q_{\mathrm{KM}}^2(m_d - m_u) = (S^2 - 1)(m_u + m_d)$ \cite{leutwyler1996-ratios} (the combination left invariant by the Kaplan--Manohar reparametrisation \cite{kaplan-manohar1986}), regrouping in $R$ yields

$$
  \bigl(4 Q_{\mathrm{KM}}^2 + S^2 - 1\bigr)\,m_u
  \;=\;
  \bigl(4 Q_{\mathrm{KM}}^2 - S^2 + 1\bigr)\,m_d.
$$

3. *Universal braid Jucys--Murphy commutativity, centrality in $H_3(R, q)$, and Young-content eigenvalues.* In every monoid $M$ whose elements $T_1, T_2$ satisfy the Artin braid relation $T_1 T_2 T_1 = T_2 T_1 T_2$, the multiplicative Jucys--Murphy elements $J_2 := T_1^2$ and $J_3 := T_2 T_1^2 T_2$ commute ($J_2 J_3 = J_3 J_2$) \cite{jucys1974, murphy1992}. On the six-element Coxeter basis $\{1, T_1, T_2, T_1 T_2, T_2 T_1, T_1 T_2 T_1\}$ of $H_3(R, q)$ with $T_i^2 = h T_i + 1$ ([annular-nonet Jucys--Murphy twist](#prop:nonet-annular-singlet-and-borromean-discharge)) \cite{kazhdan-lusztig1979}, $J_2 = 1 + h T_1$ and $J_3 = 1 + h T_2 + h T_1 T_2 T_1$ have central sum $J_2 + J_3 \in Z(H_3(R, q))$ and central product $J_2 J_3 \in Z(H_3(R, q))$, and act by denominator-free Young-content powers in the three representations of $H_3(R, q)$ labelled by the partitions of $3$ (irreducible for generic $q$; irreducibility is neither used nor proved here). These are $T_1, T_2 \mapsto q$ on $(3)$, $T_1, T_2 \mapsto -q^{-1}$ on $(1, 1, 1)$, and on $(2, 1)$, acting on column vectors in $R^2$,

$$
  T_1 \;\mapsto\; \begin{pmatrix} q & 0 \\ 1 & -q^{-1} \end{pmatrix},
  \qquad
  T_2 \;\mapsto\; \begin{pmatrix} -q^{-1} & 1 \\ 0 & q \end{pmatrix}.
$$

   The values are:
   - on the symmetric sector $(3)$: $(J_2, J_3, J_2 + J_3, J_2 J_3) \mapsto (q^2,\,q^4,\,q^2 + q^4,\,q^6)$;
   - on the alternating sector $(1, 1, 1)$: $(J_2, J_3, J_2 + J_3, J_2 J_3) \mapsto (q^{-2},\,q^{-4},\,q^{-2} + q^{-4},\,q^{-6})$;
   - on the two-dimensional hook sector $(2, 1)$: $J_2 + J_3 \mapsto (q^2 + q^{-2})\,I_2$ and $J_2 J_3 \mapsto I_2$, with division-free simultaneous eigenvectors $v_+ = (q + q^{-1}, 1)$ of $(J_2, J_3)$-eigenvalues $(q^2, q^{-2})$ and $v_- = (0, 1)$ of eigenvalues $(q^{-2}, q^2)$.

4. *Strict channel-gap ordering and cleared cross-ratio cancellation.* Over strict linearly ordered $R$ with $q > 1$, the gap between the two eigenvalues of $J_2$ on two strands, and the three-strand central sums, satisfy

$$
  q^2 - q^{-2} \;=\; (q - q^{-1})(q + q^{-1}) \;>\; 0,
  \qquad
  q^{-2} + q^{-4} \;<\; q^2 + q^{-2} \;<\; q^2 + q^4,
$$

and for any two heavy-meson spin doublets assumed to obey the cleared contact law \cite{de-rujula-georgi-glashow1975} $m_{Q_r}\,m_{\bar{q}_r}\,\Delta M_r = \kappa\,w_r\,(q^2 - q^{-2})$ ($r = 1, 2$), the common factor $(q^2 - q^{-2})$ and the coupling $\kappa$ cancel in the cross-product $m_{Q_1} m_{\bar{q}_1} w_2\,\Delta M_1 = m_{Q_2} m_{\bar{q}_2} w_1\,\Delta M_2$.

**The two-strand gap is an isospin gap.** On two strands of the [weak doublet](#def:labelled-mass-trace) $V$, with $T_1$ the positive crossing, scaled so that $T_1^2 = hT_1 + 1$ and $T_1 = q$ on the three-dimensional channel, the eigenvalue $q^2$ of $J_2$ belongs to the three-dimensional channel of $V \otimes V$ and $q^{-2}$ to the one-dimensional channel. Since $V^* \cong V$, for a light quark and antiquark these are isospin $1$ and isospin $0$. The $\rho$ and the pion both have isospin $1$, so they lie in the same channel and the gap does not separate them. A spin gap would need a second rank-two factor on each quark strand, with a crossing of its own, and that factor is not derived. The contact law in item 4 is therefore a hypothesis about spin doublets, not a consequence of the braid algebra.
