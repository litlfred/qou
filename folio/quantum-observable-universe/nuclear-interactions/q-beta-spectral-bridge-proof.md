**Sketch.**

> **Scope of the asymptotic expansion.** Under the one-site reading stated in the log-ratio step below ($L_i = R_i = \mathbb{I}$), $V_{\mathrm{pp}}/V_{\mathrm{nn}} = 1 + zh$ holds identically, giving the $h^2$ coefficient $-z^2/2$. That reading sets the left and right products $L_i$, $R_i$ to the identity as a model choice rather than constructing them independently for the free :refterm[neutron]{#categorical-neutron}; the alternative reading of two independent sites gives $-z^2/4$ and a different first-order term. Second, the exponential remainder rests on the conjectured exponential decay of the archimedean truncation remainder, so the remainder bound is conditional. The counit form evaluates the $z = 1$ coordinate-sum cell $|h(2-h)/2|$ rather than the Markov-trace base $|h^2/2 - h z|$ at $z = q^3/(q^2+1)$. The $+1.31$ keV residual and the CODATA \cite{codata2022} $7\%$ agreement are empirical comparisons, not proof steps.


*Counit side.* The normal form counit reads $\lvert\Delta(\mathrm{net})\rvert = h(2 - h)/2 = h - h^2/2 + O(h^3)$, obtained via direct expansion of the single-wrap symbolic closed form ([the symbolic free-neutron $Q$-value](#prop:neutron-qvalue-symbolic)).

*Log-ratio side.* The Hecke perturbation carries the half-factor $\Delta_\beta(q) = \tfrac{1}{2}(q - q^{-1})\,\mathbb{I} = \tfrac{h}{2}\,\mathbb{I}$ ([the $\beta$-decay transfer-matrix perturbation](#prop:beta-decay-transfer-matrix)). The change in Markov-traced volume per generator incorporates this factor:
$$
  \Delta \hat V_i
  \;=\;
  z\,(\Delta M_i)_{11} + (\Delta M_i)_{21}
  \;=\;
  \tfrac{z\,h}{2} + O(h^2).
$$

At single wrap with $A = 1$, taking the conversion to act at one site with $L_i = R_i = \mathbb{I}$, the crossing passes $T_{nn} \to T_{\mathrm{mix}} \to T_{pp}$, each step adding $\Delta_\beta = \tfrac{h}{2}\mathbb{I}$ ([beta-decay transfer matrix](#prop:beta-decay-transfer-matrix)). With $\hat V = z M_{11} + M_{21}$,
$$
  \hat V(T_{nn}) = 1,
  \qquad
  \hat V(T_{\mathrm{mix}}) = 1 + \tfrac{z h}{2},
  \qquad
  \hat V(T_{pp}) = 1 + z h,
$$
so the two steps telescope and
$$
  \ln\!\frac{V_{\mathrm{pp}}}{V_{\mathrm{nn}}}
  \;=\;
  \ln\!\frac{1 + zh/2}{1} + \ln\!\frac{1 + zh}{1 + zh/2}
  \;=\;
  \ln(1 + z\,h)
  \;=\;
  z h - \tfrac{z^2 h^2}{2} + O(h^3)
$$
identically, not only to leading order.

*Ratio.* Form the dimensionless ratio $\mathfrak{Q}_\beta^{\mathrm{A}} / \mathfrak{Q}_\beta^{\mathrm{B}}$ and divide by $E_0$ to cancel $h$ in the leading term:
$$
\begin{aligned}
\frac{\mathfrak{Q}_\beta^{\mathrm{A}}}{\mathfrak{Q}_\beta^{\mathrm{B}}}
&=
\frac{h - h^2/2 + O(h^3)}
     {(z h - z^2 h^2 / 2 + O(h^3))\,/\,z} \\
&=
\frac{h - h^2/2}{h - z h^2 / 2} \cdot \bigl(1 + O(h)\bigr) \\
&=
\frac{1 - h/2}{1 - z h/2} \cdot \bigl(1 + O(h)\bigr) \\
&= 1 + \tfrac{(z - 1)\,h}{2} + O(h^2).
\end{aligned}
$$

The intermediate identity $\mathfrak{Q}_\beta^{\mathrm{B}}/E_0 \cdot z = z h - (z h)^2/2 + O(h^3)$ isolates the dimensional content of the $1/z$ factor. The log-ratio form requires $z$ to normalize the eigenfunction basis to the Markov-traced volume. This does not mean that the counit and log-ratio forms measure different observables.

*Exponential remainder.* Both truncations inhabit the spectral decomposition of the q-Hamiltonian along the Gröbner basis filtration of the free-neutron sector $K \subset H_3(q)$ at $q = q_0$. Under the exponential-remainder hypothesis, each finite-depth truncation $\mathfrak{Q}_\beta^{(N)}$ incurs an error bounded by $C(K) \cdot e^{-c(K) N}$, where $C, c > 0$ are structural constants. At $N = 0$, this yields the observed $+1.31$ keV residual. At $N \geq 1$, the bound is sub-keV.

## Reading

The bridge formula:
$$
  \mathfrak{Q}_\beta^{\mathrm{A}}
  \;=\;
  \mathfrak{Q}_\beta^{\mathrm{B}} \cdot \bigl(1 + \tfrac{(z-1)\,h}{2} + O(h^2)\bigr)
$$
demonstrates that the counit and log-ratio forms represent a single observable in two bases: the normal form counit basis (where $\Delta(\mathrm{net})$ is discrete) and the transfer-matrix basis (where $\ln V_{\mathrm{pp}}/V_{\mathrm{nn}}$ is the natural eigenfunction). The $1/z$ factor in the log-ratio form is the required Markov–Jones normalization mapping the eigenfunction space onto MeV.

The exponential-remainder bound dampens the eigenfunction (by the exponential-remainder hypothesis), so finite-depth truncations converge exponentially fast in depth $N$. Note that the counit form evaluates the coordinate sum ($z = 1$), whereas the canonical single-wrap Markov trace at $z = q^3/(q^2+1)$ gives $0.4447$ MeV ($-43.16\%$) with its $c_k$ precision ladder still open.

## Numerical evaluation

Checked numerically at 50 decimal places:

See [Table](#tbl:q-beta-spectral-bridge-table-data).

The residual lies within the $O(h^2)$ Taylor bound. The MeV-level difference between $\mathfrak{Q}_\beta^{\mathrm{A}}$ and $\mathfrak{Q}_\beta^{\mathrm{B}}$ matches the next-order term $(z-1)h/2 \approx -0.040$ at $z = q^3/(q^2+1)$, and both forms lie within $7\%$ of the CODATA value $0.7823$ MeV. The counit form ([the symbolic free-neutron $Q$-value](#prop:neutron-qvalue-symbolic)) serves here as the $z = 1$ coordinate-sum comparison rather than the canonical $z = q^3/(q^2+1)$ Markov-trace base.
