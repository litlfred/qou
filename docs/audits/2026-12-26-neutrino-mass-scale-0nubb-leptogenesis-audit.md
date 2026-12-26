# Audit Note: Non-Circular Neutrino Absolute Mass Scale ($\sum m_\nu$, KATRIN $m_\beta$, $0\nu\beta\beta$ $|m_{\beta\beta}|$) & Thermal Leptogenesis ($M_R$, Davidson–Ibarra $\varepsilon_1$, $\eta_B$) Bridge (`F2 + F3 + F6 + F10`)

- **Date:** 2026-12-26
- **Branch:** `antigravity/fn-neutrino-mass-sum-0nubb-leptogenesis-bridge`
- **Lean 4 Module (Stage-T2):** `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutrinoMassScaleZeroNuBetaBetaAndLeptogenesisBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Witness Probe (`115/85-dps`):** `computations/standard_model/neutrino_mass_scale_0nubb_leptogenesis_probe.py`
- **Certified Witness Artifact:** `computations/standard_model/neutrino-mass-scale-0nubb-leptogenesis.witness.json`
- **Volume III Falsifier Cross-Reference:** `folio/quantum-observable-universe/predictions-and-falsifiers/juno-ordering-and-mass-triad.md`
- **Anti-Fit / Honesty Status:** `fitted_parameters = 0`, `free_parameters = 0`, `selected = "none"`, `fake_retirements = 0` (`scripts/named-choices-baseline.json` and `intro-named-choices.md` untouched).

---

## 1. Scientific & Algebraic Summary

This audit documents the pure Stage-`T2` (`[CommRing R]` / `[IsStrictOrderedRing R]`) formalization and dual-engine `115/85-dps` certification of two coupled zero-fit bridges across `F2 + F3 + F6 + F10`:

1. **Neutrino Absolute Mass Triad ($\sum m_\nu$, KATRIN $m_\beta^2$, $0\nu\beta\beta$ $|m_{\beta\beta}|$):**
   - Connects QOU's `F3` linear mass ratio $s_r = 16 h^2 / [2]_q^2 = 16\tanh^2(\ln q)$ and mass-squared ratio $r_{\mathrm{sq}} = s_r^2$ directly to the `N70/F2` Sweedler step $w(q) = q^2 - 1$ via $[2]_q^2 = h^2 + 4$ and $h^2 = w(q)^2 q^{-2}$, proving constructively on the proton-pin bracket $1109 \le 1000 q \le 1111$ that $17/100 < s_r < 18/100 < 1/5$ and $289/10000 < r_{\mathrm{sq}} < 324/10000 < 1/25$.
   - Proves the exact `NO` ($m_1 < m_2 < m_3$) vs `IO` ($m_3 < m_1 < m_2$) ordering dichotomy and cosmological mass-sum floors: $\sum m_\nu^{\mathrm{NO}} \ge \sqrt{\Delta m_{21}^2} + \sqrt{\Delta m_{31}^2}$, $\sum m_\nu^{\mathrm{IO}} > \frac{19}{10}\sqrt{|\Delta m_{32}^2|}$, and the strict global separation $\sum m_\nu^{\mathrm{NO}}(m_1 = 0) < \sum m_\nu^{\mathrm{IO}}(m_3)$ for every $m_3 \ge 0$ (linking JUNO mass-ordering resolution and DESI/Euclid $\sum m_\nu$ constraints).
   - Proves exact KATRIN $m_\beta^2 = \sum_i |U_{ei}|^2 m_i^2$ decompositions under PMNS first-row unitarity, the exact SOS Cauchy–Schwarz variance identity, strict sandwiches $m_1^2 < m_\beta^2 < m_3^2$ (`NO`) and $m_3^2 < m_\beta^2 < m_2^2$ (`IO`), and strict separation $m_\beta^2(\mathrm{NO}, 0) < m_\beta^2(\mathrm{IO}, 0)$.
   - Proves pure-ring $0\nu\beta\beta$ Majorana phase envelopes over $R \times R$ (zero $\mathbb{C}$, zero square roots) via Lagrange projection: $(a_1 - a_2 - a_3)^2 \le |m_{\beta\beta}|^2 \le (a_1 + a_2 + a_3)^2$, establishing:
     - The **unconditional strictly non-zero `IO` floor** $0 < (u_1 m_1 - u_2 m_2 - u_3 m_3)^2 \le |m_{\beta\beta}|^2$ for EVERY $m_3 \ge 0$ and ALL Majorana phases (directly testable by LEGEND-1000 and nEXO);
     - The exact **`NO` Majorana cancellation funnel** via Heron's discriminant $4 a_1^2 a_2^2 - (a_3^2 - a_1^2 - a_2^2)^2 = (a_1+a_2+a_3)(a_1+a_2-a_3)(a_1+a_3-a_2)(a_2+a_3-a_1) \ge 0$.

2. **Thermal Leptogenesis ($k_R = 14$ Seesaw Window, Davidson–Ibarra $\varepsilon_1$, Washout $K$, $\eta_B$):**
   - Formalizes the exact cleared Davidson–Ibarra CP-asymmetry ceiling $16\pi v^2 |\varepsilon_1| \le 3 M_1 (m_3 - m_1)$, degenerate-mass vanishing ($m_3 = m_1 \implies \varepsilon_1 = 0$), exact Harvey–Turner sphaleron & SM entropy-dilution rational lock $371063\, d_{\mathrm{SM}} = 3612$, universal baryon-asymmetry bound $371063 \cdot 16\pi v^2 \eta_B \le 10836 M_1 m_3$, and strong-washout $K = \tilde m_1 / m_* > 1$ with exact `F3` scaling $K_2 = s_r K_3 < K_3$.
   - Proves constructively on the proton-pin bracket $1109 \le 1000 q \le 1111$ that the `k_R = 14` Sweedler seesaw scale $M_{14} (q^2 - 1)^{14} = M_Z$ lies strictly in $5 \cdot 10^8 M_Z < M_{14} < 10^9 M_Z$ (over $50\times$ above the Davidson–Ibarra floor $\sim 10^7 M_Z$ and over $10^7\times$ below the gravitino/Planck ceiling $\sim 10^{17} M_Z$), while transparently proving the $k = 15$ (`qou-qk25`) step $4 M_{14} < M_{15} < 5 M_{14}$ (`selected = "none"`).

---

## 2. Lean 4 Formalization Ledger (Stage-T2)

- **Module:** `QOU.StandardModel.NeutrinoMassScaleZeroNuBetaBetaAndLeptogenesisBridge`
- **Verification:** `bash scripts/lean-direct-cone.sh QOU.StandardModel.NeutrinoMassScaleZeroNuBetaBetaAndLeptogenesisBridge` → `done: ok=1` (0 errors, 0 warnings)
- **Linter:** `python3 scripts/lean-best-practices-lint.py ... --fail-on minor` → `critical=0, major=0, minor=0`
- **Hygiene:** `0 sorry`, `0` custom axioms, `0 Matrix`, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Classical`, `0 by_contra`, `0 grind`, `0 native_decide`, `0 Float`.
- **Declaration Count:** **7 public theorems**, 8 private helper lemmas, 11 public definitions/structures (**18 public declarations**).

| # | Theorem | Algebraic Domain | Result |
|---|---|---|---|
| 1 | `f3_rinv_cleared_identity_and_proton_bracket_lock` | `[IsStrictOrderedRing R]` | `[2]_q² = h² + 4`, `h² = w² qi²`, `17/100 < s_r < 18/100 < 1/5`, `289/10000 < s_r² < 324/10000 < 1/25` |
| 2 | `neutrino_mass_ordering_dichotomy_and_sigma_floors` | `[IsStrictOrderedRing R]` | `NO` vs `IO` dichotomy, `s21 + s31 ≤ Σm_ν^{NO}`, `19 s31 < 10 Σm_ν^{IO}`, `Σm_ν^{NO}(0) < Σm_ν^{IO}` |
| 3 | `katrin_effective_mass_sq_unitarity_and_ordering_lock` | `[IsStrictOrderedRing R]` | Exact `NO`/`IO` `m_β²` decompositions, SOS Cauchy–Schwarz, `m₁² < m_β² < m₃²`, `m_β²(NO,0) < m_β²(IO,0)` |
| 4 | `majorana_0nubb_complex_phase_envelope_and_io_strict_floor` | `[IsStrictOrderedRing R]` | Pure `R × R` Lagrange lower envelope, unconditional strict `IO` floor, Heron `NO` cancellation funnel |
| 5 | `davidson_ibarra_ceiling_and_thermal_leptogenesis_bounds` | `[IsStrictOrderedRing R]` | `371063 d_SM = 3612`, Davidson–Ibarra ceiling & baryon bound `≤ 10836 M₁ m₃`, `K > 1`, `K₂ = s_r K₃ < K₃` |
| 6 | `kr14_n70_seesaw_window_between_di_and_planck` | `[IsStrictOrderedRing R]` | `5·10⁸ M_Z < M₁₄ < 10⁹ M_Z` strictly between DI & Planck, plus honest `4 M₁₄ < M₁₅ < 5 M₁₄` |
| 7 | `neutrino_triad_and_leptogenesis_section3b_cond_master` | `[IsStrictOrderedRing R]` | Zero-instance `§3b-cond` structure `NeutrinoTriadAndLeptogenesisPremise` & unified closure |

---

## 3. Dual-Engine `115/85-dps` Witness Results

Computed at `FLINT_DPS = 115` (`flint.arb`), `WORK_DPS = 115` (`with mp.workdps(115):`), `OUT_DPS = 85`, plus exact `SymPy` polynomial certification over $\mathbb{Z}[\dots]$:

- **Exact SymPy Stage-T2 Identities:** All 7 algebraic & integer certificates pass identically (`all_exact_identities_zero = True`).
- **Max Algebraic Identity Residual (115 dps):** `2.03e-115` (`< 1e-108` gate).
- **Max FLINT vs mpmath Discrepancy (115 dps):** `4.02e-101` absolute (`1.25e-110` relative on $M_{15}/M_Z \approx 3.28 \times 10^9$).
- **F3 Proton-Pinned Ratio:** $s_r = 16\tanh^2(\ln q_0) = 0.172935248\dots$, $r_{\mathrm{sq}} = s_r^2 = 0.029906600\dots$.
- **Dimensionless Triad (normalized to $m_{\mathrm{atm}} = 1$, Arm A reactor-shifted Bring TBM):**
  - $\sum m_\nu^{\mathrm{NO}}(0) / m_{\mathrm{atm}} = 1.172935$ vs $\sum m_\nu^{\mathrm{IO}}(0) / m_{\mathrm{atm}} = 1.984933$ (`IO / NO = 1.6923`, $+69.2\%$ gap);
  - KATRIN $m_\beta(\mathrm{NO}, 0) / m_{\mathrm{atm}} = 0.175968$ vs $m_\beta(\mathrm{IO}, 0) / m_{\mathrm{atm}} = 0.978778$;
  - $0\nu\beta\beta$ `NO` ($m_1 = 0$) band $[0.030836, 0.074542]$, exact cancellation $|m_{\beta\beta}|^2 < 10^{-114}$ inside the `NO` funnel at $m_1 / m_{\mathrm{atm}} = 1/12$;
  - $0\nu\beta\beta$ **unconditional `IO` floor** $|m_{\beta\beta}| / m_{\mathrm{atm}} \ge 0.358653 > 0$ (all $m_3 \ge 0$, all Majorana phases).
- **`k_R = 14` Thermal Leptogenesis Window:**
  - $w_0 = q_0^2 - 1 = 0.232052454$, $M_{14} / M_Z = 7.61717 \times 10^8 \in (5\times 10^8, 10^9)$ (honest $k = 15$: $M_{15}/M_Z = 3.28252 \times 10^9$, $M_{15}/M_{14} = 4.30937 \in (4, 5)$);
  - $d_{\mathrm{SM}} = 3612 / 371063 = 0.0097342$;
  - Across hierarchical $M_1 / M_3 \in \{w_0^2, w_0^3, w_0^4\}$, $\varepsilon_1^{\mathrm{DI,max}} \in [8.65\times 10^{-5}, 1.61\times 10^{-3}]$ and $\eta_B^{\mathrm{max}} \in [8.42\times 10^{-9}, 7.82\times 10^{-7}]$ at $\kappa_f \in \{0.01, 0.05\}$;
  - Strong washout $K_3 = w_0^{-2} = 18.57 > K_2 = s_r K_3 = 3.21 > 1$.

---

## 4. Honest `§3b-cond` Boundary (`fake_retirements = 0`)

No `F`-table or `N`-table row is retired (`fake_retirements = 0`, `selected = "none"`). The unfixed Majorana CP phases $(\alpha_{21}, \alpha_{31})$, lightest neutrino mass anchor $m_{\mathrm{lightest}}$, Boltzmann washout efficiency $\kappa_f$, and UV right-handed neutrino R-matrix / rung assignment ($k_R = 14$ vs $k = 15$) remain explicitly isolated inside the zero-instance structure `NeutrinoTriadAndLeptogenesisPremise`.
