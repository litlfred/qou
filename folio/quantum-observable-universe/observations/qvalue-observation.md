The spectral decomposition of [the corollary](#cor:spectral-decomposition-qvalue) evaluates $\beta^-$ decay $Q$-values from $q$ with zero fitted parameters. [The table](#tbl:qvalue-observation-table-data) gives, for six benchmark decays, the bare term $\mathcal{Q}_{\mathrm{bare}} = |\log_q(P_{\mathrm{dau}}/P_{\mathrm{par}})|\cdot\hbar_q\cdot m_e/3$ and the combined value $Q$ at the Markov parameter $z = q^3/(q^2+1)$. The combined value keeps the bare term for a converting neutron in shell $4$ or lower, multiplies it by the Rosso–Jones ratio $F_{\mathrm{deg2}} \approx {{ qou.computations.spectral-decomposition-qvalue-d.data.rosso_jones.F_deg2_D | precision: 6 }}$ in a degree-two shell, and sets it to $0$ when the neutron number is magic and the converting neutron is in shell $5$ or higher, because the Markov-trace Pauli factor vanishes identically when $y_{(1^3)} = 0$.

See [Table](#tbl:qvalue-observation-table-data).

**Worked example: ${}^{90}\mathrm{Sr}$.**

The bare term is $\mathcal{Q}_{\mathrm{bare}} \approx {{ qou.computations.spectral-decomposition-qvalue-d.data.qvalues.3.Q_bare_D_MeV | precision: 4 }}\,\mathrm{MeV}$ against $\mathcal{Q}_{\mathrm{exp}} = 0.5459\,\mathrm{MeV}$ (${{ qou.computations.spectral-decomposition-qvalue-d.data.qvalues.3.Q_bare_D_err_pct | precision: 3 }}\%$). Multiplying by $F_{\mathrm{deg2}}$ gives $Q \approx {{ qou.computations.spectral-decomposition-qvalue-d.data.qvalues.3.Q_combined_D_MeV | precision: 4 }}\,\mathrm{MeV}$ (${{ qou.computations.spectral-decomposition-qvalue-d.data.qvalues.3.Q_combined_D_err_pct | precision: 3 }}\%$).

**Residuals.**

Across the six decays the bare term misses by $62$–$145\%$ and the combined formula by $40$–$145\%$, with ${}^{137}\mathrm{Cs}$ at $-100\%$ because its Pauli factor vanishes. The $q$-weighted unbinding and rebinding stage and a non-vanishing replacement for the filled-shell Pauli projection have not been derived at $z = q^3/(q^2+1)$.

**Method.**

The method uses the eigenvalue asymmetry $q$ versus $-q^{-1}$ of the Iwahori--Hecke algebra to separate unbinding, rebinding and spectator channels. The shell correction factors are intended to derive from the $6 \times 6$ regular representation of $H_3(q)$.

**Error structure.**

The parametric uncertainty $\delta Q / \delta q_0$ is negligible. The residual errors stem from the shell correction and from the vanishing of the $(1^3)$ Pauli branch. Improving $F_{\mathrm{shell}}$ requires extending the spectral decomposition ([spectral decomposition](#cor:spectral-decomposition-qvalue)).
