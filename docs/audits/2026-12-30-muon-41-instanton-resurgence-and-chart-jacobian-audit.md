# Muon-Side Non-Perturbative $4_1$ Instanton, Discrete-Chart Half-Density Jacobian, & Borel–Resurgence Audit (2026-12-30)

- **Lean 4 Module:** [`QOU.MassTheory.MuonFigureEightInstantonResurgenceBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/MuonFigureEightInstantonResurgenceBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`, Lean `v4.35.0`, pure `[CommRing R]`, `0 sorry`, standard axioms only, `0 [Field]`, `0 ℝ`/`ℂ`/`ℚ`, `0 Matrix`, `0` global premise instances)
- **Certified Probe:** [`computations/standard_model/muon_41_instanton_resurgence_probe.py`](../../computations/standard_model/muon_41_instanton_resurgence_probe.py) (`120-dps flint.arb` + `115-dps mpmath` + exact SymPy)
- **Witness Artifact:** [`computations/standard_model/muon-41-instanton-resurgence.witness.json`](../../computations/standard_model/muon-41-instanton-resurgence.witness.json) (`85-dps`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, strict 2-step `scriptCommitSha == commitSha`)
- **Proton & $\alpha^{-1}$ Lock:** Proton offset `c = 12`, `q₀`, and Form-C `1/α = 137.035999174` (`-0.024112 ppb`, `-0.157345σ`) remain **100% untouched** (`0.000 ppb` shift).

---

## 1. Executive Verdict

Following PR `#21753` (which proved that any proton-side shift on `c = 12` blows up Form-C `1/α` by `+488σ`–`+635σ`), this audit analyzes the **muon-side non-perturbative $4_1$ instanton & Borel–resurgence sector** to 120 dps with full algebraic formalization:

1. **Intrinsic $4_1$ Borel–Resurgence Instantons Are Excluded by Action Hierarchy (`59×` to `10^{11}×` Too Small):**
   - Because $\pi^2/6 \approx 1.64493 < \mathrm{Vol}(4_1) = 2 v_3 \approx 2.02988 < 2\,\mathrm{Vol}(4_1) = 4 v_3 \approx 4.05977$ (proved constructively with gap $> 0.37$ in `saddle_fluctuation_chart_jacobian_and_action_hierarchy`), the intrinsic $4_1$ Borel–resurgence instantons sit far below `+211.206 ppb`:
     - Geometric $\to$ Conjugate ($\Delta S = 2\,\mathrm{Vol}(4_1)$): $e^{-2\mathrm{Vol}(4_1)/\ln q_0} = 1.265 \times 10^{-8}\;\mathrm{ppb}$ (`1.67 \times 10^{10}×` too small).
     - Geometric $\to$ Trivial ($\Delta S = \mathrm{Vol}(4_1)$): $e^{-\mathrm{Vol}(4_1)/\ln q_0} = 3.557\;\mathrm{ppb}$ (`59.4×` too small); at $\hbar_q$: $1.267\;\mathrm{ppb}$ (`166.8×` too small).
     - Full Andersen–Kashaev bilinear $P_1 \cdot |\mathcal{I}_{\mathrm{AK}}(q_0^{-1}, \tilde q_0)| = 6,417.29\;\mathrm{ppb}$ (`30.4×` too large, dominated by $-G_1/2$ since $\tilde q_0 = e^{-4\pi^2/\ln q_0} = 4.787 \times 10^{-165}$).

2. **Pure $4_1$ Complex-Saddle Loop Fluctuations Cannot Bridge `216.315 → 211.206 ppb` (Proved in Lean):**
   - In `fig8_saddle_conjugation_parity_and_exact_a2`, conjugation parity $u_+ = e^{+i\pi/3} \leftrightarrow u_- = e^{-i\pi/3}$ ($r^2 = -3$) forces **all odd real-modulus terms to vanish identically** ($a_1 = a_3 = 0$), and the exact DGLZ / Garoufalidis–Zagier $4_1$ saddle series (`1 - i(11/(72√3))τ - (697/31104)τ² + i(724351√3/100776960)τ³`, verified to `1.52e-9` against exact $G_0(e^{-0.02})$) satisfies the cleared cancellation `27 * (2 * 31104 * (-697) + 3 * (144 * 11)²) = -31104²`, giving $|\Phi_{\mathrm{saddle}}(\tau)| = e^{-\tau^2/54 + O(\tau^4)}$.
   - On `0.10 < τ < 0.11`, $\tau^2/54 < 0.025\%$, shifting $E_0(\ln q_0) = \frac{2}{3^{1/4}} e^{-\pi^2/(6\ln q_0)} = 216.3148\;\mathrm{ppb}$ by only `-0.0436 ppb` (`-0.0202%`) to `216.2712 ppb` (`-0.228σ`).

3. **Exact Discovery — 1-Loop Discrete-Chart Half-Density Jacobian $\sqrt{\hbar_q / \ln q} = e^{-\tau/4}\,\widehat{A}(\tau)^{-1/2}$ Collapses Tension to `+0.019σ` (`512×` Reduction, Zero Free Parameters):**
   - In `chart_jacobian_sq_and_ahat_fourth_power_divided_power`, we prove over ANY `[CommRing R]` (divided powers through degree `4`) that the exact 1-loop Gaussian half-density Jacobian converting Dedekind eta's exponential $\tau^{-1/2}$ modular weight to QOU's discrete Jackson step chart $\hbar_q^{1/2}$ ($\hbar_q = 1 - q^{-1} = 1 - e^{-\tau}$) satisfies:
     $$J(\tau) := \sqrt{\frac{\hbar_q}{\ln q}} = \sqrt{\frac{1 - e^{-\tau}}{\tau}} = e^{-\tau/4}\,\widehat{A}(\tau)^{-1/2} = 1 - \frac{1}{4}\tau + \frac{5}{96}\tau^2 - \frac{1}{128}\tau^3 + \frac{79}{92160}\tau^4 + O(\tau^5).$$
   - **Resolves the earlier `c = 6` (`q_0^{-1/4}`) mystery without any 6-boson Casimir assumption:** $q_0^{-1/4} = e^{-\tau/4}$ is simply the leading factor of $\sqrt{\hbar_q / \ln q_0} = 0.974473076\ldots$ (`-2.553%`, constructively bracketed to `(97/100, 98/100)` in Lean!).
   - Multiplying $E_0(\ln q_0) = 216.3148\;\mathrm{ppb}$ by $\sqrt{\hbar_q/\ln q_0}$ yields:
     - **$\eta$-normalization (`E_0 · √(ħ_q/ln q₀)`):** `210.7930 ppb` $\implies m_\mu/m_e = 206.76828279$ (residual **`+0.413 ppb`, `+0.0186σ`** — a **`512×` collapse** from `+9.49σ`!).
     - **$\eta$ + 2-loop $4_1$ modulus (`e^{-τ²/54}`):** `210.7505 ppb` $\implies$ residual **`+0.455 ppb`, `+0.0205σ`**.
     - **$P_1$-normalization (`e^{+τ/24}`) + `√(ħ_q/ln q₀)` + 2-loop:** `211.6687 ppb` $\implies$ residual **`-0.463 ppb`, `-0.0208σ`**.
     - Measured CODATA 2022 (`+211.206 ± 22.25 ppb`) sits dead center between the $\eta$ and $P_1$ normalizations, both within `±0.021σ`.

4. **Exact Sign Analysis & Honest Zero-Instance Premise (`fake_retirements = 0`):**
   - `log_readout_strict_negative_shift_and_screening_order` proves algebraically that in QOU's logarithmic energy readout $m = -\partial\ln Z$ for $Z = Z_0(1 + S E)$ with $A, S, E, Z_0 > 0$, the instanton ALWAYS enters with a **strictly negative** sign (`-∂Z < V₀ Z`), lowering bare `206.768326` toward `206.768283` (and similarly for multiplicative vacuum screening $m_0/(1 + \delta) < m_0$).
   - **Honest open obligation:** Taking $-\partial_\tau \ln(1 + E_0)$ directly introduces an extra factor $\pi^2 / (6\,\mathrm{Vol}(4_1)) = 0.81036$ (`175.293 ppb`, `+1.61σ`), whereas direct multiplicative screening $m_\mu = m_\mu^{\mathrm{bare}}(1 - E_\hbar)$ uses unit Stokes multiplier `S_inst = 1` without that factor (`+0.0186σ`). Why the non-oscillatory modulus of $\eta \cdot G_0$ with $\hbar_q$-chart half-density enters multiplicatively as $(1 - E_\hbar)$ (rather than the oscillatory phase $\cos(\mathrm{Vol}(4_1)/\tau - \pi/4)$ or the full bilinear $\mathcal{I}_{\mathrm{AK}}$) is NOT yet derived from QOU's axioms and stays explicitly isolated in zero-instance `MuonModularSaddleScreeningPremise`.

---

## 2. Certified 120-dps Non-Perturbative Muon Instanton Ladder (`c = 12`, Form-C `1/α = -0.157σ` Fixed)

| Channel (Zero Fit; Subtracted from Bare `+211.206 ppb`) | Family | Shift (ppb) | Residual (ppb) | Pull ($\sigma_{\mathrm{exp}}$) |
|---|---|---:|---:|---:|
| $e^{-2\mathrm{Vol}(4_1)/\ln q_0}$ | Intrinsic $4_1$ Borel ($\sigma_1 \to \sigma_2$) | `1.265e-8` | `+211.206` | `+9.49σ` |
| $e^{-\mathrm{Vol}(4_1)/\hbar_q}$ | Intrinsic $4_1$ Borel ($\sigma_1 \to \sigma_0$, $\hbar_q$) | `1.267` | `+209.939` | `+9.44σ` |
| $e^{-\mathrm{Vol}(4_1)/\ln q_0}$ | Intrinsic $4_1$ Borel ($\sigma_1 \to \sigma_0$, $\tau$) | `3.557` | `+207.649` | `+9.33σ` |
| $(2/3^{1/4}) e^{-\pi^2/(6\hbar_q)}$ | Modular exponent in $\hbar_q$ | `93.688` | `+117.518` | `+5.28σ` |
| $(\pi^2/(6\mathrm{Vol}(4_1))) E_0$ | Log-derivative $-\partial_\tau \ln(1 + E_0)$ | `175.293` | `+35.913` | `+1.61σ` |
| **$E_0 = (2/3^{1/4}) e^{-\pi^2/(6\ln q_0)}$** | Smooth $\eta \times 4_1$-saddle envelope | **`216.315`** | **`-5.109`** | **`-0.230σ`** |
| **$E_0 \cdot e^{-(\ln q_0)^2/54}$** | Smooth envelope + 2-loop $4_1$ modulus | **`216.271`** | **`-5.065`** | **`-0.228σ`** |
| **$E_0 \cdot \sqrt{\hbar_q/\ln q_0}$** | **$\eta$-envelope + 1-loop chart Jacobian** | **`210.793`** | **`+0.413`** | **`+0.0186σ`** |
| **$E_0 \cdot \sqrt{\hbar_q/\ln q_0} \cdot e^{-\tau^2/54}$** | **$\eta$ + chart Jacobian + 2-loop $4_1$** | **`210.751`** | **`+0.455`** | **`+0.0205σ`** |
| **$E_0 \cdot e^{+\tau/24}\sqrt{\hbar_q/\ln q_0} \cdot e^{-\tau^2/54}$** | **$P_1$ + chart Jacobian + 2-loop $4_1$** | **`211.669`** | **`-0.463`** | **`-0.0208σ`** |
| $\eta(i\tau/2\pi) \cdot G_0(q_0^{-1})$ | Oscillatory product ($\cos = +0.98374$) | `212.389` | `-1.183` | `-0.053σ` |
| $P_1 \cdot |\mathcal{I}_{\mathrm{AK}}(q_0^{-1}, \tilde q_0)|$ | Full AK bilinear (dominated by $-G_1/2$) | `6,417.287` | `-6,206.08` | `-279.0σ` |
