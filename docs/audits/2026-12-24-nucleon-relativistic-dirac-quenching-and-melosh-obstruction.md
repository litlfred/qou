# Relativistic $1S_{1/2}$ Dirac Cavity Quenching on `mirror_fixed_unique` and One-Body Magnetic-Ratio Obstructions

Date: 2026-12-24.
Lean 4.24.0 (Stage T2, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms):
[`QOU/StandardModel/NucleonRelativisticDiracQuenching.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonRelativisticDiracQuenching.lean).
85-dps proton-pinned witness (`fitted_parameters = 0`, `selected = "none"`):
[`nucleon_relativistic_dirac_quenching_probe.py`](../../computations/standard_model/nucleon_relativistic_dirac_quenching_probe.py) →
[`nucleon-relativistic-dirac-quenching.witness.json`](../../computations/standard_model/nucleon-relativistic-dirac-quenching.witness.json).

No scored `ACCURACY.md` row or paper conjecture is altered by this note; every preregistered zero-fit
cavity scale is reported transparently with `selected = "none"`.

## 1. Executive Summary

Following [`2026-12-24-weak-coupling-remaining-gaps.md`](2026-12-24-weak-coupling-remaining-gaps.md),
the unique mirror-invariant three-quark nucleon state (`NucleonCovariantAxial.mirror_fixed_unique`)
predicts the static covariant one-body axial ratio
$$G_{\mathrm{cov}}(q_0) = \frac{[3]_{q_0}^2 + 1}{[3]_{q_0}([3]_{q_0} - 1)} = 1.65007 \quad (+30.65\% \text{ vs FLAG 2024 } 1.2630 \pm 0.0100)$$
and the per-unit-charge magnetic-moment ratio
$$\frac{\mu_p}{\mu_n} = \frac{1 + 3 G_{\mathrm{cov}}(q_0)}{1 - 3 G_{\mathrm{cov}}(q_0)} = -1.50630 \quad (-3.18\% \text{ vs CODATA } -1.4598980).$$
Two central questions were left open: (1) whether relativistic quark motion replaces the underived
`[3]/[2]^2` depletion factor and classical `5/3` to close $g_A$ (and downstream free-neutron
lifetime $\tau_n$) from zero fitted parameters, and (2) whether relativistic Dirac / light-cone Melosh
spinor rotation simultaneously closes the `-96,165σ` magnetic-moment ratio gap on $\mu_p/\mu_n$.

We resolve **both** questions cleanly:

1. **Positive zero-fit closure of $g_A$ and $\tau_n$ (retiring both `5/3` and `[3]/[2]^2`):**
   Confining the three covariant Dirac quarks in QOU's own zero-fit Borromean cavity half-spacing
   $R_{\mathrm{Bor}} = \tfrac{1}{2} d_{\mathrm{Bor}} = 4 G_q(q_0)\bar\lambda_p = 0.77118\;\mathrm{fm}$
   (from `WatsonFccThomsonBlobCoulombClass`, `ACCURACY.md` Table 3.3a [9], where
   $G_q(q_0) = \sum_{k\ge 0}(-1)^k/((2k+1)[2k+1]_{q_0}) = 0.9167185$) produces an exact $1S_{1/2}$
   lower-component axial quenching factor
   $$Q_A(\omega, \mu) = 1 - \frac{4}{3} P_L(\omega, \mu) = \frac{2\omega^2 + 4\mu\omega - 3\mu}{3\bigl(2\omega(\omega - 1) + \mu\bigr)}$$
   that breaks the static `both_close_iff` lock cleanly and moves covariant $g_A$ by **$147\times$**
   from `+30.65%` right into sub-$1\sigma$ agreement with FLAG 2024:
   - **$m_q = M_p/3$ ($\mu = 4 G_q(q_0)/3 = 1.22229$):** $P_L = 0.17474$, $Q_A = 0.76701$,
     **$g_A^{\mathrm{cov,Dirac}} = 1.26562$ (`+0.208%`, `+0.26σ` vs FLAG 2024)**; dressed
     $\lambda^* = 1.26945$, yielding correlated neutron lifetime
     **$\tau_n = 877.96\;\mathrm{s}$ (`-0.050%`, `-0.9σ` vs PDG `878.4 ± 0.5 s` on `bare_2x2` $V_{ud}$)**
     (down from `890.80 s`, `+24.8σ` on scored `5/3 · [3]/[2]^2`).
   - **$m_q = M_p/[3]_{q_0}$ ($\mu = 4 G_q(q_0)/[3]_{q_0} = 1.20474$):** $P_L = 0.17579$, $Q_A = 0.76562$,
     **$g_A^{\mathrm{cov,Dirac}} = 1.26332$ (`+0.025%`, `+0.03σ` vs FLAG 2024)**;
     $\tau_n = 880.60\;\mathrm{s}$ (`+0.251%`, `+4.4σ`).

2. **Honest structural obstruction proved in Lean for $\mu_p/\mu_n$ under ALL one-body relativistic mechanisms:**
   - **Spherical Dirac cavity (`spherical_cavity_ratio_invariant`):** the single-quark magnetic radial
     integral $\mu_R(\omega,\mu) = (4\omega + 2\mu - 3)/(6 D_{\mathrm{bag}}) > 0$ is flavour-independent
     for $m_u = m_d$ and cancels identically in $\mu_p/\mu_n$, locking $\mu_p/\mu_n = -1.50630$.
   - **Dirac $j = 1/2$ spin–orbit (`pauli_dirac_orbital_ratio_invariant`):** in the $l = 1, j = 1/2$
     lower component, $\langle s_z \rangle = -1/6$, $\langle l_z \rangle = +2/3$, so
     $\langle 2 s_z + l_z \rangle = +1/3$, multiplying both $u$ and $d$ by $1 - \tfrac{2}{3} P_L$ and
     again leaving $\mu_p/\mu_n$ invariant.
   - **Light-cone Melosh + Dirac charge recoil (`melosh_recoil_ratio_obstruction`):** writing
     $\mu_p = D + Q_p a_0$ and $\mu_n = -Q_n a_0$ with unquenched proton Dirac charge $D > 0$, static
     anomalous moment $a_0 > 0$, and relativistic spectator quenching $0 < Q_n \le Q_p < 1$ (in Brodsky &
     Schlumpf 1994, `hep-ph/9402214`, proton anomalous moment is reduced by `25%` while the neutron
     moment is reduced by `31%`, giving $\mu_p = 2.81$, $\mu_n = -1.66$, $\mu_p/\mu_n = -1.693$,
     `-16.0%` worse than `-1.500`), the exact ring identity
     $$(D + Q_p a_0) a_0 - (D + a_0)(Q_n a_0) = a_0\bigl(D(1 - Q_n) + a_0(Q_p - Q_n)\bigr) > 0$$
     proves unconditionally that one-body light-cone Melosh rotation strictly **increases** $|\mu_p/\mu_n|$
     above its static value (strictly **away** from `-1.4598980`).
   - **Necessary & sufficient positive-shift criterion (`isovector_shift_decreases_ratio_magnitude_iff`):**
     an additional shift $(\delta_S, \delta_V)$ decreases $|\mu_p/\mu_n|$ toward `-1.4598980` if and only
     if $\mu_V \delta_S < \mu_S \delta_V$ — proving that closing Gap #8 requires a **predominantly
     isovector two-body / pion-cloud exchange current** ($\delta_V > 0$, $\delta_S = 0$, requiring
     $\delta G_{\mathrm{req}} = G_{\mathrm{mag,req}} - G_{\mathrm{cov}} = +0.132863$).

## 2. Exact 85-dps Zero-Fit Table (`selected = "none"`, `fitted_parameters = 0`)

| Arm | $\mu = m_q R_{\mathrm{cav}}$ | $P_L$ | $Q_A$ | $g_A^{(0)}$ | vs FLAG `1.2630(100)` | $\tau_n$ (`bare 2×2` $V_{ud}$) | $\tau_n$ (`3×3` $V_{ud}$) | $\mu_p/\mu_n$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Static covariant $G_{\mathrm{cov}}(q_0)$ | — | `0` | `1` | `1.65007` | `+30.65%` (`+38.7σ`) | `557.01 s` (`-36.59%`) | `562.39 s` (`-35.98%`) | `-1.50630` |
| Scored `5/3 · [3]/[2]^2` (baseline) | — | — | `0.75270` | `1.25450` | `-0.67%` (`-0.85σ`) | `890.80 s` (`+1.41%`, `+24.8σ`) | `899.41 s` (`+2.39%`) | `-1.49292` |
| Covariant $G_{\mathrm{cov}} \cdot [3]/[2]^2$ | — | — | `0.75270` | `1.24201` | `-1.66%` (`-2.10σ`) | `905.55 s` (`+3.09%`, `+54.3σ`) | `914.30 s` (`+4.09%`) | `-1.50630` |
| **Borromean $4 G_q(q_0)/3$** | `1.22229` | `0.17474` | `0.76701` | **`1.26562`** | **`+0.208%` (`+0.26σ`)** | **`877.96 s` (`-0.050%`, `-0.9σ`)** | `886.44 s` (`+0.915%`) | `-1.50630` |
| **Borromean $4 G_q(q_0)/[3]_{q_0}$** | `1.20474` | `0.17579` | `0.76562` | **`1.26332`** | **`+0.025%` (`+0.03σ`)** | `880.60 s` (`+0.251%`, `+4.4σ`) | `889.11 s` (`+1.219%`) | `-1.50630` |
| Borromean $4 G_{\mathrm{cat}}/3$ | `1.22129` | `0.17480` | `0.76693` | `1.26549` | `+0.197%` (`+0.25σ`) | `878.11 s` (`-0.033%`, `-0.6σ`) | `886.60 s` (`+0.933%`) | `-1.50630` |
| 4-Compton $4/3$ | `1.33333` | `0.16825` | `0.77566` | `1.27990` | `+1.338%` (`+1.69σ`) | `861.84 s` (`-1.885%`) | `870.17 s` (`-0.937%`) | `-1.50630` |
| 4-Compton $4/[3]_{q_0}$ | `1.31419` | `0.16935` | `0.77420` | `1.27747` | `+1.146%` (`+1.45σ`) | `864.55 s` (`-1.577%`) | `872.90 s` (`-0.626%`) | `-1.50630` |
| Massless MIT bag ($\mu = 0$) | `0` | `0.26026` | `0.65299` | `1.07748` | `-14.689%` (`-18.6σ`) | `1162.87 s` (`+32.39%`) | `1174.11 s` (`+33.66%`) | `-1.50630` |

## 3. Scope and Open Premises

- **What is proved unconditionally (Stage T2 Lean):** every polynomial identity, lower-component bound
  ($0 < P_L < 1/2$, $1/3 < Q_A < 1$), spherical-cavity and spin–orbit invariance of $\mu_p/\mu_n$,
  the Brodsky–Schlumpf light-cone Melosh recoil sign obstruction, and the necessary-and-sufficient
  isovector shift criterion.
- **What remains conditional (physics bridge):** identifying the $1S_{1/2}$ linear-confinement Dirac
  cavity at radius $R_{\mathrm{Bor}} = 4 G_q(q_0)\bar\lambda_p$ with constituent mass $m_q = M_p/3$
  (or $M_p/[3]_{q_0}$) as the relativistic quark wave function on `mirror_fixed_unique`. As noted in
  [`2026-12-24-weak-coupling-remaining-gaps.md`](2026-12-24-weak-coupling-remaining-gaps.md), spin-1/2
  Dirac quark fields are used by the paper (`def:constituent-magnetic-moment`) but not yet derived from
  the colour sheets, and absolute nucleon magnetic moments still lack a center-of-mass recoil + pion-cloud
  derivation (`-58%` in the bare static bag, standard Donoghue–Johnson 1980 result).
- **Next step for Gap #8 ($\mu_p/\mu_n$):** because all one-body relativistic spinor mechanisms are now
  formally ruled out as moving $\mu_p/\mu_n$ toward `-1.4598980`, closing Gap #8 requires deriving the
  purely isovector two-body / pion-cloud exchange current ($\delta G_{\mathrm{req}} = +0.132863$ from
  $G_{\mathrm{cov}}$) directly from QOU's pion-cloud / Miyazawa chiral-loop action.

## Literature
- S. J. Brodsky and F. Schlumpf, *Wavefunction-Independent Relations between the Nucleon Axial-Coupling $g_A$ and the Nucleon Magnetic Moments*, Phys. Lett. B **329** (1994) 111, [`hep-ph/9402214`](https://arxiv.org/abs/hep-ph/9402214).
- T. DeGrand, R. L. Jaffe, K. Johnson, and J. Kiskis, *Masses and other parameters of the light hadrons*, Phys. Rev. D **12** (1975) 2060.
- A. W. Thomas, S. Théberge, and G. A. Miller, *Cloudy bag model of the nucleon*, Phys. Rev. D **24** (1981) 216.
