The QOU framework requires three calibration inputs from experiment, denoted $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$: the leptonic mass scale $m_e$ ($\mathrm{Cal}_e$), the :refterm[neutron]{#categorical-neutron} $\beta$-sector bar-skew channel $P_{\mathrm{skew}}^{\beta}$ ($\mathrm{Cal}_q$), and the pion-sector bar-even channel $P_{\mathrm{avg}}^{\pi}$ ($\mathrm{Cal}_\pi$). Their numerical proxies are $m_e$, the dimensionless ratio $m_{\mathfrak{p}}/m_e$ (which pins $q_0$; the alternative pin $m_\mu/m_e$ is on hold), and $m_\pi$. These inputs match the three real degrees of freedom of the sign-twisted first cohomology $H^1(\mathrm{Bring}) = 2(W \otimes \mathrm{sgn})$. All other masses, binding energies, Q-values, and coupling constants are predictions. $\mathfrak{Q}_\beta = P_{\mathrm{skew}}^{\beta}$ serves as the $\mathrm{Cal}_q$ proxy, providing a calibration cross-check against the Convention U-1 candidate backup hadronic energy scale $\mathfrak{E}_0$ ([energy scale $E_0$ and the Planck time](../nuclear-interactions/energy-scale-planck.md)).

**The three inputs**

| Input (proxy) | Calibration | Canonical observable | What it fixes | Rel. precision |
|-------|:--:|-------|--------------|:-:|
| $m_e = 0.51099895069 \pm 0.00000000016$ MeV | $\mathrm{Cal}_e$ | $m_e$ (leptonic mass scale) | the MeV unit + cohomological period | $3.1 \times 10^{-10}$ |
| $m_{\mathfrak{p}} / m_e = 1836.152673426 \pm 0.000000032$ | $\mathrm{Cal}_q$ | $P_{\mathrm{skew}}^{\beta}$ ($n$ $\beta$-sector bar-skew channel) | aether $q_0$ ($W$-plane modulus) | $1.7 \times 10^{-11}$ |
| $m_\pi = 139.57039 \pm 0.00018$ MeV | $\mathrm{Cal}_\pi$ | $P_{\mathrm{avg}}^{\pi}$ (pion-sector bar-even channel) | orthogonal meson scale ($\mathrm{Vol}(\mathrm{Hopf})=0$) | $1.3 \times 10^{-6}$ |

> **$\mathrm{Cal}_q$ cross-check (not a separate input).** The free-neutron
> $\beta$-decay Q-value $\mathfrak{Q}_\beta(n) = \hbar/P_{\mathrm{skew}}^{\beta}
> = 0.78233355931 \pm 0.00000038$ MeV is the **proxy for $\mathrm{Cal}_q$**. The
> candidate hadronic energy scale $\mathfrak{E}_0$ (backup to the Convention U-1
> class unit $m_e/f$; see [energy scale $E_0$ and the Planck time](../nuclear-interactions/energy-scale-planck.md))
> is built from $(m_e, q_0)$ with no fourth calibration input; $\mathfrak{Q}_\beta$ computed from $q_0$ is scored at
> $0.3254$ MeV ($-58.40\%$), the $T^3$ weight split of the Markov trace at
> $z = q_0^3/(q_0^2+1)$ on the $\gamma\gamma$ base $V^3 = (\sigma_0\sigma_1^{-1})^3$
> ([Symbolic $Q$-value of free neutron decay](../nuclear-interactions/neutron-qvalue-symbolic.md)).
> The same trace on the nucleon difference $\Delta$ gives $0.4491$ MeV
> ($-42.59\%$; $0.4447$ MeV with the order-zero $\mathfrak{E}_0$), kept as
> an unscored comparison. Either way it is a cross-check, not a
> fourth calibration.

The $\mathrm{Cal}_q$ input is a **dimensionless ratio**. It fixes $q_0$
as the root $q > 1$ of the [proton relation](#def:three-calibration-discipline)

$$
\frac{m_{\mathfrak{p}}}{m_e} \;=\; \frac{2\,\mathrm{Vol}(4_1)}{\hbar_q^2}\,F_{\mathrm{Bor}}(q) - 12 .
$$

This relation is a **calibration**, not a derivation: it is the equation solved for $q_0$ under $\mathrm{Cal}_q$. The integer $12$ in it is a fitted input, and the factor $2$ and the normaliser of $F_{\mathrm{Bor}}$ are readings.

Here
$\mathrm{Vol}(4_1) \approx 2.0299$ is the topological constant
(hyperbolic volume of the figure-eight knot),
$\hbar_q = (q-1)/q$, and $F_{\mathrm{Bor}}$ is the
[Borromean observable](#meqou-foundations:def:f-bor-borromean-observable) of the proton's word.  No units are involved.

The muon ratio gives an alternative pin, which is on hold: the **leading-order aether-truncation** of the canonical operator-valued mass formula,

$$
\frac{m_\mu}{m_e} \;\stackrel{\text{LO}}{=}\; \frac{\mathrm{Vol}(4_1)}{\hbar_q^2} .
$$

It does not come from the muon word: the muon closes to $T(2,4)$ and $4_1$ is the neutral word, and no result in this paper derives the relation.

> **Aether density refinement.**
> The dimensional factor $1/\hbar_q^2$ forms the leading-order scalar aether density.
> The canonical operator-valued form replaces it with the
> Wedderburn-graded expansion. The Skein form closes $m_\mu/m_e = 206.77$ because it evaluates the Kashaev $q \to 1$ limit (the hyperbolic volume $\mathrm{Vol}(4_1)$), dressed by the scalar $1/\hbar_q^2$. The lepton-sector factor $\xi_\ell(q)$ that replaces $1/\hbar_q^2$ remains open.

The $\mathrm{Cal}_e$ input ($m_e$, listed first in the table above) sets the **leptonic mass scale**, the
conversion from dimensionless natural units to MeV.  The
electron is a natural anchor: it is the lightest charged
lepton, its mass in MeV is known to $3.1 \times 10^{-10}$ relative
uncertainty (at the CODATA 2022 eV-conversion limit shared with the
proton mass in MeV \cite{codata2022}), and its brane tower is computable
from $q_0$ alone:

$$
  m_e(\text{natural})
  =
  \frac{\mathrm{Li}_2(q^{-2})}{\hbar_q^2}
  \approx  112
$$

where $\mathrm{Li}_2(q^{-2}) = \sum_{n=1}^{\infty} q^{-2n}/n^2$
converges in $\sim 20$ terms.  The conversion factor is then
$m_e(\text{MeV}) / m_e(\text{natural}) \approx 4.57 \times 10^{-3}$ MeV.

**$\mathrm{Cal}_q$ realization: the hadronic energy scale $\mathfrak{E}_0$ and
the $\mathfrak{Q}_\beta$ cross-check.** ($\mathrm{Cal}_\pi$ proper is the meson scale
$m_\pi$; see below.) Under Convention U-1 ([energy scale $E_0$ and the Planck time](../nuclear-interactions/energy-scale-planck.md)), the leptonic inputs ($m_e$, $q_0$) define a
candidate backup hadronic scale in two forms: the order-zero value
$\mathfrak{E}_0^{(N=0)} = m_e/(q_0(q_0-1)) \approx 4.186$ MeV and the tower-summed
$\mathfrak{E}_0^{\text{full}} = \mathfrak{E}_0^{(N=0)}/(1-\hbar_q^2)
\approx 4.228$ MeV ([beta-decay energy scale](../nuclear-interactions/beta-decay-energy-scale.md)). The free neutron $\beta$-decay Q-value
provides a cross-check ratio for $\mathfrak{E}_0$:

$$
  \mathfrak{E}_0^{(\text{cal})}
  =
  \frac{\mathfrak{Q}_\beta(n)}{|\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p})|}
  =
  \frac{0.78233}{h(q^4+1)/(2q(q^2+1))}
  \approx  7.364 \text{ MeV},
$$

where $\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p})$ is the convention-D Markov trace of the
neutron–proton difference ([in characters](#prop:deuteron-binding-dressing-proton-net)).
The free neutron is the simplest hadronic decay: one
crossing change ($\mathfrak{d} \to \mathfrak{u}$) inside
one nucleon, no nuclear environment. Once $\mathfrak{E}_0$ is chosen under Convention U-1, every $\mathfrak{E}_0$-scaled decay amplitude is determined without introducing a fourth empirical parameter.

**$\mathfrak{Q}_\beta$ cross-check gap.**
The candidate backup values fall short of the cross-check ratio: $\mathfrak{E}_0^{(N=0)}$ by $-43.2\%$ and $\mathfrak{E}_0^{\text{full}}$ by $-42.6\%$. The tower factor $1/(1-\hbar_q^2)$ moves the value by about $1\%$ and does not close the factor $1.76$. This is an explicit open residual.

**Necessity of exactly three inputs**

The Lagrangian endomorphism $\Phi \in \mathrm{End}_{\mathbf{C}}(A)$
([categorical action](#meqou-foundations:def:categorical-action)) lives in a
vector space of dimension $\dim \mathrm{End}(A) = (\dim A)^2$.
For $H_3(R, q)$ this is $6^2 = 36$ in principle.  The on-shell
constraint $\star_q F_\nabla = F_\nabla$
([instanton on-shell](#meqou-foundations:rem:instanton-on-shell)) and gauge
invariance $\mathrm{Hom}(\emptystrand, \mathrm{Ad}(A)) = 0$
([observability](#meqou-foundations:def:quantum-observable-universe)) eliminate
all but three real parameters:

1. **The deformation parameter $q$.**  This is the single
   continuous parameter of the Iwahori--Hecke algebra $H_n(R, q)$.
   It controls all dimensionless ratios: mass ratios, coupling
   constants, crossing asymmetries.  The observability condition
   forces $q \neq 1$ (otherwise $\mathrm{Ad}(A)$ has invariants),
   and the Descartes condition $\chi_{\mathrm{eu}}(M_0) = -6$ constrains $q$ to
   a one-parameter family, but does not fix a specific value.
   The value $q_0 \approx 1.110$ is fixed by one dimensionless
   measurement.

2. **The leptonic mass scale.**  The categorical mass
   $\mathfrak{m}(\varrho) = \mathrm{tr}_M(\rho(\beta))$
   ([categorical mass as Markov trace](#meqou-geometry-and-mass:prop:categorical-mass-markov))
   is dimensionless and signed at the categorical level.
   Trace positivity gives $\mathrm{tr}_M(x^* x) \geq 0$, not
   $\mathrm{tr}_M(x) \geq 0$ for a braid element $x$, so the sign of
   $\mathfrak{m}(\varrho)$ at $q_0$ is a property of the particular
   $T_w$, not a consequence of positivity.  Converting to physical units (MeV)
   requires one mass measurement.  The electron mass sets this
   scale, analogous to the speed of light $c$ and Planck's
   constant $\hbar$ in the Standard Model.

3. **The orthogonal meson scale ($\mathrm{Cal}_\pi = P_{\mathrm{avg}}^{\pi}$, proxy
   $m_\pi$).**  The brane tower converts the single-level Hecke
   algebra to full particle masses, but the meson sector carries an
   orthogonal class ($\mathrm{Vol}(\mathrm{Hopf})=0$)
   independent of $(m_e, q_0)$, and the charged-pion mass $m_\pi$ fixes
   it (SDP-validated). The hadronic $\beta$-decay scale $\mathfrak{E}_0$
   (backup to the Convention U-1 class unit $m_e/f$) is built from
   $(m_e, q_0)$ with zero new empirical inputs and cross-checked by
   $\mathfrak{Q}_\beta$ (the $\mathrm{Cal}_q$ proxy), so it is not a fourth
   independent input. The three inputs correspond to the three
   physical sectors: shape ($q$, via $P_{\mathrm{skew}}^{\beta}$ / $\mathrm{Cal}_q$),
   leptonic size ($m_e$ / $\mathrm{Cal}_e$), meson scale ($m_\pi$ / $\mathrm{Cal}_\pi$).

No further parameters exist because:
- The knot-particle dictionary is **determined by $\chi = -6$**:
  exactly 6 embeddable torus knots, no choice
  ([cohomological embedding](#meqou-geometry-and-mass:prop:cohomological-embedding)).
- The crossing weights $q$ and $-q^{-1}$ are **eigenvalues of
  the $R$-matrix**, determined by $q$ alone.
- The typed crossing operators $C(f_i, f_j; \sigma_k)$ are
  **determined by the Hecke relation and quark flavors**, no
  free parameters
  ([typed crossing operator](#def:typed-crossing-operator)).
- The Markov trace $\mathrm{tr}_M$ is **unique** (up to the
  Markov parameter $z$, which is determined by $q$) by Schur
  orthogonality.

**Predictions from the three inputs**

**From $q_0$ alone (dimensionless):**
- Lepton mass ratios: $m_\tau/m_e$, $m_\tau/m_\mu$
- Hecke amplitude: $h = q - q^{-1} \approx 0.209$
- Crossing asymmetry: $q/q^{-1} \approx 1.231$ (matter/antimatter)
- Neutron-proton splitting structure: $m_n - m_p \propto \mathcal{S}_{\mathfrak{d}\mathfrak{d}} - \mathcal{S}_{\mathfrak{u}\mathfrak{u}}$
- Pair production polarisation selection rule (a model statement; tree-level QED gives nonzero pair production for parallel linear polarisations, so this is not a successful prediction)
- All NF decompositions and operator selection weights

**From $q_0$ + $m_e$ (in MeV):**
- Muon mass: $m_\mu = m_e \times \mathrm{Vol}(4_1)/\hbar_q^2$
  (:refterm[selected]{#meqou-annexes:estimate-status-selected}, by the choice in the [lepton relation](#meqou-empirics:def:muon-lepton-relation); at the proton pin it is
  $211$ ppb above the measured value)
- Proton mass: not a prediction, since $m_{\mathfrak{p}}/m_e$ is the $\mathrm{Cal}_q$ input; the Skein pair
  formula with dressed quark masses would be a cross-check (tractable computation)
- Neutron mass: $m_n = m_p + \mathfrak{Q}_\beta$ (Hecke engine)
- Deuteron binding energy: $\Delta E_D \approx 2.224$ MeV
- Beta decay Q-values: 6 benchmarks at 4.4% MAE
- Nuclear shell structure and magic numbers
- Half-life predictions

**Structurally predicted:**
- Neutron-proton splitting: $m_n - m_p$ from crossing pair
  isolation (categorical, no calibration beyond $q_0$), verified
  against CODATA \cite{codata2022}
- Q-value ratios: dimensionless, from $q_0$ alone
- Shell structure and magic numbers: from transfer matrix
  eigenvalues at $q_0$

**Open (concrete computation, not conceptual gap):**
- Dressed quark mass $\mu_\mathfrak{u}$ from $q_0$ alone:
  requires Skein resolution of Borromean braid ($\leq 729$ terms,
  each requiring a hyperbolic volume computation)
- Binding energy per nucleon $B/A$: same Skein resolution approach

**Comparison with the Standard Model**

The Standard Model has nineteen free parameters if the neutrinos are massless. Adding neutrino masses and lepton mixing raises the count to twenty-six, and twenty-six is the count used throughout this paper ([parameter register](#meqou-foundations:tbl:intro-sm-26-parameters)). Every one of them is an input that the Standard Model does not explain.

The framework starts from fewer numbers because three kinds of quantity that the Standard Model chooses are here not chosen at all. First, the particle content is topological: it comes from the Euler characteristic $\chi = -6$ of the Bring surface $\Sigma_4$, so the list of species is not a free choice. Second, mass ratios are values of the Markov trace $\mathrm{tr}_M$, so a ratio is computed rather than measured; the ratio $m_{\mathfrak{p}}/m_e$ is the exception, a calibration and not a computed ratio. Third, couplings are eigenvalues of the $R$-matrix of the Iwahori--Hecke algebra $H_n(R, q)$, so they are fixed once $q$ is fixed. In the same way, mixing angles are meant to arise as Clebsch--Gordan coefficients of the knot eigenbasis.

What remains is a single dimensionless ratio and two scales: the three calibration inputs above. How far each of the twenty-six parameters has actually been derived from them is recorded sector by sector in the parameter register; several sectors, including quark and lepton mixing, are still open.

This gives the framework a sharp test. Its claim is that three calibrations suffice. Any observable that needs a fourth calibration would falsify it.
