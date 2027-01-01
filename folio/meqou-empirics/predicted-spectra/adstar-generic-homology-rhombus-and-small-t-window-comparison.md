Instantiating [the generic $A_d^*$ homology, planar rhombus, and Faà di Bruno small-$t$ window theorem](#meqou-geometry-and-mass:thm:adstar-generic-homology-rhombus-and-small-t-window) over $\mathbb{R}$ across dimensions $d \in \{2, 3, 4, 5, 6\}$ and on the $L = 4$ $A_4^*$ torus at the :refterm[proton]{#meqou-standard-model:categorical-proton}-pinned :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q_0 \approx 1.10997858275$ (with muon-pin comparison $q_0^{(\mu)} \approx 1.10997859564$) \cite{codata2022} quantifies both the dimension-$4$ lattice structure and the certified analytic contraction interval for [the electromagnetic fixed-point cubic](#prop:em-coupling-fixed-point):

1. *Dimension scan ($d = 2, \dots, 6$) of $A_d^*$ walk parity, double-winding threshold, and planar rhombus eigenvalues.* Evaluating the inter-axis cosine $c = -1/d$ and planar four-step rhombus :refterm[eigenvalue]{#meqou-annexes:eigenvalue} $(4 c^2 - 4)/4 = -(d^2 - 1)/(4 d^2) < 0$ across $d = 2, \dots, 6$ exhibits the odd/even bipartiteness alternation and the jump in minimum double-winding length from $6$ at $d = 2$ to $8$ for all $d \ge 3$:

| Dimension $d$ | Simplex axes $d + 1$ | Axis cosine $c$ | Hop bound $d + 1$ | Planar rhombus eigenvalue | Bipartite | Shortest odd cycle | Min.\ double-winding $L_1 + L_2$ |
|---:|---:|---:|---:|---:|:---:|---:|---:|
| $2$ | $3$ | $-1/2$ | $3$ | $-3/16$ | no | $3$ | $6$ |
| $3$ | $4$ | $-1/3$ | $4$ | $-2/9$ | yes | — | $8$ |
| $4$ | $5$ | $-1/4$ | $5$ | $-15/64$ | no | $5$ | $8$ |
| $5$ | $6$ | $-1/5$ | $6$ | $-6/25$ | yes | — | $8$ |
| $6$ | $7$ | $-1/6$ | $7$ | $-35/144$ | no | $7$ | $8$ |

   At $d = 4$ ($A_4^*$), the exclusion of $1$-cycles and $3$-cycles prevents double-winding loop decompositions below eight steps while keeping shortest odd cycles at pentagon length $d + 1 = 5$ and every single-wound planar rhombus eigenvalue strictly negative at $-15/64$.

2. *Certified $L = 4$ $A_4^*$ Faà di Bruno resolvent bound and unconditional small-$t$ window $(0, t_*)$.* On the $4^4$ $A_4^*$ torus at $85$ decimal places, the free-field link and planar-rhombus Gaussian variances evaluate to $G_{\mathrm{link}} \approx 0.139872233073$ and $G_{\mathrm{rhombus}} \approx 0.581767703727$ ($\kappa_{\mathrm{rhombus}} = \tfrac{1}{2} G_{\mathrm{rhombus}} \approx 0.290883851863$), yielding positive first-order Gaussian contraction slope $c_1 \approx 0.00252012662539$. At $q_0$, the uniform resolvent ratio $r = R_{\mathrm{res}} \approx 6.05869620128$ produces Faà di Bruno :refterm[polynomial]{#meqou-annexes:polynomial} values $P_2(r) \approx 42.7664958607$, $P_4(r) \approx 11{,}016.6055051$, and $P_6(r) \approx 9{,}441{,}164.77279$, certifying the uniform second-derivative bound $C_2 \approx 53{,}855.5988679$ ($53{,}855.5654788$ at the :refterm[muon]{#meqou-standard-model:muon} pin $q_0^{(\mu)}$) and the analytic contraction threshold

   $$
   t_* = \frac{c_1}{C_2} \approx 4.67941435686 \times 10^{-8}
   $$

   ($4.67941725797 \times 10^{-8}$ at $q_0^{(\mu)}$). Throughout $0 < t < t_*$, Item 3 guarantees $X_\nu(t) < X_0$, $P(t) < X_0$, and $c_{\mathrm{eff}}(t) > 0$, widening an unquantified $10^{-12}$ perturbative threshold by a factor of $46{,}794.14\times$.

3. *Remaining non-perturbative gap to physical electromagnetic coupling.* At the :refterm[observed value]{#meqou-annexes:observed-value} $\alpha_{\mathrm{EM}}^{-1} = 137.035999177(21)$ \cite{codata2022}, the target lattice coupling is $t_{\mathrm{phys}} = 4\pi \alpha_{\mathrm{EM}} \approx 0.0917012368270$, which exceeds the uniform worst-case Faà di Bruno threshold $t_*$ by a factor of $t_{\mathrm{phys}} / t_* \approx 1.959673 \times 10^6$. Extending the strict contraction bound $P(t) < X_0$ across $[t_*, t_{\mathrm{phys}}]$ (via Ward-identity cancellation or tighter loop-cumulant bounds in the thermodynamic limit $L \to \infty$) remains an open analytic bridge.
