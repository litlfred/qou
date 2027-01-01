The archimedean realization ([archimedean quantum universe](#meqou-foundations:ex:c-quantum-universe) equipped with a Frobenius [invariant integral](#meqou-foundations:def:quantum-universe) on $A$) assigns mass values to knot configurations. The :refterm[quantum Planck constant]{#meqou-foundations:quantum-planck-constant} evaluates to

$$
  \hbar_q(p) = 1 - q(p)^{-1}.
$$

At $q_0 \approx 1.10998$:

$$
  \hbar_{q_0} \approx 0.09908,
  \qquad
  \hbar_{q_0}^{-2} \approx 101.86.
$$

Evaluating over $\mathbb{C}[z]$ at the proton-pinned :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $z = q_0$ gives the dimensionless charged-lepton mass ratios:

| **Particle** | **Three-strand closure** | $\mathrm{Vol}(K)$ | $\mathfrak{m}/m_e$ |
|---|---|---|---|
| :refterm[Electron]{#meqou-standard-model:electron-knot} | Hopf link $2^2_1 = T(2,2)$, closure of $\sigma_0\sigma_1\sigma_0 \in B_3$ | $0$ (torus link) | $1$ (calibration unit) |
| Muon | Solomon link $4^2_1 = T(2,4)$, closure of $\sigma_0^4\sigma_1^{-1} \in B_3$ ($4_1$ period coupling, the Higgs mass mechanism) | $0$ (coupling $\mathrm{Vol}(4_1) \approx 2.0299$) | $\mathrm{Vol}(4_1)/\hbar_{q_0}^2 \approx 206.7683$ ($+211.21\;\mathrm{ppb}$) |
| Tau | Torus link $6^2_1 = T(2,6)$, closure of $\sigma_0^6\sigma_1^{-1} \in B_3$ | $0$ (torus link) | $\approx 3477.4423$ ([derived post-$\tau$ $\operatorname{tr}_R$ Koide $Q = 2/3$ resolvent](#meqou-standard-model:prop:koide-fibre-generation-weight)) |

The electron row fixes the dimensional unit (the first calibration input). At the active proton-pinned parameter $q_0^{(p)}$ (solved from $m_p/m_e$), the muon row evaluates the figure-eight period coupling of the Higgs mass mechanism (Higgs knot coupling) as a $+211.21\;\mathrm{ppb}$ forward prediction, while the ideal-layer muon-ratio pin ([three-calibration discipline](#meqou-standard-model:def:three-calibration-discipline)) remains on hold pending rederivation from the $T(2,4)$ carrier; the tau row is derived via the [canonical post-$\tau$ module trace $\operatorname{tr}_R$](#meqou-standard-model:prop:koide-fibre-generation-weight) on inter-generation endomorphisms ($Q = n^2/(3(n^2-2)) = 2/3$ from proved $\dim\tau(V) = 2$, $+61.06\;\mathrm{ppm}$ vs CODATA \cite{codata2022}, vs.\ the pre-$\tau$ KMS single-triplet curve $Q_{\mathrm{piv}}(q) = 1/(3\,\operatorname{Tr}(\rho_K^2))$). Under the pair Skein formula alone, the :refterm[proton]{#meqou-standard-model:categorical-proton} and :refterm[neutron]{#meqou-standard-model:categorical-neutron} masses are an invertible function of two dressed quark masses ([nucleon masses under the pair Skein formula](#meqou-standard-model:prop:terminal-resolution)), so tabulating pair-Skein quark fits against CODATA would test nothing.

The fibre functor $\tau$ maps the categorical Frobenius form to the Tanaka–Webster inner product. Specializing $z \mapsto q_0$ recovers the numerical values while preserving the algebraic structure.
