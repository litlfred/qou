| ID | Canonical observable | canonical proxy | What it fixes | DOF of $H^1 = 2(W \otimes \mathrm{sgn})$ |
|----|-----------|-------------|--------------|-------------------|
| **$\mathrm{Cal}_e$** | $m_\mathfrak{e}$ (leptonic mass scale, order $h^0$) | :refterm[electron]{#electron-knot} mass (Penning trap) | the dimensional unit | $W$-plane scale |
| **$\mathrm{Cal}_q$** | $P_{\mathrm{skew}}^{\beta}$ (:refterm[neutron]{#categorical-neutron} $\beta$-sector bar-skew channel, order $h^2$) | $\mathfrak{Q}_\beta = P_{\mathrm{skew}}^{\beta}$; the modulus is overdetermined, pinned most precisely by $m_{\mathfrak{p}}/m_\mathfrak{e}$ through the [proton relation](#def:three-calibration-discipline) | :refterm[aether]{#meqou-annexes:aether} $q_0$ | $W$-plane modulus |
| **$\mathrm{Cal}_\pi$** | $P_{\mathrm{avg}}^{\pi}$ (pion-sector bar-even channel, order $h^3$) | charged-pion mass $m_\pi$ (PDG \cite{pdg2024}); independent of $(m_\mathfrak{e}, q_0)$ via $\mathrm{Vol}(\mathrm{Hopf})=0$ | :refterm[meson]{#categorical-meson} scale | orthogonal class |

All three are the three real degrees of freedom of the single $H^1 = 2(W \otimes \mathrm{sgn})$
(rank-2 $W$-plane scale + modulus, plus one orthogonal class: $2+1=3$),
**not** three distinct degrees $H^0/H^1/H^2$.

The three canonical inputs are **weak-sector observables**: a leptonic
mass scale and two bar-parity channels $(m_\mathfrak{e}, P_{\mathrm{skew}}^{\beta},
P_{\mathrm{avg}}^{\pi})$, entering at successive orders $h^0, h^2, h^3$. A reading pairs each input with the scale of one gauge force: $m_\mathfrak{e}$ with $\alpha_{\mathrm{EM}}$ sets the electromagnetic scale, $P_{\mathrm{skew}}^{\beta}$ carries the Fermi constant and so the weak scale, and the pion channel carries the strong scale through the pion decay constant $f_\pi$; the ALPHA lattice determination fixes $\alpha_s$ from the pion and kaon decay constants $f_\pi$, $f_K$ \cite{bruno2017-qcd-lambda3}; the pion mass alone cannot, since $m_\pi^2$ is proportional to the light-quark masses \cite{gellmannoakesrenner1968}. This pairing is a reading, not a derived result: the strong leg needs a derived $\Lambda_{\mathrm{QCD}}/f_\pi$, which the framework does not yet supply. They
are read off their most precisely measured **proxies**: the masses
$m_\mathfrak{e}$, $m_\pi$ and the $Q$-value $\mathfrak{Q}_\beta =
\hbar/P_{\mathrm{skew}}^{\beta}$. $m_\mathfrak{e}$ sets the unit, so the
(dimensionless) modulus $q_0$ is pinned by the :refterm[proton]{#categorical-proton}
ratio $m_{\mathfrak{p}}/m_\mathfrak{e}$, the proxy for $\mathrm{Cal}_q$. The
relation $m_\mu/m_\mathfrak{e} = \mathrm{Vol}(4_1)/\hbar_q^2$, with
$\hbar_q = 1-q_0^{-1}$, is an alternative pin, which is on hold.

$\mathfrak{Q}_\beta$ is the measured proxy for $\mathrm{Cal}_q$, a calibration cross-check
([calibration inputs](#rem:calibration-inputs)). Because the modulus is overdetermined,
$\mathfrak{Q}_\beta$ and the ratios $m_{\mathfrak{p}}/m_\mathfrak{e}$ and $m_\mu/m_\mathfrak{e}$ are
alternative handles on the *same* $\mathrm{Cal}_q$: whichever is used to pin $q_0$,
the others become cross-check predictions. With the proton ratio as the
pin, the muon ratio is a $9.5\sigma$ cross-check. The two pins belong to
the same $H^1$ datum, so neither is a fourth calibration.

*The three inputs are independent: one dimensionless ratio plus two
dimensional scales. They align to the three (co)homological degrees
of freedom that survive on-shell quotient by
$\star_q F_\nabla = F_\nabla$ and gauge invariance
$\mathrm{Hom}(\emptystrand, \mathrm{Ad}(A)) = 0$ —
namely the three Wedderburn blocks (sym, std, alt) of
$H_3(R, q)$ ([three parameters from Wedderburn](#meqou-foundations:prop:hecke-three-strand-wedderburn)).*

**Allowed substitutions**

- $q_0$ is a canonical constant *only* via $\mathrm{Cal}_q$; downstream compute
  must carry $q_0$ symbolically as long as possible and substitute
  the $\mathrm{Cal}_q$ exact algebraic values at the final reporting step.
- $\mathfrak{E}_0$ has two Convention U-1 candidate backup forms (built from
  $(m_e, q_0)$ with no fourth empirical input; see [energy scale $E_0$ and the Planck time](../nuclear-interactions/energy-scale-planck.md))
  and one CODATA \cite{codata2022}
  cross-check, with the two candidate forms related by the full-tower factor $1/(1-\hbar_q^2)$:
    - $\mathfrak{E}_0^{(N=0)} = m_e/(q_0(q_0-1)) \approx 4.186$ MeV
      (order-zero backup, $\mathrm{Cal}_e$ + $\mathrm{Cal}_q$ only),
    - $\mathfrak{E}_0^{\text{full}} = \mathfrak{E}_0^{(N=0)}/(1-\hbar_q^2) \approx 4.228$ MeV
      (tower-summed backup, $\mathrm{Cal}_e$ + $\mathrm{Cal}_q$ only),
    - $\mathfrak{E}_0^{(\text{cal})} = \mathfrak{Q}_\beta(n)/|\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p})| \approx 7.364$ MeV
      ($\mathrm{Cal}_q$ cross-check via CODATA).
  See the [notation register](../../meqou-annexes/notation/notation-register.md) energy
  row and the [collisions note](../../meqou-annexes/notation/notation-collisions.md)
  for the convention $\mathfrak{E}_0 \neq \mathfrak{Q}_\beta(n)$ (they differ by
  the dimensionless factor $1/|\mathrm{tr}_M(\mathfrak{n} - \mathfrak{p})| \approx 9.41$).
- $m_e$ enters as the unique dimensional bridge from $\mathbb{Q}(q_0)$
  to MeV.

**Forbidden substitutions**

The framework forbids:

- *Free parameters* beyond $\mathrm{Cal}_e$, $\mathrm{Cal}_q$, $\mathrm{Cal}_\pi$.
- *Coefficient fits* to AME \cite{ame2020}, CODATA, PDG, or any external dataset
  (e.g. "ad hoc" or "approx" tags on Bethe-Weizsäcker coefficients
  must be derived to symbolic $\mathbb{Q}(q_0)$ form, not retained
  as fits).
- *Numerological substitutions* (e.g. magic numbers
  $\{2, 8, 20, 28, 50, 82, 126\}$ asserted as data; they must be
  derived from Bring's surface period structure or the BB / LR
  homological framework).
- *A second pinning of $q_0$*. The aether uncertainty floor
  $\delta q_0$ propagated from CODATA $m_\mu/m_e$ is a $\mathrm{Cal}_q$ cross-check;
  it may not be supplemented by independent fits to $m_e$, $m_\mu$,
  $m_\tau$, or any other mass.
- *A second hadronic scale*. $m_{\pi^{\pm}}$ is the $\mathrm{Cal}_\pi$ proxy; the
  candidate hadronic energy scale $\mathfrak{E}_0$ is formed from $\mathrm{Cal}_e$ + $\mathrm{Cal}_q$
  under Convention U-1 without a fourth empirical input,
  and $\mathfrak{Q}_\beta(n)$ is the $\mathrm{Cal}_q$ proxy; neither is an
  independent fourth input. Apart from the ratio
  $m_{\mathfrak{p}}/m_e$ that pins $q_0$, the proton mass, the neutron mass
  and all nuclear binding energies must be derived from
  $\{m_e, q_0, m_{\pi^{\pm}}\}$, not introduced as inputs.

**(Co)homological alignment**

The Wedderburn-Artin decomposition
$H_3(R, q) \cong M_1^{\mathrm{sym}} \oplus M_2^{\mathrm{std}} \oplus M_1^{\mathrm{alt}}$
gives three independent block characters $\chi_\lambda$ for
$\lambda \in \{(3), (2,1), (1^3)\}$, with degrees $1, 2, 1$. The
three on-shell parameters of the categorical action survive as the
three independent traces $\mathrm{tr}_\lambda$, one per block.

The calibration map is:

| Wedderburn block | Calibration | Role |
|------------------|-------------|------|
| $\mathrm{alt}$ ($\lambda = (1^3)$) | $\mathrm{Cal}_q$: $P_{\mathrm{skew}}^{\beta}$ (proxy $m_{\mathfrak{p}}/m_e$) $\mapsto q_0$ | Sets the deformation scale (alt is the "antisymmetric" / antimatter channel; $q_0 = 1$ collapses it). |
| $\mathrm{std}$ ($\lambda = (2,1)$) | $\mathrm{Cal}_e$: $m_e$ | Sets the leptonic mass quantum (std is the 2-dimensional "matter" channel where $\mathrm{tr}_M(\sigma_i\sigma_j) = z^2$). |
| $\mathrm{sym}$ ($\lambda = (3)$) | $\mathrm{Cal}_\pi$: $P_{\mathrm{avg}}^{\pi}$ (proxy $m_{\pi^{\pm}}$) | Sets the chiral / Goldstone scale (sym is the "all crossings positive" / hadronic channel). The pion mass is the pseudo-Goldstone boson of broken chiral $\mathrm{SU}(2)_A$; its mass encodes the chiral condensate $\langle\bar{q}q\rangle^{1/3} \approx 240\;\mathrm{MeV}$ which is absent from $(m_e, q_0)$. $\mathfrak{Q}_\beta(n)$ is the measured proxy for $\mathrm{Cal}_q$, a calibration cross-check ([calibration inputs](#rem:calibration-inputs)). |

This is the meaning of "aligned to (co)homology": the three
calibrations correspond bijectively to the three irreducible
characters of $H_3(R, q)$, which are the three cohomology classes
that survive the on-shell / gauge-invariance quotient. The
framework is rigid in this sense: increasing or decreasing the
number of calibrations would require deforming the categorical
aether to a different on-shell quotient, which would no longer
satisfy the QOU axioms.

**Comparison with the Standard Model**

How these three calibrations stand against the twenty-six free parameters of the Standard Model, and why a fourth calibration would falsify the framework, is explained in [calibration inputs](#rem:calibration-inputs).

**General QOU calibration count and BSM benchmarks**

Beyond the Standard Model on Bring's curve, any Quantum Observable Universe with $k_{\mathrm{conf}}^{(\text{light-quark})}$ unbroken asymptotically free gauge sectors carrying light fundamental matter and $m_{\mathrm{irr}} \ge 1$ distinct $G$-isotypic irreducible Hodge blocks on $H^1(\Sigma_g; \mathbb{R})$ obeys

$$
  N_{\mathrm{cal}}(\mathrm{QOU}) \;=\; 2 + k_{\mathrm{conf}}^{(\text{light-quark})} + (m_{\mathrm{irr}} - 1).
$$

Once $\mathrm{Cal}_q$ fixes $q > 1$, the single deformation parameter locks the chiral lepton Koszul determinant $(1 - q^{-1})^2$, the self-dual shift-Laplacian $K_{W,W^*} = [2]_q - 2$, the photon-twisted Koszul determinant $[3]_q = 3 + K_{W,W^*}([2]_q + 2)$, and the Higgs residual excess $[3]_q^2 - 9 = K_{W,W^*}([2]_q + 2)([3]_q + 3)$ simultaneously across $(V, W, W^*)$, so only light-quark confinement cusps ($\mathrm{Vol}(\mathrm{Hopf}) = 0$) and additional $G$-isotypic Hodge blocks add independent calibrations:

| QOU Architecture | $k_{\mathrm{conf}}^{(\text{light-quark})}$ | $m_{\mathrm{irr}}$ | $N_{\mathrm{cal}}$ | Structural Shift vs SM + Bring |
|---|---:|---:|---:|---|
| Pure non-confining QOU on Bring | $0$ | $1$ | $2$ | Universal floor ($\mathrm{Cal}_{\mathrm{unit}}, \mathrm{Cal}_q$ only) |
| **Standard Model + Bring ($\mathrm{Aut} = S_5$)** | **$1$** | **$1$** | **$3$** | **Strict confining minimum ($N_{\mathrm{cal}} = 3 \iff k_{\mathrm{conf}} = m_{\mathrm{irr}} = 1$)** |
| **SM + Bring + pure Yang–Mills $\mathrm{SU}(7)_{\mathrm{dark}}$** | **$1$** | **$1$** | **$3$** | **$+0$ (pure YM has $n_{\text{light}} = 0$, no Hopf cusp)** |
| SM + Bring + light-quark dark QCD / technicolor | $2$ | $1$ | $4$ | $+1$ (second light-quark confining cusp) |
| SM + lower-symmetry surface ($2$ Hodge blocks) | $1$ | $2$ | $4$ | $+1$ (one extra relative Hodge-block modulus) |
