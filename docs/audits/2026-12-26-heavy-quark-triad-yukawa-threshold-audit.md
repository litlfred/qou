# Wave 6 Audit: Heavy-Quark Triad `(m_c, m_b, m_t)` — Georgi–Jarlskog `m_b/m_τ`, `y_t(q_0)`, `F11` `c_{10} = [3]_q²`, QCD `MS̄ → Pole`, & Quark Koide Obstructions (2026-12-26)

- **Lean 4 Module:** [`QOU.MassTheory.HeavyQuarkTriadAndYukawaThresholdBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/HeavyQuarkTriadAndYukawaThresholdBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Certified Probe:** [`computations/standard_model/heavy_quark_triad_yukawa_threshold_probe.py`](../../computations/standard_model/heavy_quark_triad_yukawa_threshold_probe.py)
- **Witness Artifact:** [`computations/standard_model/heavy-quark-triad-yukawa-threshold.witness.json`](../../computations/standard_model/heavy-quark-triad-yukawa-threshold.witness.json)
- **Untouched Protected Files:** `scripts/named-choices-baseline.json`, `intro-named-choices.md`, and `tools/qou-substrate/python/qou_substrate/constants.py` (`fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`).

## 1. Exact Algebraic & Physics Findings

1. **Heavy-Quark Hierarchy, `F11` `c_{10} = [3]_q²` Charm Lift, `H_5(q)` Jucys–Murphy Lock, & `b–τ` QCD RG Amplification (`Theorems 1–2`):**
   - Over every strictly ordered commutative ring (`q · qi = 1`, `1 < q`, `h = q - qi`): `[3]_q = 3 + h²` and `c_{10} = [3]_q² = 9 + h²(h² + 6) > 9` (`+2.935%` lift at `q_0`), strictly lifting `m_c(m_c)` from classical `9` (`1.239 GeV`, `-7.3σ` vs PDG 2024) to `1.2757 GeV` (`+0.59σ` vs PDG 2024, `-0.38σ` vs FLAG 2024).
   - Bring `H_5(q)` `(4,1)` positive-generation Jucys–Murphy eigenvalues obey `0 < q² - 1 < q⁴ - 1 < q⁶ - 1` with exact square lock `e_3² = q⁴ c_{10} e_1²`.
   - Across every active quark threshold `n_f ∈ {3, 4, 5, 6}`, BOTH `33 - 2 n_f > 0` (`β_0 > 0`) and `9 γ_m(a_s, n_f) = 36 a_s + (606 - 20 n_f) a_s² > 0` hold unconditionally, driving monotonic infrared amplification from `m_b(M_{4C}) = m_τ(M_{4C})` to `m_b(m_b)/m_τ = 2.3054 > 2`, with strict hierarchy `0 < m_s < m_c < m_b < m_t` (`0.0958 < 1.276 < 4.097 < 163.41 GeV`).

2. **Top-Yukawa Elasticity Jacobian & Perturbative IR Quasi-Fixed-Point Band (`Theorem 3`):**
   - From `y_t² v_weak² = 2 m_t²`, proves exact cleared elasticity Jacobian `E_{y_t} + E_{v_weak} = E_{m_t}`, strict Bernoulli UV contraction by `1/F` (`F ≈ 5.18`), and perturbative IR confinement `y_t² < 2 < 12 < 4π` whenever `m_t < v_weak` (`y_t(m_t) = 0.93859`, `y_t² = 0.88096`), sitting cleanly inside the Pendleton–Ross / Hill IR band (`54(y_{Hill}² - y_{PR}²) = 84 g_3² > 0`).

3. **QCD `MS̄ → Pole` Positivity & Strict `t → b → c` Renormalon Degradation (`Theorem 4`):**
   - Proves unconditionally `m_Q < M_Q^{1L} < M_Q^{2L}` for all `a = α_s/π > 0` and `K_2 > 0`, and strict growth of the 2-loop pole ratio with `a` and `K_2`, evaluated by the probe as `R_{2L, t} < R_{2L, b} < R_{2L, c}` (`1.0557 < 1.1420 < 1.3000`) and 2L/1L shift ratios `0.214 < 0.487 < 0.946` (`M_t^{pole, 2L} = 172.514 GeV`, `-0.19σ` vs PDG 2024 `172.57 ± 0.29 GeV`).

4. **Quark Koide-Analog Algebraic Obstructions (`Theorems 5–7`, Honest No-Go Against Naive Quark Koide Universality):**
   - **Universal `5 ×`-Gap Obstruction (`Theorem 5`):** `3 C_2 - 2 e_1² = (s_3 - 5(s_1 + s_2))(s_3 + s_1 + s_2) + 6(s_1² + s_1 s_2 + s_2²) > 0` for ALL `s_1, s_2 > 0` with `5(s_1 + s_2) ≤ s_3` — simultaneously excluding `Q = 2/3` on common-scale `M_Z` `(c, b, t)` (`Q = 0.7143`), `(d, s, b)` (`Q = 0.7454`), and `(u, c, t)` (`Q = 0.8388 > 4/5`)!
   - **Georgi–Jarlskog Down-Quark Sign (`Theorem 6`, sharp):** if the charged leptons satisfy Koide exactly on the heavy branch, the Georgi–Jarlskog triple `(3 m_e, m_μ/3, m_τ)` has `Q(d, s, b) > 2/3` exactly when `3 m_e < m_μ`, and `Q(d, s, b) = 2/3` exactly at `m_μ = 3 m_e`. The boundary case is the exchange of the two light entries, under which the Koide defect is symmetric. Flavour-blind running does not change the sign.
   - **Cross-Charge `Q(c, b, t)` Scheme Crossover & `F11` Anti-Koide Sign (`Theorem 7`):** `Q(c, b, t)` crosses `2/3` strictly as a scheme/renormalon artifact (`0.7143` at common `M_Z` → `0.6646` at self-scale `MS̄` → `0.6502` at 2L pole), and `F11`'s `c_{10} = [3]_q² > 9` charm lift pushes `Q(c, b, t)` *further below* `2/3` (`W_c < 0`).
   - Continuum 4-loop QCD/EW threshold matching remains honestly isolated in zero-instance `HeavyQuarkTriadThresholdPremise` (`fake_retirements = 0`).

## 2. Lean 4 Declaration Inventory (`QOU.MassTheory.HeavyQuarkTriadAndYukawaThresholdBridge`)

8 numbered theorems, helper lemmas, the premise structure `HeavyQuarkTriadThresholdPremise` with no global instance, and `heavyQuarkTriadThresholdPremise_nonempty`, which shows that the premise is not vacuous. Theorem 2 states its conclusions as equivalences in the ratio `F`; the earlier hypothesis `F > 2` is gone.
