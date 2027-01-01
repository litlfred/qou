Let $R$ be a commutative ring. In the unsaturated pre-$\alpha$ few-body regime ($A \in \{2, 3\}$), define on $R \times R$ the diagonal rational Gram bilinear form $\langle (u_1, \tilde w_1), (u_2, \tilde w_2)\rangle_G := 8 u_1 u_2 + \tilde w_1 \tilde w_2$ and the radical-free ${}^3S_1\text{--}{}^3D_1$ integer tensor endomorphism $T(u, \tilde w) := (\tilde w, 8 u - 2\tilde w)$ [@ericson-weise1988]:

1. *Radical-free $G = \mathrm{diag}(8, 1)$ tensor self-adjointness, spectral decomposition, and quadrupole clearing.* For all $u_1, \tilde w_1, u_2, \tilde w_2 \in R$ and local central, centrifugal, and tensor coefficients $v_C, v_{\mathrm{cent}}, v_T \in R$, the tensor endomorphism $T$ and the coupled local action $L_{\mathrm{loc}}(u, \tilde w) := \bigl(v_C u + v_T \tilde w,\, 8 v_T u + (v_{\mathrm{cent}} + v_C - 2 v_T)\tilde w\bigr)$ are symmetric with respect to $\langle \cdot, \cdot \rangle_G$:
$$
\bigl\langle (u_1, \tilde w_1),\, T(u_2, \tilde w_2)\bigr\rangle_G = \bigl\langle T(u_1, \tilde w_1),\, (u_2, \tilde w_2)\bigr\rangle_G, \qquad
\bigl\langle (u_1, \tilde w_1),\, L_{\mathrm{loc}}(u_2, \tilde w_2)\bigr\rangle_G = \bigl\langle L_{\mathrm{loc}}(u_1, \tilde w_1),\, (u_2, \tilde w_2)\bigr\rangle_G.
$$
Moreover, $T$ satisfies the factored Cayley--Hamilton identity $(T - 2I)(T + 4I)(u, \tilde w) = (0, 0)$, admits $\langle \cdot, \cdot \rangle_G$-orthogonal eigenmodes $(1, 2)$ and $(1, -4)$ with eigenvalues $+2$ and $-4$ ($\langle (1, 2), (1, -4)\rangle_G = 0$) spanning $6(u, \tilde w) = (4u + \tilde w)(1, 2) + (2u - \tilde w)(1, -4)$, and clears every square root from the impulse-approximation electric quadrupole integrand via $r^2(8 u \tilde w - \tilde w^2)$ (which vanishes identically whenever $\tilde w = 0$), while $0 \le \tilde w^2 \le \langle (u, \tilde w), (u, \tilde w)\rangle_G$ holds whenever $R$ is a strict linearly ordered commutative ring.

2. *Dipole-regularized one-pion-exchange partial-fraction and four-order origin pole cancellation.* For all $q^2, m_\pi^2, \Lambda^2 \in R$, the cleared two-vertex monopole form-factor numerator obeys [@machleidt-holinde-elster1987]
$$
(q^2 + \Lambda^2)^2 - (q^2 + m_\pi^2)(q^2 + \Lambda^2) - (\Lambda^2 - m_\pi^2)(q^2 + m_\pi^2) = (\Lambda^2 - m_\pi^2)^2.
$$
Substituting the cleared degree-$4$ exponential jet $E_4(z) := 24 - 24z + 12z^2 - 4z^3 + z^4 \in R[z]$ into the cleared tensor and scalar combinations for $x, \eta \in R$ cancels all four low-order powers $x^0, x^1, x^2, x^3$ in the tensor numerator and both $x^0$ and $x^2$ in the scalar numerator:
$$
2(x^2 + 3x + 3)E_4(x) - 2(\eta^2 x^2 + 3\eta x + 3)E_4(\eta x) - (\eta^2 - 1)(\eta x^3 + x^2)E_4(\eta x) = 6(\eta^2 - 1)^2 x^4 + (-6\eta^5 + 8\eta^3 - 2)x^5 + (\eta^6 - 3\eta^4 + 2)x^6 - (\eta^2 - 1)\eta^5 x^7,
$$
$$
2\eta\bigl(E_4(x) - E_4(\eta x)\bigr) - (\eta^2 - 1)x\,E_4(\eta x) = 24(\eta - 1)^2 x - 4\eta(\eta - 1)^2(\eta + 2)x^3 + 2\eta(\eta^2 - 1)^2 x^4 - (\eta^2 - 1)\eta^4 x^5.
$$
Over a strict linearly ordered commutative ring with $\bar\lambda_p > 0$, $r_{\mathrm{core}} = 2\bar\lambda_p$, $r_p = 4\bar\lambda_p$, $\bar\lambda_p m_p = \hbar c$, and $r_p^2 \Lambda_D^2 = 12(\hbar c)^2$, one has $2 r_{\mathrm{core}} = r_p$, $r_{\mathrm{core}} < r_p$, and $r_p^2(4\Lambda_D^2 - 3 m_p^2) = 0$.

3. *Manifestly symmetric discrete Sturm--Liouville and geometric Reeb $q$-grid coupled operator.* For any $M \in \mathbb{N}$, interval-conductance sequence $c \colon \mathbb{N} \to R$, and grid sequences $u, v \colon \mathbb{N} \to R$, the divergence-form second difference $(\mathcal{L}_c v)_{k+1} := c_k(v_{k+1} - v_k) - c_{k+1}(v_{k+2} - v_{k+1})$ satisfies the discrete Green identity
$$
\sum_{k=0}^{M-1} u_{k+1}(\mathcal{L}_c v)_{k+1} + u_{M+1} c_M (v_{M+1} - v_M) - u_0 c_0 (v_1 - v_0) = \sum_{k=0}^{M} c_k (u_{k+1} - u_k)(v_{k+1} - v_k).
$$
When $u_0 = u_{M+1} = v_0 = v_{M+1} = 0$, $\mathcal{L}_c$ is symmetric ($\sum_{k=0}^{M-1} u_{k+1}(\mathcal{L}_c v)_{k+1} = \sum_{k=0}^{M-1} (\mathcal{L}_c u)_{k+1} v_{k+1}$), nonnegative whenever $c_k \ge 0$ in a strict ordered ring, clears geometric Reeb step lengths $(h_0 q^k)(c_0 q_{\mathrm{inv}}^k) = h_0 c_0$ whenever $q \cdot q_{\mathrm{inv}} = 1$ (whereas an unweighted two-node non-uniform difference carries skew-symmetric defect $(c_0 - c_1)(u_1 v_2 - u_2 v_1)$), and induces an identically symmetric coupled $G = \mathrm{diag}(8, 1)$ bilinear form across any dual-cell weight sequence $w_{\mathrm{cell}} \colon \mathbb{N} \to R$ and site potentials $(v_{C,k}, v_{\mathrm{cent},k}, v_{T,k})$.

4. *Hall--Post $K_3$ three-body translation-invariant kinetic decomposition and $\mathrm{SU}(4)$ channel bounds.* For all three-dimensional momentum vectors $\mathbf{p}_a = (p_{a,x}, p_{a,y}, p_{a,z}) \in R^3$ ($a \in \{1, 2, 3\}$), subtracting the total momentum norm squared leaves the symmetric sum of pairwise relative squares [@hall-post1967]:
$$
3\bigl(\lVert\mathbf{p}_1\rVert^2 + \lVert\mathbf{p}_2\rVert^2 + \lVert\mathbf{p}_3\rVert^2\bigr) - \lVert\mathbf{p}_1 + \mathbf{p}_2 + \mathbf{p}_3\rVert^2 = \lVert\mathbf{p}_1 - \mathbf{p}_2\rVert^2 + \lVert\mathbf{p}_2 - \mathbf{p}_3\rVert^2 + \lVert\mathbf{p}_3 - \mathbf{p}_1\rVert^2,
$$
with orthogonal Jacobi identity $6(p_1^2 + p_2^2 + p_3^2) = 2(p_1 + p_2 + p_3)^2 + 3(p_1 - p_2)^2 + (2p_3 - p_1 - p_2)^2$. Over a strict linearly ordered commutative ring, whenever $3 E_3 = 2(t_{12} + t_{23} + t_{31}) + 3(v_{12} + v_{23} + v_{31})$ and $E_{\mathrm{pair}}^{\min} \le 2 t_{ij} + 3 v_{ij}$ for each pair $(ij) \in \{(12), (23), (31)\}$, one has $E_{\mathrm{pair}}^{\min} \le E_3$; under equal $(1 : 1)$ spin-triplet and spin-singlet pair decomposition $2 E_3 = \sum_{i < j}(h_{ij}^{\mathrm{trip}} + h_{ij}^{\mathrm{sing}})$ with $E_{\mathrm{trip}}^{\min} \le h_{ij}^{\mathrm{trip}}$ and $E_{\mathrm{sing}}^{\min} \le h_{ij}^{\mathrm{sing}}$, one has $3(E_{\mathrm{trip}}^{\min} + E_{\mathrm{sing}}^{\min}) \le 2 E_3$; and whenever strong three-body binding is charge-symmetric ($B_{\mathrm{strong}}({}^3\mathrm{He}) = B_{\mathrm{strong}}({}^3\mathrm{H})$), $B({}^3\mathrm{H}) - \bigl(B_{\mathrm{strong}}({}^3\mathrm{He}) - E_C({}^3\mathrm{He})\bigr) = E_C({}^3\mathrm{He})$.
