**Sketch.**

> **Scope.** The one-site reading ($L_i = R_i = \mathbb{I}$) is kept as a stated model choice; the corpus does not construct $L_i$, $R_i$ for the free :refterm[neutron]{#categorical-neutron}. Under it, and with the second-row readout, $V_{\mathrm{pp}}/V_{\mathrm{nn}} = q^4$ holds identically. Form A evaluates the $z = 1$ coordinate-sum cell $|h(2-h)/2|$. The exponential remainder rests on the conjectured exponential decay of the archimedean truncation remainder. Comparisons with measured values are not proof steps.

*Form A side.* The normal form counit reads $\lvert\Delta(\mathrm{net})\rvert = h(2 - h)/2 = h - h^2/2 + O(h^3)$, obtained via direct expansion of the single-wrap symbolic closed form ([the symbolic free-neutron $Q$-value](#prop:neutron-qvalue-symbolic)).

*Form B side (corrected 2026-12-11).* The Hecke perturbation carries the half-factor $\Delta_\beta(q) = \tfrac{1}{2}(q - q^{-1})\,\mathbb{I} = \tfrac{h}{2}\,\mathbb{I}$ ([the $\beta$-decay transfer-matrix perturbation](#prop:beta-decay-transfer-matrix)). The traced volume reads the second row, $\hat V = z\,M_{21} + M_{22}$ ([the transfer-matrix proposition](#prop:skein-polynomial-transfer-matrix)), so the change per generator is
$$
  \Delta \hat V_i
  \;=\;
  z\,(\Delta M_i)_{21} + (\Delta M_i)_{22}
  \;=\;
  \tfrac{h}{2}
$$
for $\Delta M_i = \tfrac{h}{2}\mathbb{I}$, with no factor $z$.

At single wrap with $A = 1$, taking the conversion to act at one site with $L_i = R_i = \mathbb{I}$, the crossing passes $T_{nn} \to T_{\mathrm{mix}} \to T_{pp}$, each step adding $\Delta_\beta = \tfrac{h}{2}\mathbb{I}$. With $\hat V = z M_{21} + M_{22}$,
$$
  \hat V(T_{nn}) = z - h = \frac{1}{q(q^2+1)},
  \qquad
  \hat V(T_{\mathrm{mix}}) = z - \tfrac{h}{2},
  \qquad
  \hat V(T_{pp}) = z = \frac{q^4}{q(q^2+1)},
$$
the Markov traces of $\sigma^{-1}$, $\tfrac12(\sigma + \sigma^{-1})$ and $\sigma$. The two steps telescope and
$$
  \ln\!\frac{V_{\mathrm{pp}}}{V_{\mathrm{nn}}}
  \;=\;
  \ln\!\frac{z}{z-h}
  \;=\;
  \ln q^4
  \;=\;
  4 \ln q
$$
exactly. The first-column readout used before 2026-12-11, $\hat V = z M_{11} + M_{21}$, gave $1$, $1 + zh/2$ and $1 + zh$ instead, and so $\ln(1 + zh)$.

*Ratio.* With Form A $= h(2-h)/2$ and Form B $= 4 \ln q / z$ (both in units of $E_0$),
$$
  \frac{\mathfrak{Q}_\beta^{\mathrm{A}}}{\mathfrak{Q}_\beta^{\mathrm{B}}}
  \;=\;
  \frac{z\,h\,(2-h)}{8 \ln q}.
$$
As $q \to 1$: $z \to \tfrac12$ and $h / \ln q \to 2$, so the ratio tends to $\tfrac12 \cdot 2 \cdot 2 / 8 = \tfrac14$. In $t = \ln q$ the expansion is $\tfrac14 + \tfrac14 t - \tfrac1{12} t^2 + O(t^3)$. The conjectured ratio $1 + (z-1)h/2 + O(h^2)$ tends to $1$, so the bridge fails at leading order. The earlier computation reached $1 + (z-1)h/2$ only through the first-column readout. Under that readout the $h^2$ coefficient of $\ln(1 + zh)$ was $-z^2/2$; that expansion no longer describes Form B.

*Exponential remainder.* Both truncations inhabit the spectral decomposition of the q-Hamiltonian along the Gröbner basis filtration of the free-neutron sector $K \subset H_3(q)$ at $q = q_0$. Under the exponential-remainder hypothesis, each finite-depth truncation $\mathfrak{Q}_\beta^{(N)}$ incurs an error bounded by $C(K) \cdot e^{-c(K) N}$, where $C, c > 0$ are structural constants. This remainder hypothesis does not repair a leading-order mismatch.

## Reading

Under the corrected readout Form B at single wrap is the logarithm of a monomial: $V_{\mathrm{pp}}/V_{\mathrm{nn}} = q^4$ is the ratio of Markov traces $\mathrm{tr}(\sigma)/\mathrm{tr}(\sigma^{-1})$ with $\mathrm{tr}(1) = 1$. It has one archimedean step, $\ln q$, and the rest is algebraic. Form A and Form B, with the normalisations $E_0$ and $E_0/z$ as stated, are not the same observable: their ratio tends to $\tfrac14$.

## Numerical evaluation

Checked numerically at 50 decimal places:

See [Table](#tbl:q-beta-spectral-bridge-table-data).

The actual ratio $0.2748$ lies far outside the $O(h^2)$ band around the conjectured $0.9595$. Form A ([the symbolic free-neutron $Q$-value](#prop:neutron-qvalue-symbolic)) is the $z = 1$ coordinate-sum comparison rather than the canonical $z = q^3/(q^2+1)$ Markov-trace base.
