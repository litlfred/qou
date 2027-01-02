Let $R$ be a commutative ring, and let $\lambda_{\mathrm{H}}$ be the quartic coefficient of [the Plancherel Higgs potential](#meqou-foundations:thm:plancherel-quantum-dimension-and-spectral-quartic) $\mathcal{L}_{\mathrm{H}} \supset +\mu_{\mathrm{H}}^2 (H^\dagger H) - \lambda_{\mathrm{H}}(H^\dagger H)^2$. The polynomials $\alpha_\kappa$, $\gamma_{\kappa,3}$, $\Gamma_{20,t}$, $\Gamma_{4,\tau}$ and $\Gamma_{20,c}$ below are defined as elements of $R$; reading them as one-loop anomalous dimensions of the dimension-five Weinberg operator and of the Yukawa couplings is taken from the cited computations [@babu-leung-pantaleone1993; @antusch-drees-kersten-lindner-ratz2001] and from [the cleared one-loop electroweak beta coefficients](#thm:weinberg-rg-and-strange-meson-channel), and is not derived here.

1. (Coefficient identities, positivity, and $\mathrm{SU}(2)_L$ elimination.) *For gauge, Higgs-quartic, and third-generation Yukawa squares $g_1^2, g_2^2, g_3^2, \lambda_{\mathrm{H}}, y_t^2, y_b^2, y_\tau^2 \in R$, define the flavor-universal one-loop dimension-five Weinberg coefficient $\alpha_\kappa = -3 g_2^2 + 4 \lambda_{\mathrm{H}} + 6 y_t^2 + 6 y_b^2 + 2 y_\tau^2$ [@babu-leung-pantaleone1993; @antusch-drees-kersten-lindner-ratz2001], the $(3,3)$ Majorana coefficient $\gamma_{\kappa,3} = \alpha_\kappa - 3 y_\tau^2 = -3 g_2^2 + 4 \lambda_{\mathrm{H}} + 6 y_t^2 + 6 y_b^2 - y_\tau^2$, and the cleared-$20$ top-Yukawa anomalous dimension $\Gamma_{20,t} = 90 y_t^2 - 160 g_3^2 - 45 g_2^2 - 17 g_1^2$. Over $R$, multiplying $\alpha_\kappa$ and $\gamma_{\kappa,3}$ by $15$ eliminates both $y_t^2$ and the $\mathrm{SU}(2)_L$ gauge term $-3 g_2^2$ identically:*
   $$
     15\,\alpha_\kappa = \Gamma_{20,t} + 160 g_3^2 + 17 g_1^2 + 60 \lambda_{\mathrm{H}} + 90 y_b^2 + 30 y_\tau^2,
     \qquad
     15\,\gamma_{\kappa,3} = \Gamma_{20,t} + 160 g_3^2 + 17 g_1^2 + 60 \lambda_{\mathrm{H}} + 90 y_b^2 - 15 y_\tau^2.
   $$
   *Whenever $R$ is a strict ordered commutative ring, $3 g_2^2 < 4 \lambda_{\mathrm{H}} + 6 y_t^2$, $0 \le y_b^2$, and $0 \le y_\tau^2$ imply $0 < \alpha_\kappa$, while $3 g_2^2 + y_\tau^2 < 4 \lambda_{\mathrm{H}} + 6 y_t^2$ and $0 \le y_b^2$ imply $0 < \gamma_{\kappa,3}$.*

2. (Higgs-leg cancellation.) *For $y_c^2 \in R$, define the cleared-$4$ tau-Yukawa anomalous dimension $\Gamma_{4,\tau} = 12 y_t^2 + 12 y_b^2 + 10 y_\tau^2 - 9 g_2^2 - 9 g_1^2$ and the cleared-$20$ charm-Yukawa anomalous dimension $\Gamma_{20,c} = 60 y_t^2 + 60 y_b^2 + 90 y_c^2 + 20 y_\tau^2 - 160 g_3^2 - 45 g_2^2 - 17 g_1^2$. Combining upward Dirac Yukawa running with downward $\kappa_3$ running cancels $y_t^2$ and $y_b^2$ identically over $R$:*
   $$
     2\,\Gamma_{4,\tau} - 4\,\gamma_{\kappa,3} = 24 y_\tau^2 - 16 \lambda_{\mathrm{H}} - 6 g_2^2 - 18 g_1^2,
     \qquad
     2\,\Gamma_{20,c} - 20\,\gamma_{\kappa,3} = 180 y_c^2 + 60 y_\tau^2 - 320 g_3^2 - 80 \lambda_{\mathrm{H}} - 30 g_2^2 - 34 g_1^2.
   $$
