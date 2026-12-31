Instantiating [the generic $(r_V, N_g)$ Caswell--Jones and Banks--Zaks hierarchy theorem](#meqou-standard-model:thm:generic-qou-asymptotic-freedom-banks-zaks-hierarchy) across color ranks $r_V \in \{2, 3, 5, 7\}$ at the :refterm[proton]{#meqou-standard-model:categorical-proton}-pinned :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0 \approx 1.10997858275$ via dual $130$-dps FLINT/`arb` and `mpmath` arithmetic (reported to $90$ decimal places, maximum dual-engine discrepancy $5.66 \times 10^{-142}$, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0` \cite{gross-wilczek1973,politzer1973,caswell1974,jones1974,codata2022,pdg2024}) maps the two-loop confinement versus conformal phase diagram and quantifies the $\mathrm{SU}(7)_{\mathrm{dark}}$ confinement-scale census:

1. *Complete two-loop $(r_V, N_g)$ phase diagram across $r_V \in \{2, 3, 5, 7\}$.* Combining Items 1 and 2 separates confining theories ($b_0 > 0, b_1 > 0$), two-loop Banks--Zaks conformal windows ($b_0 > 0, b_1 < 0$), and Landau-pole / IR-free sectors ($b_0 \le 0$):

| Gauge :refterm[group]{#group} $\mathrm{SU}(r_V)$ | Confining $N_g$ ($b_0 > 0, b_1 > 0$) | Banks--Zaks $N_g$ ($b_0 > 0, b_1 < 0$) | Landau-pole onset | Benchmark exact $(b_0, b_1)$ |
|:---|:---|:---|---:|:---|
| $\mathrm{SU}(2)$ ($r_V = 2$) | $0 \le N_g \le 2$ ($3$ theories) | $3 \le N_g \le 5$ ($3$ theories) | $N_g \ge 6$ | $(22/3,\, 136/3)$ at $N_g = 0$ |
| $\mathrm{SU}(3)$ ($r_V = 3$) | $0 \le N_g \le 4$ ($5$ theories) | $5 \le N_g \le 8$ ($4$ theories) | $N_g \ge 9$ | $(7,\, 26)$ at $N_g = 3$ (SM); $\alpha_* \approx 0.0416105$ at $N_g = 8$ |
| $\mathrm{SU}(5)$ ($r_V = 5$) | $0 \le N_g \le 6$ ($7$ theories) | $7 \le N_g \le 13$ ($7$ theories) | $N_g \ge 14$ | $(55/3,\, 850/3)$ at $N_g = 0$ |
| $\mathrm{SU}(7)$ ($r_V = 7$) | $0 \le N_g \le 9$ ($10$ theories) | $10 \le N_g \le 19$ ($10$ theories) | $N_g \ge 20$ | $(77/3,\, 1666/3)$ at $N_g = 0$; $(41/3,\, 250/21)$ at $N_g = 9$ |

   For Standard Model $(3, 3)$, the two-loop logarithmic hierarchy spans $\log_{10}(M_{\mathrm{UV}} / \Lambda_{\mathrm{2L}}) \approx 16.94374$, whereas by Item 3 every confining $\mathrm{SU}(7)$ theory ($0 \le N_g \le 9$) satisfies $b_0 \ge 41/3 > 7$ and therefore confines at $\Lambda_{\mathrm{2L}} \ge 1.072 \times 10^7\;\mathrm{GeV}$ at unified $\alpha_{\mathrm{GUT}}^{-1} \approx 44.7638$ ($5.363 \times 10^{11}\;\mathrm{GeV}$ for pure-glue $N_g = 0$, $7.042 \times 10^{10}\;\mathrm{GeV}$ for $N_g = 3$).

2. *Non-fitted $\mathrm{SU}(7)_{\mathrm{dark}}$ UV-coupling census (`selected = "none"`).* Evaluating five preregistered UV coupling anchors at $M_{\mathrm{GUT}}$ without selecting or fitting any dark coupling exposes the exact exponential sensitivity to $\alpha_{\mathrm{UV}}^{-1}$:

| Arm | Non-fitted UV anchor $\alpha_{\mathrm{UV}}^{-1}$ | One-loop $\Lambda_{\mathrm{1L}}$ ($\mathrm{GeV}$) | Exact two-loop $\Lambda_{\mathrm{2L}}$ ($\mathrm{GeV}$) | $\log_{10}(M_{\mathrm{UV}} / \Lambda_{\mathrm{2L}})$ |
|:---|---:|---:|---:|---:|
| Arm 1 ($\alpha_{\mathrm{GUT}}^{-1}$) | $44.7638$ | $1.437 \times 10^{11}$ | $5.363 \times 10^{11}$ | $4.1870$ |
| Arm 2 ($\hbar_{q_0}^{-2}$) | $101.8622$ | $1.222 \times 10^{5}$ | $6.392 \times 10^{5}$ | $10.1108$ |
| Arm 3 ($S_{\mathrm{cell},4}^{-1}$) | $113.0648$ | $7.869 \times 10^{3}$ | $4.299 \times 10^{4}$ | $11.2830$ |
| Arm 4 ($\alpha_0^{-1}$) | $137.0360$ | $22.255$ | $131.715$ | $13.7968$ |
| Arm 5 ($\tfrac{11}{3}\alpha_{\mathrm{GUT}}^{-1}$) | $164.1341$ | $0.02928$ | $0.1868$ | $16.6451$ |

   Matching a $1\;\mathrm{GeV}$ or $5\;\mathrm{GeV}$ dark confinement scale at one loop requires $\alpha_{\mathrm{UV}}^{-1} \approx 149.710$ or $143.135$, respectively—between Arm 4 and Arm 5, with no coupling selected (`selected = "none"`).

3. *Open UV-coupling selection and remaining $2.611\times$ geometric dilation factor.* While Stage-1 dimensional transmutation generates roughly $16.5$ decades exponentially without fine-tuning and $S_{\mathrm{cell},4}^{-1}$ supplies another $2.05$ decades, neither the dark UV coupling normalization nor the remaining $\bar{R}_{\mathrm{UV}} S_{\mathrm{cell},4} \approx 2.61104$ geometric dilation factor is yet derived from first principles (`fake_retirements = 0`), leaving both the dark-sector confinement scale and Newton's constant honestly open alongside [the beyond-Standard-Model Koszul comparison](#rem:photon-twisted-koszul-and-generic-bsm-comparison).
