Let $R$ be a commutative ring with invertible :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q \in R^\times$ ([aether deformation parameter](#meqou-foundations:def:aether-parameter)) and Hecke skein step $h := q - q^{-1} \in R$:

1. *Charged-lepton $g \in \{1, 2, 3\}$ Bring--Adams cutoff and $-1$ fermion--boson Seifert genus shift.* For every $g \ge 1$, the Markov-stabilised three-strand charged-:refterm[lepton]{#lepton} words $\beta_g^{\pm} := \sigma_0^{2g}\sigma_1^{\pm 1} \in B_3$ ([lepton](#def:lepton)) have crossing length $L(g) = 2g + 1$, two boundary cycles, and canonical braid-projection Seifert ribbon genus $g_{\mathrm{rib}}(\beta_g^{\pm}) = g - 1$ \cite{murasugi1996}. Strict sub-saturation $g_{\mathrm{rib}}(\beta_g^{\pm}) < g(\Sigma_4) = 4$ holds over all $g \ge 1$ if and only if $g \in \{1, 2, 3, 4\}$ ($L(g) \in \{3, 5, 7, 9\}$). Under the Chebyshev--Adams trace polynomials $V_0(x) = 2$, $V_1(x) = x$, $V_{n+2}(x) = x V_{n+1}(x) - V_n(x)$ satisfying $V_n(q + q^{-1}) = q^n + q^{-n}$ and $V_a(V_b(x)) = V_{ab}(x)$ over $R$, the composite cabling $V_9 = V_3 \circ V_3$ at $L(4) = 9 = 3 \times 3$ leaves

$$
  \bigl(g_{\mathrm{rib}}(\beta_g^{\pm}) < 4 \;\wedge\; \neg\,\mathrm{IsAdamsCablingComposite}_R(2g + 1)\bigr)
  \;\Longleftrightarrow\;
  g \in \{1, 2, 3\}
$$

over any strict linearly ordered ring $R$, shifting matter ribbon genera $\{0, 1, 2\}$ by $-1$ relative to the positive-genus [electroweak--Higgs torus-link triplet](#ident:electroweak-higgs-torus-link-triplet) $\{T(2, 4), T(2, 6), T(2, 8)\}$ ($g_{\mathrm{rib}} \in \{1, 2, 3\}$, $\sum g_{\mathrm{rib}} = 6 = -\chi(\Sigma_4)$).

2. *Bar-parity separation of $T(2, 8)$ and two-row Plancherel permutation ordering.* Under the bar involution $\overline{q} = q^{-1}$, $\overline{\sigma} = \sigma^{-1}$ on two-strand channel pairs, every even carrier $\sigma^{2n}$ splits into a bar-even scalar part $\sigma^{2n} + \sigma^{-2n} = q^{2n} + q^{-2n} \in A_+$ and a bar-odd vector part $\sigma^{2n} - \sigma^{-2n} \in A_-$. At $2n = 8$, linear Weinberg mixing $Z = c W^3 - s B_8$ preserves $A_-$, and $A_+ \cap A_- = \{0\}$ whenever $2$ is regular in $R$, forbidding any sector identification between $Z \in A_-$ and the scalar $H_8 \in A_+$. Furthermore, over any strict linearly ordered ring $R$ with $q > 1$, both the two-row Schur--Plancherel polynomials $2 P_n(h)$ satisfying $(q + q^{-1})\cdot 2 P_n(h) = q^{2n+1} + q^{-(2n+1)}$ and the cleared two-row Ocneanu Markov traces $M_{2n}(q) := (q^2 + 1 + q^{-2})q^{2n} + q^{-2n}$ \cite{wenzl1988, geckpfeiffer2000} satisfy

$$
  0 \;<\; 1 \;<\; 2 P_1(h) \;<\; 2 P_2(h) \;<\; 2 P_3(h) \;<\; 2 P_4(h),
  \qquad
  0 \;<\; M_2(q) \;<\; M_4(q) \;<\; M_6(q) \;<\; M_8(q).
$$

Among all $3! = 6$ permutations $(c_W, c_Z, c_H)$ of $\{4, 6, 8\}$, $(4, 6, 8)$ is the unique monotone assignment; every $c_Z < c_W$ permutation forces $\sin^2\theta_W < 0$, while the swapped $(4, 8, 6)$ assignment reverses bare trace ordering, strictly lowers the scale-free Higgs squared mass that the model derives from Sirlin's on-shell relation $m_W^2 (1 - m_W^2/m_Z^2) = \pi\alpha/(\sqrt{2}\,G_\mu (1 - \Delta r))$ \cite{sirlin1980} (Lean `zh_swap_falsification_certificate`), and forces $\sin^2\theta_W^{\mathrm{swap}} > \tfrac{3}{8}$ whenever $25 h^2 \ge 1$ \cite{georgi-quinn-weinberg1974}.
