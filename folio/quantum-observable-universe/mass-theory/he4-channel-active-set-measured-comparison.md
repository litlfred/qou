**Measured comparison.** This remark evaluates the [symbolic $^4\mathrm{He}$ channel LP](#rem:he4-channel-active-set) at measured inputs. The $\Delta_\mathrm{cat}$ values that enter the residuals are empirical anchors (AME binding energies); nothing here is a derivation.

| channel | constituents | $\sum \Delta_\mathrm{cat}$ (MeV) | residual $t_i$ (MeV) |
|---|---|---:|---:|
| $\mathrm{D} \oplus \mathrm{D}$    | $(1,1) + (1,1)$ | $4.05$ | $24.158$ |
| $\mathrm{T} \oplus p$             | $(1,2) + (1,0)$ | $7.83$ | $20.380$ |
| ${}^3\mathrm{He} \oplus n$        | $(2,1) + (0,1)$ | $7.04$ | $21.176$ |

The measured target is $n = \Delta_\mathrm{cat}({}^4\mathrm{He}) - 2\,\Delta_\mathrm{cat}({}^3\mathrm{He}) = 13.197$ MeV.

These values satisfy the hypotheses of the symbolic statement: $n > 0$ and $0 < t_{\mathrm{T}p} = 20.380 < t_{{}^3\mathrm{He}n} = 21.176 < t_{\mathrm{DD}} = 24.158$. The closed-form solution then reads:

| channel $i$ | $x^\star_i$ | $y^\star_i = t_i - t_{\mathrm{T}p}$ | status |
|---|---:|---:|---|
| $\mathrm{D} \oplus \mathrm{D}$    | $0$        | $3.778$ | active |
| $\mathrm{T} \oplus p$             | $13.197$   | $0$     | primal-saturating |
| ${}^3\mathrm{He} \oplus n$        | $0$        | $0.796$ | active |

with common price $y_0^\star = t_{\mathrm{T}p} = 20.380$ and both objectives equal to $n\,t_{\mathrm{T}p} \approx 268.95$. The numerical LP solve recorded in the probe witness agrees with this closed form (duality gap $0$). At these inputs the deuteron-pairing shadow price is about five times that of ${}^3\mathrm{He} \oplus n$.

The ordering $t_{\mathrm{T}p} < t_{{}^3\mathrm{He}n} < t_{\mathrm{DD}}$ is a fact about the measured residuals, not a consequence of the model; the gap between $t_{\mathrm{T}p}$ and $t_{{}^3\mathrm{He}n}$ is $0.80$ MeV.
