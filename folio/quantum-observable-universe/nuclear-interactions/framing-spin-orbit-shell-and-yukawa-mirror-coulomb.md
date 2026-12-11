Let $R$ be a strict linearly ordered commutative ring, let $q \in R^\times$ be an invertible :refterm[aether deformation parameter]{#aether-parameter} ([aether deformation parameter](#def:aether-parameter)) with balanced skein step $\hbar_q := q - q^{-1} \in R$ and quantum-two scalar $[2]_q := q + q^{-1} \in R$, and let $\mathfrak{m}_N, \mathfrak{m}_\pi, \bar\lambda_\pi, a, d, \mu, \hbar_c, \eta_{\mathrm{TD}} \in R$ satisfy the division-free framing Thomas--Dirac spin--orbit relation $2\,\mathfrak{m}_N^2\,\bar\lambda_\pi^2\,\eta_{\mathrm{TD}} = \hbar_q^2\,\hbar_c^2$, the pion Compton identity $\mathfrak{m}_\pi\,\bar\lambda_\pi = \hbar_c$, the two-strand Yukawa range law $2a = \bar\lambda_\pi$ with $\mu\,a = 1$, and the [packed-site spacing](#conj:site-packed-charge) $2d = 3\bar\lambda_\pi$:

1. *Cleared Landé spin--orbit doublet splitting, multiplet trace cancellation, and framing Thomas--Dirac scale.* The skein scalars satisfy $[2]_q^2 - \hbar_q^2 = 4$. For every harmonic-oscillator shell $N \in \mathbb{N}$ and orbital angular momentum $\ell \ge 1$ ([Jones--Wenzl ribbon spin--orbit shape](#prop:framing-spin-orbit-belt-scale)) [@wenzl1988; @reshetikhin-turaev1990], the spin-$\tfrac{1}{2}$ Landé expectation $\langle \boldsymbol{\ell}\cdot\mathbf{s}\rangle = \tfrac{1}{2}\bigl(j(j + 1) - \ell(\ell + 1) - \tfrac{3}{4}\bigr)$ cleared by $4$ takes values
$$
L_4(N, \ell, +) = 2\ell \quad \bigl(j_+ = \ell + \tfrac{1}{2},\; g_+ = 2\ell + 2\bigr),
\qquad
L_4(N, \ell, -) = -2(\ell + 1) \quad \bigl(j_- = \ell - \tfrac{1}{2},\; g_- = 2\ell\bigr),
$$
with $L_4(N, 0, +) = 0$ on $s_{1/2}$, parameter-free doublet splitting $L_4(N, \ell, +) - L_4(N, \ell, -) = 2(2\ell + 1)$, and vanishing degeneracy-weighted trace across the full $g_+ + g_- = 2(2\ell + 1)$ multiplet [@mayer1949; @haxel-jensen-suess1949]:
$$
g_+\,L_4(N, \ell, +) + g_-\,L_4(N, \ell, -) = 0.
$$
Setting $E_{\mathrm{TD}} := \mathfrak{m}_N\,\eta_{\mathrm{TD}} \in R$ satisfies $2\,\mathfrak{m}_N\,\bar\lambda_\pi^2\,E_{\mathrm{TD}} = \hbar_q^2\,\hbar_c^2$ and $2\,\mathfrak{m}_N^2\,\bar\lambda_\pi^2\,\eta_{\mathrm{TD}} = \hbar_q^2\,\mathfrak{m}_\pi^2\,\bar\lambda_\pi^2$.

2. *Universal closed-shell zero drift, intruder closure peaks, and seven-closure linear distance decay.* For every harmonic-oscillator principal quantum number $N \in \mathbb{N}$, summing $g(s)\,L_4(s)$ across all subshells $s$ of oscillator shell $N$ vanishes identically in $R$. Along the $30$-subshell Mayer--Jensen energy ladder (`cum` $\le 184$), the sequential fermion-filling accumulator $\Sigma_{\mathrm{SO},4}(n) := \sum_{i = 1}^{n} L_{4,i} \in \mathbb{Z}$ vanishes on closed harmonic-oscillator shells,
$$
\bigl(\Sigma_{\mathrm{SO},4}(0), \Sigma_{\mathrm{SO},4}(2), \Sigma_{\mathrm{SO},4}(8), \Sigma_{\mathrm{SO},4}(20), \Sigma_{\mathrm{SO},4}(40), \Sigma_{\mathrm{SO},4}(70)\bigr) = (0, 0, 0, 0, 0, 0),
$$
and evaluates across the canonical magic occupancies $(2, 8, 20, 28, 50, 82, 126, 184)$ to $(0, 0, 0, 48, 80, 120, 168, 224)$ ($= 4\ell(\ell + 1)$ for $\ell \in \{3, 4, 5, 6, 7\}$). Moreover, for every $(\omega, C, D) \in R^3$ in the open hexagonal zero-false-positive seven-gap chamber and every magic cut index $k \in \{0, 2, 5, 6, 10, 15, 21\}$ (occupancies $2, 8, 20, 28, 50, 82, 126$) [@strutinsky1967], the step gap $\Delta_k > 0$ makes the Fermi-referenced closure potential $\Phi_k(P, \delta) := P - \delta\cdot\Delta_k$ strictly decreasing in distance $\delta \in \mathbb{N}$ ($\Phi_k(P, \delta + 1) < \Phi_k(P, \delta)$).

3. *Charge-symmetric mirror placement and single-Yukawa surface-diffuseness screening.* For arbitrary strong-part, Coulomb, and single-species shared-well shell maps $S, E_C, \varepsilon_{\mathrm{sh}} \colon \mathbb{N} \times \mathbb{N} \to R$, defining [charge-symmetric mirror-placed](#conj:strong-charge-symmetric) total binding by $B_{\mathrm{mir}}(Z, N) := S\bigl(\min(Z, N), \max(Z, N)\bigr) - E_C(Z, Z + N) - \bigl(\varepsilon_{\mathrm{sh}}(Z + N, Z) + \varepsilon_{\mathrm{sh}}(Z + N, N)\bigr)$ cancels both strong and shell contributions identically in every mirror pair [@nolen-schiffer1969]:
$$
B_{\mathrm{mir}}(Z, N) - B_{\mathrm{mir}}(N, Z) = E_C(N, Z + N) - E_C(Z, Z + N).
$$
Furthermore, the two-strand range and site-spacing relations force $\mu\,\bar\lambda_\pi = 2$ and the integer nearest-neighbour screening product $\mu\,d = 3$, and for every $e_{\mu r}, u \in R$ with $0 < e_{\mu r} < 1$ and $0 < u$, the single-Yukawa convolution numerator $F_{\mathrm{Y1}}(e_{\mu r}) := 1 - e_{\mu r}$ and cleared double-Yukawa numerator $F_{\mathrm{YY},2}(e_{\mu r}, u) := 2(1 - e_{\mu r}) - u\,e_{\mu r}$ satisfy
$$
F_{\mathrm{YY},2}(e_{\mu r}, u) < 2\,F_{\mathrm{Y1}}(e_{\mu r}) < 2.
$$
