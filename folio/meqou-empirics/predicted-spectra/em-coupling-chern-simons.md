**The Chern--Simons level as a choice of $q$**

The [existence proposition](#meqou-foundations:prop:quantum-observable-universe-exists) does not fix $q$: over $\mathbb{C}$ every nonzero $q$ that is not a root of unity is allowed. The Chern--Simons reading makes a further choice, $q = e^{\pi i/(k + h^{\vee})}$ and $\mathbf{C} = \mathrm{Rep}_{k}(\widehat{\mathfrak{g}})$, the modular tensor category at level $k$. This choice ties $k$ to $q$. This category simultaneously fixes the braiding in the Skein relation and the Chern-Simons partition function on the brane. The index $k = \langle c_{2}(\mathrm{Ad}(P)), [M] \rangle$ determines the $q$-deformation of the $q$-dimensions $[m]_{q}, [n]_{q}$ and the functional $\mathrm{CS}(T_{m, n})$ through a single Reshetikhin-Turaev construction. The numerical prediction specialises this shared object. Under this choice it does not combine two independent quantities.

**Conjecture (Chern-Simons :refterm[descent]{#meqou-foundations:descent} correction, $\kappa$ unproved).**
*The fine structure constant receives corrections from the Chern–Simons invariants of the force-carrier torus knots $T_{2,9}$ and $T_{3,5}$ on Bring's surface:*

$$
  \frac{1}{\alpha_{\mathrm{EM}}}
  = q \cdot [9]_q \cdot [10]_q \cdot
    \Bigl(1 + \frac{\delta_{\mathrm{CS}}}{1 - \delta_{\mathrm{CS}}\kappa}\Bigr)
$$

*The correction tower $\sum_{j\ge1}\delta_{\mathrm{CS}}^{\,j}\kappa^{\,j-1}$ is
geometric with ratio $\delta_{\mathrm{CS}}\kappa \approx 2.7\times10^{-3}$, so it
sums in closed form and has no truncation order to choose. The
order-$\delta_{\mathrm{CS}}^2$ approximation $1 + \delta_{\mathrm{CS}} +
\delta_{\mathrm{CS}}^2\kappa$ is its
second-order truncation and shifts the sum by $11.06$ ppb.*

*where:*

$$
  \delta_{\mathrm{CS}}
  = \frac{\bigl(\mathrm{CS}(T_{2,9}) + \mathrm{CS}(T_{3,5})\bigr)
              \cdot \tfrac{[2]_q}{2} \cdot \hbar_q^2}
             {q \cdot [9]_q \cdot [10]_q}
$$

*and $\kappa = \det G_{\mathrm{CS}}^{\mathrm{cl}} / \det G_{\mathrm{CS}}^{q}$ is the Gram determinant ratio of the classical and $q$-deformed Chern–Simons pairing on Bring's surface.*

*At the proton-pinned $q_0$ with the Witten-1988 value $\kappa \approx 1.722$, $1/\alpha$ evaluates to $137.0359351$ with the tower summed to all orders. The CODATA-2022 \cite{codata2022} value is $137.035999177(21)$, so the residual is $-468$ ppb. The value $\kappa = 1.722$ derives from the sketched Gram-determinant computation, which has not been completed. Exact matching at this pin requires $\kappa \approx 1.9153$, which differs from the Witten value by $11.2\%$.*

*Of the two candidate causes (a wrong Gram-determinant identification of $\kappa$, or an order-$\delta_{CS}^2$ truncation omitting higher-order contributions), the second is now excluded. The tower is geometric with ratio $\delta_{CS}\kappa \approx 2.7\times10^{-3}$, so it sums in closed form as $1 + \delta_{CS}/(1-\delta_{CS}\kappa)$, and the omitted orders are worth $11.06$ ppb against a $468$ ppb gap (roughly one part in forty). Summing them makes the residual smaller but leaves it the same size. The defect is therefore $\kappa$, the quantity whose derivation remains unproved.*

*Proof sketch (does not close $\kappa$).*
The bare coupling $\alpha = q^{-1}/([9]_q \cdot [10]_q)$ arises from the antisymmetric braiding eigenvalue. This is Layer 2 of [EM coupling projection](#meqou-standard-model:prop:em-coupling-projection). It is normalized by the force-carrier $q$-dimensions from Layer 3.

The correction arises from the :refterm[descent]{#meqou-foundations:descent} decomposition of the coupling endomorphism $P_{\mathrm{anti}}$ on the force-carrier configuration. The torus knots $T_{2,9}$ and $T_{3,5}$ are non-hyperbolic. Their $\tau$-image geometric invariant is the Chern–Simons functional, not the hyperbolic volume:

$$
  \mathrm{CS}(T_{m,n})
  = \frac{\pi^2 (m^2-1)(n^2-1)}{12 m n}.
$$

The factor $[2]_q/2$ is the $q$-deformation of $\mathrm{Vol}(S^3)/\mathrm{Vol}(S^3_{\mathrm{classical}})$. It replaces $\mathrm{Vol}(S^3) = 2\pi^2$ with $\mathrm{Vol}(S^3_q) = \pi^2 [2]_q$.

At order $J^2$, the Gram matrix of the Chern-Simons pairing for the configuration $(T_{2,9}, T_{3,5})$ on Bring's surface gives:

$$
  G_{\mathrm{CS}} =
  \begin{pmatrix}
    \mathrm{CS}_1 + \pi^2 s_1^2 / c_1^2
    & \pi^2 \ell^2 / (c_1 c_2) \\
    \pi^2 \ell^2 / (c_1 c_2)
    & \mathrm{CS}_2 + \pi^2 s_2^2 / c_2^2
  \end{pmatrix}
$$

where $s_i = (m_i-1)(n_i-1)$ is the self-linking, $\ell = |m_1 n_2 - m_2 n_1| = 17$ is the linking number, and $c_i = m_i n_i$ is the crossing product. The $q$-deformed version replaces $m,n$ with $[m]_q, [n]_q$.

The determinant ratio $\kappa = \det G^{\mathrm{cl}}_{\mathrm{CS}} / \det G^{q}_{\mathrm{CS}}$ is conjectured to capture the self-dual damping at the $J^2$ level, with numerical value $\kappa \approx 1.722$. Here $G_{\mathrm{CS}}$ is the $2 \times 2$ Chern--Simons pairing displayed above, **not** the $6 \times 6$ Markov--Gram matrix $\mathrm{tr}_M(b_i b_j)$ of [Frobenius Gram matrix](#meqou-geometry-and-mass:prop:frobenius-gram-matrix), which is a different matrix and is singular under the production trace convention. This identification is unproved. The Gram matrix is dimensionally ambiguous. Two sources of freedom were named here: the choice of basis for the rank-$2$ sublattice, and the explicit form of $s_i, \ell, c_i$ in the $q$-deformed setting. Neither survives examination as an explanation of the residual.

The first is not a source of freedom at all. Write $B$ for the change of basis. A Gram matrix transforms by congruence, $G \mapsto B^{\top} G B$, so its determinant acquires $(\det B)^2$, the same factor on both sides of the ratio, where it cancels. Hence $\kappa$ is independent of the basis for every invertible $B$, unimodular or otherwise, so no choice of rank-$2$ sublattice can move it (confirmed numerically to $60$ digits under unimodular, index-$2$ and irrational $B$).

The second is finite, and has been enumerated. Each of $s_i$, $\ell$, $c_i$ and $\mathrm{CS}$ admits two readings of the instruction *replace $m,n$ with $[m]_q,[n]_q$* (deform the composite, or deform its constituents), giving $16$ combinations, of which the displayed formula is one. Evaluated at the proton-pinned $q_0$, $\kappa$ ranges over $[-10.92, 144.61]$ and **none** of the $16$ falls inside the window $[1.8739, 1.9567]$ that would bring $1/\alpha$ within $100$ ppb. The shipped reading is the closest of the $16$, which is what selecting for closeness would produce and is therefore not evidence that it is correct.

This is a scope-limited negative: the $[m]_q$ substitution family, *alone*, does not supply the required $\kappa$. It does not exclude a Gram-determinant $\kappa$, because a different pairing (different matrix entries, rather than a different reading of these ones) is untouched by the enumeration. The resulting $\kappa$ is not computed end-to-end. A direct fit to CODATA-2022 gives $\kappa \approx 1.9153$ at the proton-pinned $q_0$ with the tower resummed; the corresponding fit at the lepton-pinned $q$ under the order-$\delta_{CS}^2$ truncation against CODATA-2018 \cite{codata2018} gives $\kappa \approx 1.8878$. Of the three explanations this paragraph has offered for the residual, two are now closed: the missing higher-order term is excluded by the resummation above, and the two named ambiguities in $\kappa$ are excluded by the paragraphs above. What survives is the third: that the ansatz uses the wrong decomposition, so that the pairing whose determinants are being compared is not the right one.

While all $16$ $[m]_q$ readings of the $2 \times 2$ ansatz miss $[1.8739, 1.9567]$, replacing that $2 \times 2$ ansatz with the $8 \times 8$ homological Seifert pairing $V_K - q^{-1} V_K^{\top}$ on $H_1(\Sigma_4; \mathbb{Z}) \cong \mathbb{Z}^8$ ($b_1(\Sigma_4) = 8$) for $K \in \{T_{2,9}, T_{3,5}\}$ at the horizontal Dirac scale $q^{-1}$ yields

$$
  \kappa_{\mathrm{Seifert}}(q)
  := \frac{\det(V_{2,9} - V_{2,9}^{\top})\,\det(V_{3,5} - V_{3,5}^{\top})}
          {\det(V_{2,9} - q^{-1} V_{2,9}^{\top})\,\det(V_{3,5} - q^{-1} V_{3,5}^{\top})}
  = \frac{q^{b_1(\Sigma_4)}}{\Delta_{T_{2,9}}(q)\,\Delta_{T_{3,5}}(q)},
$$

where $\Delta_{T_{m,n}}(q)$ is the balanced Alexander polynomial ($\Delta_{T_{m,n}}(1) = 1$). At the proton-pinned $q_0$, $\kappa_{\mathrm{Seifert}}(q_0) \approx 1.90516$ lies inside $[1.8739, 1.9567]$ ($0.53\%$ below $1.91531$) and gives $1/\alpha_{\mathrm{EM}} \approx 137.0359958$, reducing the resummed proton-pin residual from $-468\;\mathrm{ppb}$ to $-24.5\;\mathrm{ppb}$ ($+55.2\;\mathrm{ppb}$ at the lepton-pinned $q_0$). Identifying $\kappa_{\mathrm{Seifert}}(q)$ with the Chern--Simons $J^2$ determinant remains unproved, and its $-24.5\;\mathrm{ppb}$ residual remains $67\times$ larger in magnitude than the $-0.365\;\mathrm{ppb}$ residual of the additive Bring zero-mode form. **Epistemic status: Selected, not Derived.** The variable $u = q^{-1}$ is one of four members $u \in \{q^{\pm 1}, q^{\pm 2}\}$ of the Seifert family $\kappa(u) = 1/(u^{8}\,\Delta_{T_{2,9}}(u)\,\Delta_{T_{3,5}}(u))$, and it is the only member near the target. The quadratic relation $(\sigma - q)(\sigma + q^{-1}) = 0$ fixes the Hecke eigenvalue ratio at $-q^{-2}$, so the Burau variable it supplies is $u = q^{-2}$, where $\kappa(q^{-2}) = q^{16}[2]_q[9]_q[3]_q[5]_q/([18]_q[15]_q) \approx 2.62955$ gives $+1727\;\mathrm{ppb}$ at the proton-pinned $q_0$ ($+1806\;\mathrm{ppb}$ at the lepton-pinned $q_0$). Until a reason for $u = q^{-1}$ is derived, the $-24.5\;\mathrm{ppb}$ figure is a selection. Closing $\kappa$ structurally remains an open problem.$\square$
