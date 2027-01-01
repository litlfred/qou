At $q_0 \approx 1.110$ the Borromean standard character is $\chi_{B_3}^{\mathrm{std}} \approx 1.994$
(near $2$, reflecting the Borromean braid's near-identity in the
standard channel).

**Truncation error.** The Bethe--Weizsäcker mass formula at Hecke level $k$ uses the first
$p(k)$ partitions.  The Plancherel measure concentrates: the
Wedderburn--Artin weight $w_\lambda = \dim_q(\lambda)^2/[k]_q!$ peaks
at $\sim 10$ dominant partitions regardless of $k$.  The residual error
from truncating at level $k$ is estimated by

$$
  \mathrm{MAE}(k) \;\leq\; C_0 \times [2]_q^{-2(k-3)}
$$

where $C_0 \approx 0.035\%$ is the mass MAE at $k = 3$ and
$[2]_q^2 \approx 4.04$ is the concentration rate.  Each additional
Hecke level gains a factor $\sim 4\times$ in precision.

The precision floor is set by the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter}
uncertainty (for example $\delta q \approx 1.4 \times 10^{-9}$ when quoted under the on-hold ideal-layer CODATA \cite{codata2022}
$m_\mu/m_e$ pin), giving $\delta M/M \sim 10^{-7}\%$, reached at
$k \approx 13$.
