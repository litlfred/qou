Let $R$ be a commutative ring, and for $N_c = 3$ define the cleared one-loop and two-loop $\mathrm{SU}(3)_c$ beta-function polynomials \cite{gross-wilczek1973} \cite{politzer1973} \cite{caswell1974} \cite{jones1974}

$$
  b_0^{\mathrm{cl}}(N_f) := 33 - 2 N_f,
  \qquad
  b_1^{\mathrm{cl}}(N_f) := 153 - 19 N_f,
$$

corresponding in real normalization to $12\pi\,\beta_0(N_f) = b_0^{\mathrm{cl}}(N_f)$ and $24\pi^2\,\beta_1(N_f) = b_1^{\mathrm{cl}}(N_f)$ in the two-loop renormalization-group equation $d\alpha_s / d(\ln\mu^2) = -\beta_0\alpha_s^2 - \beta_1\alpha_s^3$, together with the balanced three-colour quantum dimension $[3]_q := q^2 + 1 + q^{-2}$ for units $q, q^{-1} \in R$ satisfying $q q^{-1} = 1$.

1. **Simultaneous one-loop and two-loop asymptotic freedom across active quark thresholds.** At the three Standard Model active-flavour counts $N_f \in \{3, 4, 5\}$, the cleared pair $(b_0^{\mathrm{cl}}(N_f), b_1^{\mathrm{cl}}(N_f))$ evaluates to $(27, 96)$, $(25, 77)$, and $(23, 58)$ respectively, with constant unit-flavour decrements $b_0^{\mathrm{cl}}(N_f) - b_0^{\mathrm{cl}}(N_f + 1) = 2$ and $b_1^{\mathrm{cl}}(N_f) - b_1^{\mathrm{cl}}(N_f + 1) = 19$, and both coefficients are positive for every integer $0 \le N_f \le 8$.

2. **Three-step upward logarithmic cascade and $2/23$ heavy-quark threshold suppression.** For any four logarithmic scale coordinates $L_{\mathrm{IR}}, L_c, L_b, L_Z \in R$, the cleared three-step additive running across $N_f = 3 \to 4 \to 5$ decomposes identically as
   $$
     27 (L_c - L_{\mathrm{IR}}) + 25 (L_b - L_c) + 23 (L_Z - L_b)
     \;=\;
     23 (L_Z - L_{\mathrm{IR}}) + 2 (L_c - L_{\mathrm{IR}}) + 2 (L_b - L_{\mathrm{IR}}),
   $$
   separating the bulk five-flavour span $23 (L_Z - L_{\mathrm{IR}})$ from the intermediate heavy-quark threshold terms suppressed by the ratio $2/23$, while at each modified minimal-subtraction matching point $\mu = \overline{m}_Q(\overline{m}_Q)$ the one-loop threshold jump vanishes and the two-loop decoupling relation $\alpha_s^{(N_f - 1)} = \alpha_s^{(N_f)}\bigl(1 + \tfrac{11}{72}(\alpha_s/\pi)^2\bigr) + O(\alpha_s^4)$ \cite{chetyrkin-kniehl-steinhauser1997} gives, truncated at order $\alpha_s^3$, the cleared upward relation $72\pi^2 \alpha_s^{(N_f)} = 72\pi^2 \alpha_s^{(N_f - 1)} - 11 (\alpha_s^{(N_f - 1)})^3$, and from it the cleared two-loop upward step $72\pi^2 (\alpha_s^{(N_f)} - \alpha_s^{(N_f - 1)}) = -11 (\alpha_s^{(N_f - 1)})^3$; the step lowers the coupling.

3. **Exact non-truncated two-loop inverse-coupling potential and upward uncertainty compression.** Over any strictly ordered commutative ring $R$, whenever $u_2 = u_1 + \Delta L$ with $\Delta L > 0$ and $\delta u > 0$, one has $\delta u \cdot u_1 < \delta u \cdot u_2$, and if $u_1 > 0$ also $\delta u \cdot u_1^2 < \delta u \cdot u_2^2$. Under Archimedean realization over $\mathbb{R}$, for $r := \beta_1(N_f)/\beta_0(N_f) > 0$ and $u := 1/\alpha_s > 0$, the inverse-coupling potential
   $$
     \Phi_{N_f}(u) := u - r \ln\!\left(1 + \frac{u}{r}\right)
   $$
   has exact derivative $\Phi_{N_f}'(u) = u / (u + r)$, so $\Phi_{N_f}(u_2) - \Phi_{N_f}(u_1) = 2\beta_0(N_f)\ln(\mu_2/\mu_1)$ integrates the two-loop equation without asymptotic $\ln(t)/t$ truncation and inverts analytically on $u > 0$ through the $-1$ real branch of the Lambert $W$ function as $u = -r\bigl(1 + W_{-1}(-e^{-1 - C/r})\bigr)$ \cite{gardi-grunberg-karliner1998}.

4. **Baryon $[3]_q$ colour-junction cell and boundary-reflection cancellation.** For every $m_p \in R$ and $q q^{-1} = 1$,
   $$
     1 - q^{-2} = q^{-1}(q - q^{-1}),
     \qquad
     [3]_q + (1 - q^{-2}) = q^2 + 2,
     \qquad
     [3]_q m_p + (1 - q^{-2}) m_p = (q^2 + 2) m_p,
   $$
   so dressing the bare three-colour junction scale $\mu_{\mathrm{cell}}(q) := m_p / [3]_q$ by the boundary gluon-reflection factor $1 + (1 - q^{-2})/[3]_q$ yields $\Lambda_{\overline{\mathrm{MS}}}^{(3)}(q) = (q^2 + 2)\,m_p / [3]_q^2$.

*Empirical comparison.* At the calibrated parameter $q_0$ fixed by the electron and proton masses (zero additional fitted constants), $[3]_{q_0} = 3.043706$ gives the bare colour-junction cell $\mu_{\mathrm{cell}}(q_0) = 308.266\;\mathrm{MeV}$ and the reflection-dressed three-flavour scale $\Lambda_{\overline{\mathrm{MS}}}^{(3)}(q_0) = 327.342\;\mathrm{MeV}$ (comparing with the lattice three-flavour average $332 \pm 17\;\mathrm{MeV}$ at $-0.27\sigma$). Propagating both scales upward across $N_f = 3 \to 4 \to 5$ to the derived electroweak boson scale $M_Z(q_0)$ and tau scale $m_\tau(q_0)$ compresses infrared scale variations: in the exact convention below, the two-loop sensitivity of $\alpha_s(M_Z)$ to $\Lambda^{(3)}$ across all three thresholds is compressed by $5.52\times$, and in the PDG \cite{pdg2024} convention the one-loop five-flavour asymptotic factor is $7.00\times$ and the two-loop three-threshold chord $4.86\times$. Two two-loop conventions for the infrared scale give different values, and both are reported. In the exact convention of item 3, $\Lambda$ is the integration constant of the Lambert-$W_{-1}$ solution, and the reflection-dressed scale gives $\alpha_s(M_Z(q_0)) = 0.11605$ ($-2.16\sigma$ against the world average $0.1180 \pm 0.0009$) and $\alpha_s^{(4)}(m_\tau(q_0)) = 0.2991$, while the bare cell gives $0.11481$ ($-3.55\sigma$) and $0.2904$. In the PDG convention, the coupling at $m_c$ is read from the truncated two-loop $\Lambda$ formula and then run exactly, and the reflection-dressed scale gives $\alpha_s(M_Z(q_0)) = 0.11707$ at two loops ($-1.03\sigma$, just outside one standard deviation) and $0.11825$ at four loops \cite{vanritbergen-vermaseren-larin1997} \cite{czakon2005} ($+0.27\sigma$, bracketing $0.1180$ with two-to-four-loop midpoint $0.11766$, $-0.38\sigma$) alongside $\alpha_s^{(4)}(m_\tau(q_0)) = 0.3065$ at two loops and $0.3230$ at four loops (world average $0.325 \pm 0.015$), while the undressed bare cell $\mu_{\mathrm{cell}}(q_0)$ gives $\alpha_s(M_Z(q_0)) = 0.11560$ at two loops in this convention and $0.11687$ at four loops. These PDG-convention figures take the measured charm and bottom masses as flavour thresholds; with the model's own heavy-quark masses $\overline{m}_c(\overline{m}_c) = 1.3381$ and $\overline{m}_b(\overline{m}_b) = 5.5479\;\mathrm{GeV}$ (at the boundary $M_U$ of premise P2) as thresholds the reflection-dressed scale gives $0.11628$ at two loops and $0.11749$ at four loops ($-0.57\sigma$), with $\alpha_s^{(4)}(m_\tau(q_0)) = 0.3217$ at four loops; the four-loop values are the ones the [strong-coupling register](#prose:sm-params-strong-coupling) publishes. With the thresholds at $m_\tau(q_0)$ and $[3]_{q_0} m_\tau(q_0)$ the same scale gives $0.11500$ and $0.11673$. Neither convention is selected; the spread between them is part of the loop-order and scheme uncertainty of the comparison.
