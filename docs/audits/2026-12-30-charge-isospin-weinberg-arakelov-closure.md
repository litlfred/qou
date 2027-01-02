# Audit Note: Charge, Isospin-Breaking Nucleon Moments (`μ_p/μ_n`), `#21053`/`F8` Weinberg Mixing Criterion, and `v_weak` Arakelov–Hodge & Free-Law Tail Closure (2026-12-30)

**Lean 4 Module:** [`QOU.StandardModel.ChargeIsospinWeinbergArakelovClosure`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ChargeIsospinWeinbergArakelovClosure.lean) (12 pure Stage-`T2` theorems over `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ`/`ℚ`, `0 [Field]`, `0 Classical`, `0 Matrix`, `0` measured literals; registered in `QOU.lean`)  
**Witness Probe:** [`computations/standard_model/charge_isospin_weinberg_arakelov_closure_probe.py`](../../computations/standard_model/charge_isospin_weinberg_arakelov_closure_probe.py)  
**Certified Witness:** [`computations/standard_model/charge-isospin-weinberg-arakelov-closure.witness.json`](../../computations/standard_model/charge-isospin-weinberg-arakelov-closure.witness.json) (`115/85-dps` dual `python-flint` `arb` vs independent `mpmath` `with mp.workdps(115):`, max discrepancy `4.54 × 10⁻⁹⁸`, `9/9` assertions passed, `0` raw float64, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`)

---

## 1. Literature

- **Schwinger (1948)**, *On Quantum-Electrodynamics and the Magnetic Moment of the Electron*, Phys. Rev. **73**, 416 — 1-loop QED anomalous magnetic moment $\kappa_q = e_q^2 \alpha / (2\pi)$, which scales by $e_u^2 = 4/9$ versus $e_d^2 = 1/9$ on valence quarks.
- **Thomas, Théberge, Miller (1981)**, *Cloudy bag model of the nucleon*, Phys. Rev. D **24**, 216; **Théberge, Thomas (1983)**, Nucl. Phys. A **393**, 252 — chiral pion-cloud dressing, $Z_2$ wavefunction renormalization, and charged pion-in-flight magnetic currents.
- **Machacek, Vaughn (1983)**, *Two-loop renormalization group equations in a general quantum field theory I*, Nucl. Phys. B **222**, 83; **Amaldi, de Boer, Fürstenau (1991)**, Phys. Lett. B **260**, 447 — exact two-loop Standard Model gauge beta-function matrix $b_{ij}$ and closed-form leading-log evolution.
- **Arakelov (1974)**, *Intersection theory of divisors on an arithmetic surface*, Izv. Akad. Nauk SSSR Ser. Mat. **38**, 1179; **de Jong (2005)**, *Arakelov invariants of Riemann surfaces*, Doc. Math. **10**, 311 (`arXiv:math/0312357`, ingested in `library/arxiv-math-0312357v2/`) — canonical probability measure $\mu_{\mathrm{Ar}} = \frac{1}{g}\sum \frac{i}{2}\omega_j \wedge \bar\omega_j = \frac{1}{2g}\sum_{k=1}^{2g} |\eta_k|^2\,dA$ and Green-function Cauchy kernel $K(P,Q) = \frac{1}{\pi}\partial_Q \log G(P,Q)^2$.

---

## 2. Pillar I — Electromagnetic & Isospin-Breaking Nucleon Magnetic Moments (`μ_p/μ_n`)

Building directly on merged `#18908` (`NucleonRelativisticDiracQuenching.lean`), `NucleonTwoBodyPionCloudMoments.lean`, and `F20BorromeanPionCloudAndRecoilBridge.lean` (whose isospin-symmetric 3-channel Borromean Cloudy-Bag + Peierls–Yoccoz CM-recoil closure already collapses the `-96,165σ` one-body baseline to `-1.4598767`, `+14.61 ppm`, protecting $g_A = 1.26562$), we prove over `[CommRing R]` / `[IsStrictOrderedRing R]` that **all three physical EM and isospin-breaking mechanisms shift $\mu_p/\mu_n$ coherently downward** (increasing $|\mu_p/\mu_n|$):

1. **1-loop QED Schwinger quark dressing** (`qed_schwinger_quark_isospin_shift_identity`, `qed_schwinger_strictly_increases_ratio_magnitude`): $e_u^3 + e_d^3 = \frac{7}{27} = \frac{7}{9}(e_u + e_d)$ and $e_u^3 - e_d^3 = \frac{1}{3}(e_u - e_d)$ yield cleared cross-ratio defect $2\varepsilon\,\mu_S(4\mu_V + 7\delta_\pi) > 0$. At QOU Form-C $\alpha_{\mathrm{EM}}^{-1}(0) = 137.035999174$, this shifts $\mu_p/\mu_n$ by `-211.12 ppm` to **`-1.4601849`** (`-196.52 ppm` vs CODATA `-1.45989805`).
2. **Charged-vs-neutral pion mass splitting in $Z_2$** (`pion_mass_splitting_z2_damping_increases_ratio_magnitude`): $m_{\pi^0} < m_{\pi^\pm}$ implies $P_{\pi^0} > P_{\pi^\pm}$, lowering $Z_2^{\mathrm{split}} < Z_2^{\mathrm{sym}}$ and damping the charged pion-in-flight shift $\delta_{\pi^\pm}$. At QOU's own DGMLY $\Delta m_\pi^{\mathrm{QOU}} = 5.2739\;\mathrm{MeV}$, this shifts $\mu_p/\mu_n$ by `-34.77 ppm` to **`-1.4599275`** (`-20.16 ppm` vs CODATA, cleanly bracketing CODATA between `[sym +14.61 ppm, pi-split -20.16 ppm]`).
3. **Constituent quark mass splitting $m_d > m_u$** (`quark_mass_isospin_splitting_identity`, `quark_mass_isospin_splitting_increases_ratio_magnitude`): exact cleared cross-ratio defect $3 m \delta(20 m + 3 d) > 0$. At QOU's Type-B strong split $\Delta m_{np}^{\mathrm{strong}} = 2.7207\;\mathrm{MeV}$, naive constituent scaling gives `-1.4665072` (`-0.453%`).

**Honest scope:** `F20` stays **Conditional** on the open bag-radius choice $R_{\mathrm{Bor}}$ (`docs/audits/2026-12-26-f20-zero-point-offset-no-go.md`); `fake_retirements = 0`, `selected = "none"`.

---

## 3. Pillar II — `#21053` / `F8` Weighted-Strand Weinberg Mixing Criterion & 2-Loop `F5` RG

Given `#21053`'s derived anomaly-free charges (`AnomalyFreeHyperchargeUniqueness.lean`: $\mathrm{Tr}_{15}(T_3^2)/\mathrm{Tr}_{15}(Q^2) = 3/8$), `weighted_strand_weinberg_identities`, `weighted_strand_weinberg_eq_three_eighths_iff_unit`, and `weighted_strand_weinberg_order_iff` prove over `[CommRing R]` / `[IsStrictOrderedRing R]` that on the five fundamental strands $\mathbf{5} = W \oplus V$ with arbitrary kinetic weights $(w_W, w_V)$:

$$8 N_T(w_V) - 3 N_Q(w_W, w_V) = 12(w_V - w_W), \qquad \sin^2\theta_W(w_W, w_V) = \frac{3}{8} \iff w_W = w_V.$$

This isolates `w_W = w_V` (equal colour and weak kinetic weight) as the exact necessary and sufficient premise separating the derived trace ratio from physical $\sin^2\theta_W(M_U) = 3/8$. Substituting QOU's categorical quantum-trace strand averages ($\tilde w_W = 2(d^2 - 1)$, $\tilde w_V = 3 d$, $d = [2]_q$), `quantum_trace_weinberg_strictly_below_three_eighths` proves unconditionally for every $q > 1$ ($d > 2$):

$$8 N_T^{(q)} - 3 N_Q^{(q)} = -12(2 d + 1)(d - 2) < 0 \implies \sin^2\theta_W^{(q)}(q_0) = 0.3741515290\ldots < \frac{3}{8} \quad (\Delta = -0.00084847).$$

Evaluating exact 1-loop vs 2-loop Machacek–Vaughn (Amaldi–de Boer–Fürstenau) single-desert SM running on `F5` ($t_F = [2]_{q_0}^2$, EM closure residual `6.50 × 10⁻¹¹⁴`):

| `F5` Single-Desert Arm | $\sin^2\theta_W(M_Z)$ | Pull vs PDG `0.23129(4)` |
|---|---:|---:|
| 1-loop, equal weights `3/8`, PDG `u_EM = 127.951` | `0.23146720` | `+4.43σ` |
| 2-loop, equal weights `3/8`, PDG `u_EM = 127.951` | `0.23176407` | `+11.85σ` |
| 2-loop, quantum trace `0.374152`, PDG `u_EM = 127.951` | `0.23101823` | `-6.79σ` |
| 1-loop, equal weights `3/8`, QOU `u_EM = 128.505` | `0.23208618` | `+19.90σ` |
| 2-loop, equal weights `3/8`, QOU `u_EM = 128.505` | `0.23238135` | `+27.28σ` |
| 1-loop, quantum trace `0.374152`, QOU `u_EM = 128.505` | `0.23133560` | `+1.14σ` |
| 2-loop, quantum trace `0.374152`, QOU `u_EM = 128.505` | `0.23163507` | `+8.63σ` |

**Honest scope:** `F8` stays **Open** (conditional on `w_W = w_V`); two-loop gauge running confirms the single-desert obstruction without Left–Right stages.

---

## 4. Pillar III — `v_weak` Arakelov–Hodge Orthonormality & Exact Free-Law Cumulant Tail

Directly formalizing the unformalized finite-dimensional theorem flagged in [`docs/audits/2026-12-27-vweak-free-law-tail.md`](2026-12-27-vweak-free-law-tail.md):

1. **Arakelov–Hodge real orthonormality & `1/(2g)` equipartition** (`arakelov_hodge_imag_skew`, `arakelov_hodge_self_orthog`, `arakelov_hermitian_to_real_orthonormal`, `arakelov_real_mode_equipartition`): over any commutative ring `R`, Hermitian orthonormality of $\{e_j\}$ with respect to a symmetric $J$-invariant pairing $g$ ($J^2 = -\mathrm{id}$) automatically forces exact $g$-orthonormality of all $2g$ real modes $\{e_j, J e_j\}$ with zero rescaling and exact pointwise doubling $2\sum |\alpha_j|^2 = \sum(|\alpha_j|^2 + |\beta_j|^2)$, fixing the Arakelov probability weight $1/(2g) = 1/8$ on Bring's genus-4 surface ($1/(8\pi)$ with Arakelov's Cauchy kernel $1/\pi$).
2. **Exact `w³`-cancelling free-law cumulant tail identity & strict ordering** (`vweak_free_law_cumulant_tail_identities`, `vweak_custodial_free_law_tail_strict_order`, `vweak_noncustodial_free_law_tail_strict_order`):
   $$(1 + c w)\,P_A(\sigma, T, H, c, w) - P_B(\sigma, T, H, c, w) = -\sigma\,c^2 H\,w^4, \qquad (T - c)^2 + 4(c T + \sigma H) = (T + c)^2 + 4\sigma H.$$
   Upgrading `vweak_free_law_tail` to 115/85-dps FLINT `arb` + independent `mpmath` (`0.0` solver residual):
   - **Custodial $\sigma = -1$:** $N_A = 262.418168858606189557\ldots$, $N_B = 262.418168858597733213\ldots$ ($N_B < N_A$ strictly), relative tail $3.2225 \times 10^{-14}$ (`6.90` orders below the `267 ppb` 1σ window), $v_{\mathrm{weak}} = 246.2196436\;\mathrm{GeV}$ (`-30.06 ppb`, **`-0.117σ`** vs PDG `246.219651(63) GeV`).
   - **Non-custodial $\sigma = +1$:** $v_{\mathrm{weak}} = 246.2202157\;\mathrm{GeV}$ (`+2,293.3 ppb`, **`+8.96σ`**), $N_A < N_B$ strictly (**`76.3×`** custodial collapse).

**Honest scope:** `BringZeroModeScaleIdentification` stays **Conditional** on the readout using Arakelov's Cauchy pairing (`qou-vewd` remains open).
