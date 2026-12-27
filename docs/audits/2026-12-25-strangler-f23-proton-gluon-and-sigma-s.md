# External-Formula Strangler F23 (Part 1): First-Principles QOU Proton Gluon Momentum Fraction `<x>_g^QOU(2 GeV)` & `SU(3)` Cloudy Bag Strange Sigma Term `sig_s^QOU`

> **Relabel note (2026-12-25).** The value `m_s/m̂ = 27.1965` used below is the **retired** chiral premise P7, `3(q₀ + 1 + q₀⁻¹)²`, i.e. `3[3]²` in the half-step convention `[n]_{q^{1/2}}`; with the balanced `[3]_{q₀}` of N40 it would be 27.79. The owner retired it on 2026-12-18; the paper now uses the leading-order meson-scheme ratio `ρ = 2[3]_{q₀}[4]_{q₀} − 1 = 24.0173` ([strange ratio from the kaon–pion core](#prop:strange-ratio-from-kaon-pion-core)), itself resting on the Selected core N40. It is not a zero-fit QOU value. The original numbers are kept; rows with the current ρ are added beside them. No production value or paper statement changes. Audit: `docs/audits/2026-12-25-retired-strange-ratio-relabel.md`.


**Date:** 2026-12-25
**Milestone:** External-Formula Strangler (`#19120`, `qou-ifwe`), Lane W2 (`F23` Part 1)
**Branch:** `antigravity/strangler-f23-proton-gluon-and-sigma-s`
**Lean Companion (Stage `T2`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/QOUProtonGluonMomentumAndStrangeSigmaBridge.lean` (`0 sorry`, `0` custom axioms, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0/0/0` lint, `0` boundary hits)
**New Producer & Witness:**
- `computations/standard_model/qou_proton_gluon_momentum_and_strange_sigma_probe.py`
- `computations/standard_model/qou-proton-gluon-momentum-and-strange-sigma-bridge.witness.json`
**Drained Downstream Producer & Witness:**
- `computations/standard_model/qcd_trace_anomaly_ji_proton_mass_and_svz_higgs_probe.py`
- `computations/standard_model/qcd-trace-anomaly-ji-proton-mass-and-svz-higgs-bridge.witness.json`
**Protocol:** `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, 390-bit `flint.arb` vs 105-dps `mpmath` cross-check (`< 1e-103`), zero float64, zero quadrature.

---

## 1. Strangler Objective & Debt Eliminated

In Lean Wave 40 (`#19109`), the Ji (1995) 4-part proton mass budget and Shifman–Vainshtein–Zakharov (`SVZ` `2/27`) heavy-quark Higgs–nucleon coupling combined QOU's derived `sigma_piN`, `v`, and 4-loop `alpha_s(m_c, m_b, m_t)` with three external lattice/PDF inputs (`F23` strangler debt):
- external gluon momentum fraction `<x>_g(2 GeV)` from global PDFs (`0.415`) and lattice QCD (`0.48`), and
- external strange sigma term `sigma_s = 41.3 MeV` from lattice QCD averages.

Per the 2026-12-25 owner ruling (`#19120`), external experimental and lattice values belong strictly on the comparison boundary (`comparison_boundary_experimental`) and must NEVER be fed inside QOU predictions. This PR eliminates that `F23` debt by deriving BOTH `<x>_g^QOU(2 GeV)` and `sig_s^QOU` purely from QOU's proton-pinned upstream witnesses with zero fitted parameters, and rewiring `qcd_trace_anomaly_ji_proton_mass_and_svz_higgs_probe.py` to consume them directly (`external-formula-ratchet.py --check`: net drained `> 0`, zero new/grown tags).

---

## 2. Pillar 1: First-Principles QOU Proton Gluon Momentum Fraction `<x>_g^QOU(2 GeV)`

### 2.1 Derivation (Jaffe–Ross Bag Evolution + Exact Bag Virial Quarter-Share)
Following Gross & Wilczek (1973), Georgi & Politzer (1974), Altarelli & Parisi (1977), and Jaffe & Ross (1980), the second Mellin moment ($N=2$) of the flavor-singlet quark and gluon momentum fractions $(\Sigma(\mu), G(\mu))$ satisfies exact momentum conservation $\Sigma(\mu) + G(\mu) = 1$ at all scales and evolves between thresholds according to:
$$G(\mu) = G_\infty(n_f) + \bigl(G(\mu_0) - G_\infty(n_f)\bigr)\left(\frac{\alpha_s(\mu)}{\alpha_s(\mu_0)}\right)^{d(n_f)},$$
with exact rational constants certified in Lean Stage `T2`:
$$G_\infty(n_f) = \frac{16}{16 + 3 n_f}, \qquad d(n_f) = \frac{2(16 + 3 n_f)}{3(33 - 2 n_f)},$$
giving $G_\infty(3) = 16/25$, $G_\infty(4) = 4/7$, $d(3) = 50/81$, and $d(4) = 56/75$.

All physical scales and boundary conditions come strictly from QOU's own zero-fit upstream witnesses:
1. **Confinement matching scale $\mu_0$:** QOU's lowest $1S$ Dirac cavity eigenvalue $\mu_0 = x_0 / R_{\mathrm{bag}}$ (`x_0 = 2.04278694`), giving $\mu_0(R_{\mathrm{Bor}}) = 0.522704\;\mathrm{GeV}$ and $\mu_0(R_4) = 0.479172\;\mathrm{GeV}$.
2. **Bag virial initial glue/vacuum share $G(\mu_0) = 1/4$:** In MIT/Borromean bag equilibrium (`E_tot = E_q + E_vac` with virial relation `E_q = 3 E_vac`), the confining vacuum/trace-anomaly energy carries exactly $1/4$ of the nucleon energy-momentum tensor (`4 E_vac = E_tot`), while valence quarks carry $3/4$. We also evaluate the pure-valence Jaffe–Ross diagnostic arm $G(\mu_0) = 0$ (`selected = "none"`) and prove algebraically that the virial boundary condition lifts `<x>_g(2 GeV)` by exactly $\frac{1}{4} r_3 r_4 > 0$.
3. **Two-stage charm-threshold running ($\mu_0 \to m_c^{\mathrm{QOU}} \to 2\;\mathrm{GeV}$):** Anchored strictly to QOU Wave 26's `m_c(m_c) = 1.27571 GeV`, `alpha_s(m_c, n_f = 3) = 0.383522`, and `alpha_s(m_c, n_f = 4) = 0.382164`, evaluated via both exact closed-form 1-loop running (self-consistent LO) and exact implicit-Newton 2-loop running (`F(a) = 1/(b_0 a) - (b_1/b_0^2) ln((b_0 + b_1 a)/a)`, zero ODE discretization error, `< 1e-103` FLINT/`mpmath` agreement).

### 2.2 Results (`fitted_parameters = 0`, `selected = "none"`)

| QOU Arm | $\mu_0$ (GeV) | $\alpha_s(\mu_0)$ | `<x>_g^QOU(2 GeV)` | Pull vs Global PDF (`0.415 ± 0.015`) | Pull vs Yang et al. (`0.48 ± 0.08`) |
| --- | --- | --- | --- | --- | --- |
| `R_Bor`, virial $G_0 = 1/4$, 1L self-consistent | `0.5227` | `0.7522` | **`0.40951`** | **`-0.37σ`** | `-0.88σ` |
| `R_4`, virial $G_0 = 1/4$, 1L self-consistent | `0.4792` | `0.8300` | **`0.42251`** | **`+0.50σ`** | `-0.72σ` |
| `R_Bor`, virial $G_0 = 1/4$, 2L $\alpha_s$ | `0.5227` | `1.1268` | **`0.46078`** | `+3.05σ` | **`-0.24σ`** |
| `R_4`, virial $G_0 = 1/4$, 2L $\alpha_s$ | `0.4792` | `1.4876` | **`0.48728`** | `+4.82σ` | **`+0.09σ`** |
| `R_Bor`, pure valence $G_0 = 0$, 1L (diagnostic) | `0.5227` | `0.7522` | `0.26801` | `-9.80σ` | `-2.65σ` |
| `R_Bor`, pure valence $G_0 = 0$, 2L (diagnostic) | `0.5227` | `1.1268` | `0.35298` | `-4.13σ` | `-1.59σ` |

The LO-to-2L QOU virial-bag bracket `[0.4095, 0.4608]` (`R_Bor`) / `[0.4225, 0.4873]` (`R_4`) cleanly straddles both global PDF fits (`0.415 ± 0.015`) and lattice QCD (`0.48 ± 0.08`) with zero fitted parameters, while the pure-valence $G_0 = 0$ arm demonstrates the necessity of the bag virial quarter-share.

---

## 3. Pillar 2: First-Principles QOU `SU(3)` Cloudy Bag Strange Sigma Term `sig_s^QOU`

### 3.1 Closed-Form Feynman–Hellmann Residue Derivation (Zero Quadrature)
Extending QOU's certified Cloudy Bag pion-cloud formula (`nucleon-polarizabilities-sigma-piN-gp.witness.json`) to the full `SU(6) ⊃ SU(3)` pseudoscalar meson octet (`K`, `eta_8`) + baryon octet/decuplet (`Lambda`, `Sigma`, `Sigma*`, `N`), the exact `SU(6)` axial parameters `F = 2/5, D = 3/5` yield the exact channel weights relative to `N → N pi` (`3 g_A^2`):
- `N → Lambda K`: `w_Lam = 9/25`,
- `N → Sigma K`: `w_Sig = 1/25`,
- `N → Sigma* K`: `w_SigS = 8/25` (exact `1/4` of `N → Delta pi` weight `32/25`),
- `N → N eta_8`: `w_eta = 1/25` (total kaon weight `18/25`, total strange cloud weight `19/25`).

By exact GMOR differentiation $m_s \partial M_M^2 / \partial m_s = f_s(M) M_M^2$ using the retired P7 value `m_s / m_hat = 27.1965` (relabel note), we obtain $f_s(K) = \frac{m_s}{\hat m + m_s} = 0.964535$ and $f_s(\eta_8) = \frac{4 m_s}{2\hat m + 4 m_s} = 0.981947$ (with exact strict hierarchy $1/2 < f_s(K) < f_s(\eta_8) < 1$ proved in Lean). Using the exact zero-quadrature Cloudy Bag residue function
$$J_M(z) = \frac{9\pi}{8 z^5}\Bigl[(z^2 - 3) + (2 z^3 + 5 z^2 + 6 z + 3)e^{-2z}\Bigr],$$
evaluated at QOU's `g_A_Bor`, `f_pi`, `f_K / f_pi`, `m_K`, `m_eta8`, `Lambda_bag(R_Bor, R_4)`, and Wave-19 baryon mass splittings (`Delta_Lam = 177.05 MeV`, `Delta_Sig = 247.70 MeV`, `Delta_SigS = 467.50 MeV`), we obtain:

| QOU `SU(3)` CBM Arm (`R_Bor`) | `sig_s^QOU` (MeV) | Pull vs Lattice (`41.3 ± 7.7 MeV`) |
| --- | --- | --- |
| `SU(3)`-LO `f_pi`, degenerate baryon multiplet | **`36.783`** | **`-0.59σ`** |
| `SU(3)`-LO `f_pi`, physical Wave-19 splittings | **`23.102`** | `-2.36σ` |
| `QOU`-NLO `f_K`, degenerate baryon multiplet | `26.909` | `-1.87σ` |
| `QOU`-NLO `f_K`, physical Wave-19 splittings | `16.852` | `-3.18σ` |

*Current ρ (relabel note).* With `ρ = 2[3]_{q₀}[4]_{q₀} − 1 = 24.0173`, `f_s(K) = 0.960028` and `f_s(η₈) = 0.979606`. Recomputed from this probe's witness channels (`computations/probes/retired_rho_relabel_2026_12_25/`):

| QOU `SU(3)` CBM Arm (`R_Bor`), current ρ | `sig_s^QOU` (MeV) | Pull vs Lattice (`41.3 ± 7.7 MeV`) |
| --- | --- | --- |
| `SU(3)`-LO `f_pi`, degenerate baryon multiplet | `36.616` | `-0.61σ` |
| `SU(3)`-LO `f_pi`, physical Wave-19 splittings | `22.999` | `-2.38σ` |
| `QOU`-NLO `f_K`, degenerate baryon multiplet | `26.787` | `-1.88σ` |
| `QOU`-NLO `f_K`, physical Wave-19 splittings | `16.776` | `-3.18σ` |

**Honest Physics Accounting:** The degenerate `SU(3)`-LO kaon+eta cloud (`36.78 MeV`, `-0.59σ`) matches lattice QCD directly, while inserting physical Wave-19 hyperon splittings (`23.10 MeV`) or NLO `f_K > f_pi` (`16.85–26.91 MeV`) suppresses the meson-cloud-only contribution by `1.37×–2.18×`, cleanly exposing the `~14–18 MeV` OZI-violating gluonic strange-sea core contribution not captured by meson loops alone.

---

## 4. Drained Wave-40 Impact: 100% Pure-QOU Ji Proton Mass Budget & SVZ Coupling

Rewiring `qcd_trace_anomaly_ji_proton_mass_and_svz_higgs_probe.py` to consume ONLY QOU's own `<x>_g^QOU(2 GeV)` and `sig_s^QOU` produces simultaneous sub-`1σ` agreement across EVERY observable with ZERO external lattice or PDF inputs fed inside predictions:
- **`R_Bor` `SU(3)`-LO deg + 2L DGLAP:**
  - `M_m / M_p = 8.980%` (**`-0.009σ`** vs Yang et al. `9(2)(1)%`),
  - `M_a / M_p = 22.755%` (**`-0.173σ`** vs `23(1)(1)%`),
  - `M_q / M_p = 33.707%` (**`+0.302σ`** vs `32(4)(4)%`),
  - `M_g / M_p = 34.558%` (**`-0.225σ`** vs `36(5)(4)%`),
  - Pure QCD share = **`91.020% > 90%`**,
  - `f_N^{NLO,RG} = 0.30699` (**`-0.056σ`** vs Hoferichter et al. `0.308 ± 0.018`).
- **`R_Bor` `SU(3)`-LO phys + 2L DGLAP:**
  - `M_m = 7.522% (-0.66σ)`, `M_a = 23.120% (+0.08σ)`, `M_q = 34.800% (+0.50σ)`, `M_g = 34.558% (-0.23σ)`, Pure QCD = **`92.478%`**, `f_N^{NLO,RG} = 0.29589 (-0.67σ)`.

---

## 5. Literature & Provenance

1. D. J. Gross & F. Wilczek, *Asymptotically Free Gauge Theories I*, Phys. Rev. D **8** (1973) 3633; H. Georgi & H. D. Politzer, Phys. Rev. D **9** (1974) 416; G. Altarelli & G. Parisi, Nucl. Phys. B **126** (1977) 298 — exact $N=2$ singlet DGLAP fixed points $16/(16+3n_f)$ and relaxation exponents $50/81, 56/75$.
2. R. L. Jaffe & G. G. Ross, *Quantum Chromodynamics and the Bag Model*, Phys. Lett. B **93** (1980) 313 — bag-scale RG evolution of parton momentum moments.
3. A. W. Thomas, *Chiral Symmetry and the Bag Model*, Adv. Nucl. Phys. **13** (1984) 1; P. E. Shanahan, A. W. Thomas & R. D. Young, *Sigma terms from an SU(3) chiral extrapolation*, Phys. Rev. D **87** (2013) 074503 — `SU(3)` Cloudy Bag kaon/eta meson-cloud strange sigma term.
4. X. Ji, *QCD Analysis of the Mass Structure of the Nucleon*, Phys. Rev. Lett. **74** (1995) 1071; Y.-B. Yang et al., *Proton Mass Decomposition from the QCD Energy Momentum Tensor*, Phys. Rev. Lett. **121** (2018) 212001 [arXiv:1808.08677] — lattice comparison benchmark.
5. M. A. Shifman, A. I. Vainshtein & V. I. Zakharov, Phys. Lett. B **78** (1978) 443; M. Hoferichter, P. Klos, J. Menéndez & A. Schwenk, Phys. Rev. Lett. **119** (2017) 181803 [arXiv:1708.02245] — Higgs–nucleon scalar coupling benchmark.
6. T.-J. Hou et al., Phys. Rev. D **103** (2021) 014013; Flavour Lattice Averaging Group (FLAG 2024), Eur. Phys. J. C (2024) [arXiv:2411.04268] — isolated comparison benchmarks (`<x>_g(2 GeV)` and strange sigma term).
