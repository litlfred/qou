Evaluating the entered supertrace counting definitions and Veltman identities of [Theorem](#thm:generic-qou-supertrace-diophantine-and-veltman) across an $80$-configuration dark-rank grid and two-loop electroweak renormalization-group flow via exact SymPy and dual $135$-dps FLINT/`arb` versus $130$-dps `mpmath` arithmetic (reported to $85$ decimal places, maximum dual-engine discrepancy $4.21 \times 10^{-128}$, no candidate selection, :refterm[proton]{#meqou-standard-model:categorical-proton}-pinned :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0 \approx 1.10997858275$ \cite{veltman1977,coleman-weinberg1973,codata2022,pdg2024}) summarizes the one-loop supertrace cancellations and their limits:

1. *Global Diophantine supertrace census across $(r_D, n_f^{\mathrm{dark}}, n_{\nu_R}, n_{\mathrm{grav}})$.* For the visible :refterm[Standard Model]{#meqou-standard-model:standard-model} alone ($28$ bosonic versus $90$ or $96$ fermionic on-shell states), $\mathrm{Str}(1)$ is strictly negative in every convention ($-68, -62, -66, -60$). Adding a dark $\mathrm{SU}(r_D)$ gauge :refterm[group]{#meqou-annexes:group} with $n_f^{\mathrm{dark}}$ fundamental Dirac :refterm[fermions]{#meqou-foundations:fermion} across $2 \le r_D \le 50$ yields exact zeros only at the isolated Diophantine pairs:

| Convention $(n_{\nu_R}, n_{\mathrm{grav}})$ | Visible $\mathrm{Str}(1)$ | Exact zeros in $2 \le r_D \le 50$ | Status of $\mathrm{SU}(7)_{\mathrm{dark}}$ ($n_f^{\mathrm{dark}} = 1$) |
|:---|---:|:---|:---|
| $(1, 0)$ (with $\nu_R$, no graviton) | $-68$ | $(r_D, n_f^{\mathrm{dark}}) \in \{(7, 1),\, (35, 17)\}$ | Exact $\mathrm{Str}(1) = 0$ ($96 \leftrightarrow 96$, $28 \leftrightarrow 28$ swap; only solution for $r_D < 35$) |
| $(1, 2)$ (with $\nu_R$ and graviton) | $-66$ | None in all of $\mathbb{Z} \times \mathbb{Z}$ (parity mod $4$) | $\mathrm{Str}(1) = +2$ ($126$ bosonic vs.\ $124$ fermionic) |
| $(0, 0)$ (no $\nu_R$, no graviton) | $-62$ | $(8, 2),\, (16, 7)$ | $\mathrm{Str}(1) = +6$ |
| $(0, 2)$ (no $\nu_R$, with graviton) | $-60$ | $(31, 15)$ | $\mathrm{Str}(1) = +8$ |

2. *Electroweak and two-loop RG Veltman quadratic-divergence profile.* Comparing QOU-native electroweak inputs against PDG 2024 ($M_H = 125.20\;\mathrm{GeV}$, $M_W = 80.3692\;\mathrm{GeV}$, $M_Z = 91.1876\;\mathrm{GeV}$, $m_t = 172.57\;\mathrm{GeV}$ \cite{pdg2024}) shows strict top-dominance negativity throughout the entire sub-Planckian regime:

| Observable | QOU native | PDG 2024 |
|:---|---:|---:|
| $\Delta_{\mathrm{Veltman}}(r_V = 3)$ at $m_t$ ($\mathrm{GeV}^2$) | $-246{,}496.24$ | $-246{,}638.95$ |
| Critical tree Higgs mass $M_H^{\mathrm{crit}}$ ($\mathrm{GeV}$) | $312.792$ | $312.871$ |
| $f_V(m_t)$ | $-3.43223$ | $-3.43614$ |
| $f_V(M_{\mathrm{GUT}} = 2 \times 10^{16}\;\mathrm{GeV})$ | $-0.34183$ | $-0.34792$ |
| $f_V(\bar{M}_{\mathrm{Pl}} = 2.435 \times 10^{18}\;\mathrm{GeV})$ | $-0.22451$ | $-0.23037$ |
| $f_V(M_{\mathrm{Pl}} = 1.221 \times 10^{19}\;\mathrm{GeV})$ | $-0.18787$ | $-0.19364$ |
| Two-loop zero-crossing scale $\mu_V$ ($\mathrm{GeV}$) | $8.953 \times 10^{22}$ ($3.68 \times 10^4\,\bar{M}_{\mathrm{Pl}}$) | $1.159 \times 10^{23}$ ($4.76 \times 10^4\,\bar{M}_{\mathrm{Pl}}$) |

   Increasing color rank intensifies electroweak negativity monotonically ($\Delta_{\mathrm{Veltman}} \approx -4.85 \times 10^5\;\mathrm{GeV}^2$ at $r_V = 5$ and $-7.23 \times 10^5\;\mathrm{GeV}^2$ at $r_V = 7$).

3. *Open higher-order obligations ($a_0$ and $a_2$).* Single-scale one-loop cancellations $\mathrm{Str}(1) = 0$ or $\mathrm{Str}(M^2) = 0$ leave the quartic $\mathrm{Str}(M^4)$ and higher-loop $\delta_{2L}$ terms untouched; neither the all-orders cosmological constant ($a_0$) nor the quadratic Higgs mass hierarchy ($a_2$) is retired.

4. *The dark sector is a choice.* Neither the rank $r_D$ nor the matter content $n_f^{\mathrm{dark}}$ is derived from the model. The monograph describes $\mathrm{SU}(7)_{\mathrm{dark}}$ with [one flavour](#meqou-standard-model:prose:eightfold-way-chapter-thread) on some pages and as [pure Yang--Mills](#meqou-standard-model:rem:three-calibration-inputs-context), $n_f^{\mathrm{dark}} = 0$, on others. The exact zero of item 1 needs one flavour. At $n_f^{\mathrm{dark}} = 0$ the sum is $\mathrm{Str}(1) = 2(49 - 35) = 28$ with $\nu_R$ and without graviton, and $30$ with both. Which of the two is meant is open.
