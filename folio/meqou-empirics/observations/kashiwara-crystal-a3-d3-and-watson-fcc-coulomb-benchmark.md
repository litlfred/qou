*Archimedean empirical comparison (conditional on the Watson–FCC Thomson-blob Coulomb hypothesis).* Evaluating Watson's exact triple integral [@watson1939-triple; @cserti2000] at the complex-multiplication modulus $k_3 = (\sqrt{3} - 1)/(2\sqrt{2})$ gives
$$
  I_{\mathrm{FCC}}(\mathbf{0}) = \frac{\sqrt{3}}{\pi^2}\,[K(k_3)]^2 = 0.448220394388\dots, \qquad
  G_{\mathrm{comb}}(\mathbf{0}) = \frac{1}{4}\,I_{\mathrm{FCC}}(\mathbf{0}) = 0.112055098597\dots,
$$
with nearest-neighbour value $I_{\mathrm{FCC}}(1, 1, 0) = I_{\mathrm{FCC}}(\mathbf{0}) - \tfrac{1}{3} = 0.114887061055\dots$ and resistor-network return resistance $R_{\mathrm{nn}} = 2\bigl(G_{\mathrm{comb}}(\mathbf{0}) - G_{\mathrm{comb}}(1, 1, 0)\bigr) = \tfrac{1}{6}$ (Item 3 of [the $A_3 \cong D_3$ Kashiwara crystal and Watson FCC Coulomb proposition](#meqou-standard-model:prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb)). At the proton-anchored parameter $q_0$ (`85` decimal places, zero fitted constants), the quantum Catalan constant $G_q = \operatorname{Im}\operatorname{Li}_2^q(i) = 0.916718459\dots$ fixes the Borromean nearest-neighbour spacing $d_{\mathrm{Bor}} = 8 G_q \hbar c / m_p = 1.542352\;\mathrm{fm}$ [@codata2022] and the continuum-matched $\mathrm{FCC}$ Green's function $\tilde G_{\mathrm{FCC}}(\mathbf{r}) = (2\sqrt{2}\,\pi / d_{\mathrm{Bor}})\,I_{\mathrm{FCC}}(\mathbf{r})$ satisfying $\lim_{\lvert\mathbf{r}\rvert \to \infty} r_{\mathrm{phys}}(\mathbf{r})\,\tilde G_{\mathrm{FCC}}(\mathbf{r}) = 1$. Placing $Z$ protons on the $A$-site $D_3$ cluster [@cook-dallacasa1987] by deterministic zero-parameter Thomson electrostatic minimization weighted by the annular holonomy factor $q_0^{-2}$ yields the following comparisons against `AME2020` [@ame2020]:

| Observable / Benchmark | Continuum $1/r_{\mathrm{phys}}$ + $q_0^{-2}$ | Discrete $\tilde G_{\mathrm{FCC}}$ + $q_0^{-2}$ | Experimental Reference (`AME2020`) | Relative Residual |
|---|---:|---:|---:|---:|
| ${}^3\mathrm{He}\text{--}{}^3\mathrm{H}$ Coulomb split | `0.7578 MeV` | `0.7736 MeV` | `0.7638 MeV` | `-0.78%` (`+1.29%` discrete) |
| `d + d` mirror branch split $\Delta Q$ | `+0.7578 MeV` | `+0.7736 MeV` | `+0.7638 MeV` | `-0.78%` (`+1.29%` discrete) |
| Mirror-nuclei chain ($N = 8$, $A = 3\text{--}39$) | Ratio `1.0638` | Ratio `1.0738` | `1.0000` | `5.58%` med (`6.07%` discrete) |
| Closed-core ${}^{12}\mathrm{C}, {}^{16}\mathrm{O}, {}^{40}\mathrm{Ca}, {}^{208}\mathrm{Pb}$ | `7.43, 13.35, 69.60, 743.7 MeV` | `7.50, 13.46, 70.13, 745.2 MeV` | `7.68, 13.70, 72.00, 808.0 MeV` | `-2.3%, -1.8%, -2.6%, -7.8%` |

Compared with the bare ruled-word ratio (`0.0452 MeV`, `-94.09%`) and uniform-sphere $r_0^{\mathrm{FCC}}$ (`+0.5111 MeV`, `-33.08%`), the conditional Thomson--blob bridge closes the $A = 3$ Coulomb split and `d + d` mirror branch split below $1\%$ without a selected pion-Compton multiplier or an assumed $A^{1/3}$ radius law.
