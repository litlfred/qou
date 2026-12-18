The comparison between the discrete Jackson step $\hbar_q = 1 - q^{-1}$
([aether parameter](#def:aether-parameter)), the continuum generator
$X = \ln q$ ([two carriers](#rem:cal2-carrier-stokes-relation)), the $H_3(q)$
generic-degree weights, and finite-graph bond counting rests on four exact
algebraic identities that require no analytic completion.

1. **Step-carrier chord identity and proton--muon subtraction residual.**
   For any unit $q \in R^\times$ in a commutative ring $R$, the backward
   step $\hbar_q = 1 - q^{-1}$ and two-sided Hecke step $h_q = q - q^{-1}$
   satisfy $h_q = (q + 1)\hbar_q$ and the bar-symmetric chord factorization

   $$
     q\,\hbar_q^{2} = q + q^{-1} - 2.
   $$

   Over any field $F$, let $\mathfrak{m}_\mu(q, v) = v / \hbar_q^{2}$ and, for an
   arbitrary offset $k_{\mathrm{sub}} \in F$, let
   $\mathfrak{m}_p(q, v; k_{\mathrm{sub}}) = 2\,\mathfrak{m}_\mu(q, v)\,F_{\mathrm{Bor}}(q) - k_{\mathrm{sub}}$
   with $F_{\mathrm{Bor}}(q) = \mathrm{tr}_M(\beta_{\mathrm{Bor}})\,[3]_q! / q^{3}$.
   Whenever $\mathfrak{m}_p(q, v; k_{\mathrm{sub}}) = r_p$ and a comparison pair
   $(r_p, r_\mu)$ satisfies $2\,r_\mu\,F_{\mathrm{Bor}}(q) - k_{\mathrm{req}} = r_p$, the
   muon discrepancy obeys the exact identity

   $$
     2\bigl(\mathfrak{m}_\mu(q, v) - r_\mu\bigr)F_{\mathrm{Bor}}(q)
     = k_{\mathrm{sub}} - k_{\mathrm{req}},
   $$

   and, when $2 \neq 0$ in $F$, $r_\mu \neq 0$ and $F_{\mathrm{Bor}}(q) \neq 0$, the
   relative muon discrepancy equals

   $$
     \frac{\mathfrak{m}_\mu(q, v) - r_\mu}{r_\mu}
     = \frac{k_{\mathrm{sub}} - k_{\mathrm{req}}}{2\,r_\mu\,F_{\mathrm{Bor}}(q)}.
   $$

   No value of the offset is assumed. The core proton functional
   $2\bigl(\mathfrak{m}_\mu F_{\mathrm{Bor}} - 6\bigr)$ is the instance
   $k_{\mathrm{sub}} = 12$, a selected value
   ([offset-12 instance](#rem:proton-muon-subtraction-offset-twelve-instance)).

2. **All-orders formal $\widehat{A}$-genus carrier factorization.**
   In the formal power series ring $\mathbb{Q}[[X]]$ with $q(X) = \exp(X)$,
   $q(X)^{-1} = \exp(-X)$, and $\hbar_q(X) = 1 - \exp(-X)$, define the
   reciprocal squared $\widehat{A}$-genus series

   $$
     \widehat{A}(X)^{-2}
     = \sum_{k \ge 0} \frac{2}{(2k + 2)!}\,X^{2k}
     = 1 + \frac{1}{12}X^{2} + \frac{1}{360}X^{4} + \frac{1}{20160}X^{6} + \cdots
   $$

   and its multiplicative inverse
   $\widehat{A}(X)^{2} = (\widehat{A}(X)^{-2})^{-1} \in \mathbb{Q}[[X]]$. Then
   to all orders in $\mathbb{Q}[[X]]$,

   $$
     \bigl(q(X)\,\hbar_q(X)^{2}\bigr)\,\widehat{A}(X)^{2} = X^{2},
   $$

   with low-degree Bernoulli coefficients

   $$
     \widehat{A}(X)^{2}
     = 1 - \frac{1}{12}X^{2} + \frac{1}{240}X^{4} - \frac{1}{6048}X^{6} + \cdots .
   $$

   Moreover, in any commutative ring $R$ equipped with a divided-power
   sequence $\gamma : \mathbb{N} \to R$ ($\gamma_0 = 1$ and
   $\gamma_m \gamma_n = \binom{m+n}{m}\gamma_{m+n}$), the cleared-denominator
   product of $2(\gamma_2 + \gamma_4 + \gamma_6 + \gamma_8)$ with
   $210\gamma_0 - 35\gamma_2 + 21\gamma_4 - 25\gamma_6$ equals
   $420\gamma_2 = 210\gamma_1^{2}$ in degree $2$ and vanishes identically in
   degrees $4$, $6$, and $8$.

3. **Site-versus-bond factor-$2$ handshaking.**
   Let $V$ be a finite linearly ordered vertex set and $w : V \to V \to R$ a
   symmetric loopless bond weight ($w(v, v) = 0$ and $w(u, v) = w(v, u)$ for
   all $u, v \in V$) valued in a commutative ring $R$. Summing incident bond
   weights over all sites counts every unordered bond $\{u < v\}$ with exact
   multiplicity $2$:

   $$
     \sum_{u \in V} \sum_{v \in V} w(u, v)
     = 2 \sum_{u < v} w(u, v).
   $$

   In particular, if every site carries constant incident bond load $d \in R$,
   then $|V|\cdot d = 2 \sum_{u < v} w(u, v)$. On the polyhedral side, two
   regular ideal octahedra decompose into $2 \times 4 = 8$ quarter-octahedral
   tetrahedra while the figure-eight complement decomposes into $2$ regular
   ideal tetrahedra, and the double-Borromean braid $((\sigma_0\sigma_1^{-1})^{3})^{2}$
   carries $2 \times 6 = 12$ crossings.

4. **$H_3(q)$ Iwahori--Hecke Plancherel partition and bar duality.**
   Over any field $F$ with $q \neq 0$ and $(1 + q)(1 + q + q^{2}) \neq 0$,
   the generic-degree Plancherel weights of the asymmetric Iwahori--Hecke
   algebra $H_3(q)$ ($(T_i - q)(T_i + 1) = 0$),

   $$
     P_{(3)}^{\mathrm{Iw}}(q) = \frac{1}{(1 + q)(1 + q + q^{2})},
     \qquad
     P_{(2,1)}^{\mathrm{Iw}}(q) = \frac{q}{1 + q + q^{2}},
     \qquad
     P_{(1^3)}^{\mathrm{Iw}}(q) = \frac{q^{3}}{(1 + q)(1 + q + q^{2})},
   $$

   satisfy the partition of unity and bar-inversion duality

   $$
     P_{(3)}^{\mathrm{Iw}}(q) + 2\,P_{(2,1)}^{\mathrm{Iw}}(q) + P_{(1^3)}^{\mathrm{Iw}}(q) = 1,
     \qquad
     P_{(1^3)}^{\mathrm{Iw}}(q^{-1}) = P_{(3)}^{\mathrm{Iw}}(q),
   $$

   and at $q = 1$ (when $2 \neq 0$ and $3 \neq 0$ in $F$) all four
   one-dimensional weights $P_{(1^3)}^{\mathrm{Iw}}(1)$,
   $P_{(1^3)}^{\mathrm{quad}}(1) = 1/\bigl((1+1)(1+1+1)\bigr)$,
   $1/[3]_1!$, and $P_{(3)}^{\mathrm{Iw}}(1)$ equal $1/|S_3| = 1/6$.

**Comparison with experiment**

Physics enters when $(r_p, r_\mu)$ are set to CODATA 2022 \cite{codata2022} mass ratios and
nuclear bond counts are compared with AME2020 \cite{ame2020} binding energies, with no
fitted parameters beyond $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$ ([calibration inputs](#rem:calibration-inputs)) and the
fitted offset $12$ in the proton pin below, which is labelled as fitted until it is derived.
Solving $2\bigl(\mathrm{Vol}(4_1)/\hbar_q^{2}\bigr)F_{\mathrm{Bor}}(q) - 12 = m_p/m_e$
with $\mathrm{Vol}(4_1) \approx 2.0298832128$ ([connector monodromy](#rem:vol41-from-connector))
determines $q_0 \approx 1.10997858275138$. At this $q_0$, the Bring--Schwinger
Form B cubic yields $\alpha_{\mathrm{EM}}^{-1}(q_0) \approx 137.035999127$
($-0.37\;\mathrm{ppb}$ from CODATA 2022), while the active discrete carrier
gives $\mathfrak{m}_\mu(q_0) \approx 206.76832637$, which exceeds CODATA 2022
$m_\mu/m_e \approx 206.7682827(46)$ by $+211.21\;\mathrm{ppb}$ ($+9.49\sigma$).
By Item 1 at the selected offset $k_{\mathrm{sub}} = 12$
([offset-12 instance](#rem:proton-muon-subtraction-offset-twelve-instance)),
exact reconciliation at $q_0$ corresponds to
$12 - k_{\mathrm{req}} \approx 3.9034 \times 10^{-4}$
($k_{\mathrm{req}} \approx 11.99960966$).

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
