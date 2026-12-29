Let $R$ be a commutative ring carrying [the aether deformation parameter](#meqou-foundations:def:aether-parameter), [two-stage chiral Weinberg threshold evolution](#thm:two-stage-weinberg-chiral-threshold-rg), [cleared one-loop electroweak beta coefficients](#thm:weinberg-rg-and-strange-meson-channel), [nearest-neighbor complex skew-Cayley $\mathrm{SU}(3)$ unitarity](#thm:nearest-neighbor-complex-cayley-su3), and [the Plancherel Higgs quartic potential](#thm:higgs-plancherel-and-spectral-quartic) $\mathcal{L}_{\mathrm{H}} \supset +\mu_{\mathrm{H}}^2 (H^\dagger H) - \lambda_{\mathrm{H}}(H^\dagger H)^2$ ($m_H^2 = 2 \lambda_{\mathrm{H}} v^2$, $\lambda_{\mathrm{AKLR}} = 4 \lambda_{\mathrm{H}}$).

1. (Dimension-five Weinberg-operator anomalous dimension, positivity, and $\mathrm{SU}(2)_L$ elimination.) *For gauge, Higgs-quartic, and third-generation Yukawa squares $g_1^2, g_2^2, g_3^2, \lambda_{\mathrm{H}}, y_t^2, y_b^2, y_\tau^2 \in R$, define the flavor-universal one-loop dimension-five Weinberg coefficient $\alpha_\kappa = -3 g_2^2 + 4 \lambda_{\mathrm{H}} + 6 y_t^2 + 6 y_b^2 + 2 y_\tau^2$ [@babu-leung-pantaleone1993; @antusch-drees-kersten-lindner-ratz2001], the $(3,3)$ Majorana coefficient $\gamma_{\kappa,3} = \alpha_\kappa - 3 y_\tau^2 = -3 g_2^2 + 4 \lambda_{\mathrm{H}} + 6 y_t^2 + 6 y_b^2 - y_\tau^2$, and the cleared-$20$ top-Yukawa anomalous dimension $\Gamma_{20,t} = 90 y_t^2 - 160 g_3^2 - 45 g_2^2 - 17 g_1^2$. Over $R$, multiplying $\alpha_\kappa$ and $\gamma_{\kappa,3}$ by $15$ eliminates both $y_t^2$ and the $\mathrm{SU}(2)_L$ gauge term $-3 g_2^2$ identically:*
   $$
     15\,\alpha_\kappa = \Gamma_{20,t} + 160 g_3^2 + 17 g_1^2 + 60 \lambda_{\mathrm{H}} + 90 y_b^2 + 30 y_\tau^2,
     \qquad
     15\,\gamma_{\kappa,3} = \Gamma_{20,t} + 160 g_3^2 + 17 g_1^2 + 60 \lambda_{\mathrm{H}} + 90 y_b^2 - 15 y_\tau^2.
   $$
   *Whenever $R$ is a strict ordered commutative ring, $3 g_2^2 < 4 \lambda_{\mathrm{H}} + 6 y_t^2$, $0 \le y_b^2$, and $0 \le y_\tau^2$ imply $0 < \alpha_\kappa$, while $3 g_2^2 + y_\tau^2 < 4 \lambda_{\mathrm{H}} + 6 y_t^2$ and $0 \le y_b^2$ imply $0 < \gamma_{\kappa,3}$.*

2. (Higgs-wavefunction cancellation in two-way Left--Right and Pati--Salam seesaw transport.) *For $y_c^2 \in R$, define the cleared-$4$ tau-Yukawa anomalous dimension $\Gamma_{4,\tau} = 12 y_t^2 + 12 y_b^2 + 10 y_\tau^2 - 9 g_2^2 - 9 g_1^2$ and the cleared-$20$ charm-Yukawa anomalous dimension $\Gamma_{20,c} = 60 y_t^2 + 60 y_b^2 + 90 y_c^2 + 20 y_\tau^2 - 160 g_3^2 - 45 g_2^2 - 17 g_1^2$. Combining upward Dirac Yukawa running with downward $\kappa_3$ running cancels $y_t^2$ and $y_b^2$ identically over $R$:*
   $$
     2\,\Gamma_{4,\tau} - 4\,\gamma_{\kappa,3} = 24 y_\tau^2 - 16 \lambda_{\mathrm{H}} - 6 g_2^2 - 18 g_1^2,
     \qquad
     2\,\Gamma_{20,c} - 20\,\gamma_{\kappa,3} = 180 y_c^2 + 60 y_\tau^2 - 320 g_3^2 - 80 \lambda_{\mathrm{H}} - 30 g_2^2 - 34 g_1^2.
   $$

3. (Generalized and leading-order Weinberg--Dashen chiral quark-mass extraction.) *For $B, m_u, m_d, m_s, \Delta_{\mathrm{EM}}, \varepsilon_{\mathrm{EM}} \in R$, put $M_{\pi^0}^2 = B(m_u + m_d)$, $M_{\pi^+}^2 = B(m_u + m_d) + \Delta_{\mathrm{EM}}$, $M_{K^+}^2 = B(m_u + m_s) + \varepsilon_{\mathrm{EM}}\Delta_{\mathrm{EM}}$, and $M_{K^0}^2 = B(m_d + m_s)$ [@dashen1969; @weinberg1977-quark-masses; @gasser-leutwyler1982]. Over $R$, $\Delta_{\mathrm{EM}} = M_{\pi^+}^2 - M_{\pi^0}^2$ cancels identically in the linear combinations*
   $$
     \begin{aligned}
       M_{K^+}^2 - M_{K^0}^2 + (1 + \varepsilon_{\mathrm{EM}}) M_{\pi^0}^2 - \varepsilon_{\mathrm{EM}} M_{\pi^+}^2 &= 2 B m_u, \\
       M_{K^0}^2 - M_{K^+}^2 + (1 - \varepsilon_{\mathrm{EM}}) M_{\pi^0}^2 + \varepsilon_{\mathrm{EM}} M_{\pi^+}^2 &= 2 B m_d, \\
       M_{K^0}^2 + M_{K^+}^2 + (\varepsilon_{\mathrm{EM}} - 1) M_{\pi^0}^2 - \varepsilon_{\mathrm{EM}} M_{\pi^+}^2 &= 2 B m_s,
     \end{aligned}
   $$
   *which at $\varepsilon_{\mathrm{EM}} = 1$ reduce to $M_{K^+}^2 - M_{K^0}^2 + 2 M_{\pi^0}^2 - M_{\pi^+}^2 = 2 B m_u$, $M_{K^0}^2 - M_{K^+}^2 + M_{\pi^+}^2 = 2 B m_d$, $M_{K^0}^2 + M_{K^+}^2 - M_{\pi^+}^2 = 2 B m_s$, and $M_{K^+}^2 - M_{\pi^+}^2 = B(m_s - m_d)$.*

4. (Cleared Kaplan--Manohar chiral ellipse factorizations and strict exclusion of $m_u = 0$.) *For $Q_{\mathrm{KM}}^2, S, m_u, m_d, m_s \in R$, the cleared Kaplan--Manohar chiral ellipse [@kaplan-manohar1986] obeys the exact quadratic identity*
   $$
     4 Q_{\mathrm{KM}}^2 (m_d^2 - m_u^2) - \bigl(4 m_s^2 - (m_u + m_d)^2\bigr)
     = -\Bigl((4 Q_{\mathrm{KM}}^2 - 1) m_u^2 - 2 m_u m_d + \bigl(4 m_s^2 - (4 Q_{\mathrm{KM}}^2 + 1) m_d^2\bigr)\Bigr),
   $$
   *and whenever $2 m_s = S(m_u + m_d)$, factors linearly as $(m_u + m_d)\bigl((4 Q_{\mathrm{KM}}^2 - S^2 + 1) m_d - (4 Q_{\mathrm{KM}}^2 + S^2 - 1) m_u\bigr)$. Over a strict ordered commutative ring $R$, any solution of $4 Q_{\mathrm{KM}}^2 (m_d^2 - m_u^2) = 4 m_s^2 - (m_u + m_d)^2$ with $0 \le m_u$, $0 < m_d$, $0 < Q_{\mathrm{KM}}^2$, $m_u + m_d < 2 m_s$, and $4 m_s^2 < (4 Q_{\mathrm{KM}}^2 + 1) m_d^2$ satisfies $m_u \neq 0$ and $0 < m_u < m_d$; if $(4 Q_{\mathrm{KM}}^2 + S^2 - 1) m_u = (4 Q_{\mathrm{KM}}^2 - S^2 + 1) m_d$ with $2 m_s = S(m_u + m_d)$, $0 < m_d$, $1 < S^2 < 4 Q_{\mathrm{KM}}^2 + 1$, and $2 \le S$, then $0 < m_u < m_d < m_s$.*

5. (Cleared skew-Cayley $\mathrm{SU}(3)$ CKM unitarity, $\bar{\theta}_{\mathrm{tree}} = 0$, and $V_{ub}$ / Bring $\mathbb{Z}_5$ holonomy polynomial.) *Over the complex-pair ring $R \times R$, for arbitrary nearest-neighbor skew-Cayley numerators $N_u = N(w_{12}, w_{23})$ and $N_d = N(z_{12}, z_{23})$ with $D_u = 1 + |w_{12}|^2 + |w_{23}|^2$ and $D_d = 1 + |z_{12}|^2 + |z_{23}|^2$, the cleared CKM operator $V_c = N_u^\dagger N_d$ satisfies $V_c^\dagger V_c = (D_u^2 D_d^2) I_3$, $V_c V_c^\dagger = (D_u^2 D_d^2) I_3$, $\operatorname{Re}\det V_c = D_u^3 D_d^3$, and $\operatorname{Im}\det V_c = 0$. Specializing to $w_{12} = (0, a_u)$, $w_{23} = (c_u c_\varphi, -c_u s_\varphi)$, $z_{12} = (a_d, 0)$, and $z_{23} = (c_d, 0)$ yields for $V_{ub,c} = (V_c)_{0,2}$:*
   $$
     \begin{aligned}
       \operatorname{Re} V_{ub,c} &= 2 a_d c_d \bigl(1 - a_u^2 + c_u^2(c_\varphi^2 + s_\varphi^2)\bigr) + 2 a_u c_u s_\varphi (1 + a_d^2 - c_d^2), \\
       \operatorname{Im} V_{ub,c} &= -4 a_u c_d + 2 a_u c_u c_\varphi (1 + a_d^2 - c_d^2),
     \end{aligned}
   $$
   *evaluating at orthogonal $2$--$3$ holonomy $(c_\varphi, s_\varphi) = (0, 1)$ to $\operatorname{Im} V_{ub,c} = -4 a_u c_d$, and under Bring $\mathbb{Z}_5$ pentagon holonomy [@edge1978] ($4 c_\varphi^2 + 2 c_\varphi - 1 = 0$ and $c_\varphi^2 + s_\varphi^2 = 1$) to $4 s_\varphi^2 = 3 + 2 c_\varphi$ with $\operatorname{Re} V_{ub,c} = 2 a_d c_d (1 - a_u^2 + c_u^2) + 2 a_u c_u s_\varphi (1 + a_d^2 - c_d^2)$.*
