This remark compares [the carrier, Plancherel and handshaking identities](#meqou-standard-model:prop:proton-muon-stokes-ahat-and-factor-two) with measurement. It is a comparison, not part of the proposition, and none of its numbers enters the proof. Physics enters when $(r_p, r_\mu)$ are set to CODATA 2022 \cite{codata2022} mass ratios and nuclear bond counts are compared with AME2020 \cite{ame2020} binding energies. Besides the calibration inputs $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ ([calibration inputs](#meqou-standard-model:rem:calibration-inputs)), the proton pin below uses the offset $12$ (the instance $k_{\mathrm{sub}} = 12$ of Item 1, twice the $6$ in the core proton functional; [offset-12 instance](#meqou-standard-model:rem:proton-muon-subtraction-offset-twelve-instance)). That offset is a fitted constant, not a derived one, and every number in this remark that depends on $q_0$ inherits it.

Solving $2\bigl(\mathrm{Vol}(4_1)/\hbar_q^{2}\bigr)F_{\mathrm{Bor}}(q) - 12 = m_p/m_e$
with $\mathrm{Vol}(4_1) \approx 2.0298832128$ ([connector monodromy](#meqou-standard-model:rem:vol41-from-connector))
determines $q_0 \approx 1.10997858275138$. At this $q_0$, the Bring--Schwinger
Form B cubic yields $\alpha_{\mathrm{EM}}^{-1}(q_0) \approx 137.035999127$
($-0.37\;\mathrm{ppb}$ from CODATA 2022), while the active discrete carrier
gives $\mathfrak{m}_\mu(q_0) \approx 206.76832637$, which exceeds CODATA 2022
$m_\mu/m_e \approx 206.7682827(46)$ by $+211.21\;\mathrm{ppb}$ ($+9.49\sigma$).
By Item 1 of the [proposition](#meqou-standard-model:prop:proton-muon-stokes-ahat-and-factor-two) at the selected offset $k_{\mathrm{sub}} = 12$
([offset-12 instance](#meqou-standard-model:rem:proton-muon-subtraction-offset-twelve-instance)),
exact reconciliation at $q_0$ corresponds to
$12 - k_{\mathrm{req}} \approx 3.9034 \times 10^{-4}$
($k_{\mathrm{req}} \approx 11.99960966$; see [the cusp-neutral Koszul augmentation comparison](#rem:proton-twelve-koszul-augmentation-and-cusp-neutrality-comparison) for the conserved-sum evaluation of [the cusp-neutral Koszul augmentation theorem](#meqou-standard-model:thm:proton-twelve-koszul-augmentation-and-cusp-neutrality) and Form-C sensitivity to non-degree-zero offsets).

**Figure-eight carrier candidates (Item 2).** At $X = \ln q_0 \approx 0.10434072$,
$\widehat{A}(\ln q_0)^{2} \approx 0.99909324$ ($-906.76\;\mathrm{ppm}$ from $1$).
Replacing the discrete carrier $\mathrm{Vol}(4_1)/\hbar_q^{2}$ by continuum or
state-integral truncations \cite{dimofte-garoufalidis-2013,andersen-kashaev2014,arxiv-2208.14188v2}
moves both $m_\mu/m_e$ and Form B $\alpha_{\mathrm{EM}}^{-1}$ onto the
hundreds-of-ppm scale:

| Carrier candidate $C(q)$ | $m_\mu/m_e$ residual at $q_0$ | Re-solved $\Delta q/q_0$ | Re-solved Form B $\alpha_{\mathrm{EM}}^{-1}$ residual |
|:---|---:|---:|---:|
| $\mathrm{Vol}(4_1)/\hbar_q^{2}$ (active baseline) | $+0.211\;\mathrm{ppm}$ | $0\;\mathrm{ppm}$ | $-0.00037\;\mathrm{ppm}$ |
| $\mathrm{Vol}(4_1)\,q/(\ln q)^{2}$ (mixed Stokes) | $+907.79\;\mathrm{ppm}$ | $+43.53\;\mathrm{ppm}$ | $+297.56\;\mathrm{ppm}$ |
| $q\bigl(\mathrm{Vol}(4_1)/(\ln q)^{2} - 11/(72\sqrt{3})\bigr)$ (2-loop state integral) | $+434.28\;\mathrm{ppm}$ | $+20.81\;\mathrm{ppm}$ | $+142.25\;\mathrm{ppm}$ |
| $q\bigl(\mathrm{Vol}(4_1)/(\ln q)^{2} + 3/(2\ln q) - 11/(72\sqrt{3})\bigr)$ (Kashaev asymptotic) | $+77607.76\;\mathrm{ppm}$ | $+3777.37\;\mathrm{ppm}$ | $+26456.57\;\mathrm{ppm}$ |
| $\mathrm{Vol}(4_1)/(\ln q)^{2}$ (pure logarithmic) | $-98263.87\;\mathrm{ppm}$ | $-4630.16\;\mathrm{ppm}$ | $-30698.12\;\mathrm{ppm}$ |

**Parameter-free $H_3(q)$ Plancherel and torsion counterterms (Item 4).**
Using only the derived Form B coupling $\alpha_q = \alpha_{\mathrm{EM}}^{\mathrm{Form\,B}}(q)$
with $\alpha_q/\pi \approx 2.32282 \times 10^{-3}$ at $q_0$, parameter-free
candidates $\delta_k(q)$ for $12 \mapsto 12 - \delta_k(q)$ fall in the
$10^{-4}$ window via $1/|S_3| = 1/6$, whereas the constant one-loop
Neumann--Zagier torsion of the Borromean complement \cite{pandey-wong-2023}
has zero $\hbar_q$-derivative ($\delta_k = 0$) and an unweighted QED
$\alpha_q/(2\pi)$ factor shifts $m_\mu/m_e$ by $-1161.20\;\mathrm{ppm}$. Every
$\delta_k \neq 0$ row below is an unproved conditional candidate; the active
baseline retains $k = 12$:

| Candidate $\delta_k(q)$ | $\delta_k(q_0)$ | Fixed-$q_0$ $m_\mu/m_e$ residual | Proton re-solve $m_\mu/m_e$ residual | Proton re-solve Form B $\alpha_{\mathrm{EM}}^{-1}$ residual |
|:---|---:|---:|---:|---:|
| $0$ (active $k = 12$, or constant $B_3$ 1-loop torsion) | $0$ | $+211.21\;\mathrm{ppb}$ ($+9.49\sigma$) | $+211.21\;\mathrm{ppb}$ | $-0.37\;\mathrm{ppb}$ |
| $(\alpha_q/\pi)\cdot\tfrac{1}{6}$ (classical $S_3$ sign Plancherel) | $3.8714 \times 10^{-4}$ | $+1.73\;\mathrm{ppb}$ ($+0.08\sigma$) | $+28.60\;\mathrm{ppb}$ | $+68.25\;\mathrm{ppb}$ |
| $(\alpha_q/\pi)/[3]_q!$ (balanced reciprocal $q$-factorial) | $3.7951 \times 10^{-4}$ | $+5.86\;\mathrm{ppb}$ ($+0.26\sigma$) | $+32.20\;\mathrm{ppb}$ | $+66.90\;\mathrm{ppb}$ |
| $(\alpha_q/\pi)\,P_{(1^3)}^{\mathrm{Iw}}(q)$ ($H_3$ sign Plancherel) | $4.5048 \times 10^{-4}$ | $-32.54\;\mathrm{ppb}$ ($-1.46\sigma$) | $-1.28\;\mathrm{ppb}$ | $+79.48\;\mathrm{ppb}$ |
| $(\alpha_q/\pi)\,P_{(3)}^{\mathrm{Iw}}(q)$ ($q \mapsto q^{-1}$ trivial Plancherel) | $3.2940 \times 10^{-4}$ | $+32.97\;\mathrm{ppb}$ ($+1.48\sigma$) | $+55.83\;\mathrm{ppb}$ | $+58.02\;\mathrm{ppb}$ |
| $(\alpha_q/\pi)\,P_{(1^3)}^{\mathrm{quad}}(q)$ (quadratic $H_3$ sign) | $5.1900 \times 10^{-4}$ | $-69.61\;\mathrm{ppb}$ ($-3.13\sigma$) | $-33.60\;\mathrm{ppb}$ | $+91.62\;\mathrm{ppb}$ |

**Light-nuclear unordered bonds versus site sums (Item 3).** At $q_0$, the
discrete hadronic step scale is $\mathfrak{E}_0 = m_e/\bigl(q_0(q_0 - 1)\bigr) \approx 4.1860\;\mathrm{MeV}$,
the two-octahedron Borromean scale is $8G\,m_e \approx 3.7445\;\mathrm{MeV}$,
and the single-octahedron half-scale is $4G\,m_e \approx 1.8722\;\mathrm{MeV}$.
By Item 3, summing incident bond endpoints over $A$ nucleons multiplies the
unordered clique bond count $\binom{A}{2}$ by the exact handshaking factor $2$,
overpredicting AME2020 light-nuclear total binding energies across $A \le 4$:

| Nuclide | AME2020 $B$ ($\mathrm{MeV}$) | Unordered bonds $\binom{A}{2}$ | $\binom{A}{2}\mathfrak{E}_0$ ($\mathrm{MeV}$) | Site-summed $2\binom{A}{2}\mathfrak{E}_0$ ($\mathrm{MeV}$) | $\binom{A}{2}\cdot 8G\,m_e$ ($\mathrm{MeV}$) | $\binom{A}{2}\cdot 4G\,m_e$ ($\mathrm{MeV}$) |
|:---|---:|---:|---:|---:|---:|---:|
| ${}^{2}\mathrm{H}$ | $2.2246$ | $1$ | $4.1860$ | $8.3720$ | $3.7445$ | $1.8722$ |
| ${}^{3}\mathrm{H}$ | $8.4818$ | $3$ | $12.5579$ | $25.1159$ | $11.2334$ | $5.6167$ |
| ${}^{3}\mathrm{He}$ | $7.7180$ | $3$ | $12.5579$ | $25.1159$ | $11.2334$ | $5.6167$ |
| ${}^{4}\mathrm{He}$ | $28.2957$ | $6$ | $25.1159$ | $50.2318$ | $22.4668$ | $11.2334$ |
