**Conditional on [Quarks as Borromean-linked unknots in the exceptional divisor](../predicted-spectra/borromean-quark.md).**
*Let $h = q - q^{-1}$ and $\mathfrak{E}_0 = m_e/(q(q-1))$. Let $\mathrm{net}(p) = 1 - \tfrac{h}{2}$ and $\mathrm{net}(n) = 1 - \tfrac{3h}{2} + \tfrac{h^2}{2}$ be the single-wrap normal-form net coefficients of the :refterm[proton]{#categorical-proton} $[u,u,d]$ and :refterm[neutron]{#categorical-neutron} $[u,d,d]$ in $H_3(q)$ (from [Quarks as Borromean-linked unknots in the exceptional divisor](../predicted-spectra/borromean-quark.md)). For any trace difference $\Delta\mathrm{tr}$,*

$$
\mathfrak{E}_0 \cdot \mathrm{net}(p) \cdot \Delta\mathrm{tr} \;=\; \mathfrak{Q}_\beta \cdot \frac{\Delta\mathrm{tr}}{h}.
$$

*The deuteron binding functional $\mathfrak{E}_0\,(1-\tfrac{h}{2})\,\Delta\mathrm{tr}$ dresses the energy scale $\mathfrak{E}_0$ by the proton net coefficient $\mathrm{net}(p)$. It is related to the $\beta$-decay $Q$-value $\mathfrak{Q}_\beta$ by the single Hecke factor $h$.*

Context. Under the earlier unshifted trace parameter $z = 1/(q+q^{-1})$ with a grouped confinement word, $\mathfrak{E}_0\,\Delta\mathrm{tr}$ over-bound the deuteron by $+11.99\%$ and the dressed form $\mathfrak{E}_0\,(1-\tfrac{h}{2})\,\Delta\mathrm{tr}$ came within $+0.29\%$ of AME2020 \cite{ame2020}. Under the Jones–Markov parameter $z = q^3/(q^2+1)$ with an alternating confinement word, the dressed form misses by $-75.2\%$, and that numerical match is withdrawn. The term $(1-\tfrac{h}{2})$ is exactly $\mathrm{net}(p)$, which is the content of this proposition.

The derivation is exact in the field. The key identity is division-free:

$$
\Delta(\mathrm{net}) \;=\; \mathrm{net}(n) - \mathrm{net}(p) \;=\; -\,h \cdot \mathrm{net}(p),
$$

which holds since $(1 - \tfrac{3h}{2} + \tfrac{h^2}{2}) - (1 - \tfrac{h}{2}) = -h + \tfrac{h^2}{2} = -h(1-\tfrac{h}{2})$.
In the :refterm[aether]{#aether} regime $0 < h < 2$, the proton coefficient $\mathrm{net}(p) > 0$. Then $|\Delta(\mathrm{net})| = h\,\mathrm{net}(p)$. The $Q$-value ansatz $\mathfrak{Q}_\beta = |\Delta(\mathrm{net})|\,\mathfrak{E}_0$ from [Symbolic $Q$-value of free neutron decay](../nuclear-interactions/neutron-qvalue-symbolic.md) yields:

$$
\mathfrak{Q}_\beta \;=\; \mathfrak{E}_0 \, h \, \mathrm{net}(p).
$$

Dividing by $h \neq 0$ and multiplying by $\Delta\mathrm{tr}$ yields the proposition. The binding dressing $\mathrm{net}(p)$ and the $Q$-value differ by the factor $h = q - q^{-1}$, which is bar-odd. Neither side has a definite bar parity: the :refterm[bar-involution]{#bar-involution} sends $h$ to $-h$, hence $\mathrm{net}(p) = 1 - \tfrac{h}{2}$ to $1 + \tfrac{h}{2}$. The relation is therefore a factor of $h$, not an instance of the even/odd split conjectured in [The binding trace and the $\mathfrak{Q}_\beta$ residue are the bar-even and bar-odd parts of one fibre element](../mass-theory/bar-parity-split.md).

Scope. The identities are exact and do not depend on any numerical match. The magnitude claim $B_D \approx \mathfrak{E}_0\,\mathrm{net}(p)\,\Delta\mathrm{tr}$ is withdrawn. The raw difference $\Delta\mathrm{tr} = \mathrm{tr}_{\mathrm{free}}\,(1 - r)$, with $r = \mathrm{tr}_{\mathrm{atom}}/\mathrm{tr}_{\mathrm{free}}$, carries the per-nucleon self-trace $\mathrm{tr}_{\mathrm{free}}$, whereas $r$ is a product of bond factors. Multiplicativity of the trace and extensivity of the energy give the logarithmic binding law $B = \mathfrak{E}_0 \log(\mathrm{tr}_{\mathrm{free}}/\mathrm{tr}_{\mathrm{atom}})$; evaluated on a single-crossing interface letter it places the deuteron $+27.4\%$ above AME2020. Under the $\gamma\gamma$ selection rule for bond letters, that single-crossing interface letter is retired in favour of a $\gamma\gamma$-selected bond, on which the deuteron value has not yet been computed. This isolates the origin of $(1-\tfrac{h}{2})$ to the proton normal-form net coefficient, linking it to the $\beta$-decay sector.
