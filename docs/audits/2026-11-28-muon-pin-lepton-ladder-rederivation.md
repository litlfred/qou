# Audit: Muon-Pin & Quantitative Lepton-Ratio Rederivation on the `2026-11-28` Least-Crossing 2-Component Link Ladder

- **Date:** `2026-11-28`
- **Target Ladder (`docs/coordination/owner-rulings.md` row 24):** Least-crossing non-split prime 2-component closures of odd 3-braids:
  - $e = \sigma_0 \sigma_1 \sigma_0 = \Delta_3$ — **Hopf link** $2^2_1$ ($2$ crossings, $\mathrm{lk}_\parallel = +1$, $\mathrm{Vol} = 0$)
  - $\mu = \sigma_0^4 \sigma_1^{-1}$ — **Solomon torus link** $T(2, 4) = 4^2_1$ ($4$ crossings, $\mathrm{lk}_\parallel = +2$, $\mathrm{Vol} = 0$)
  - $\tau = \sigma_0^2 \sigma_1^{-1} \sigma_0 \sigma_1^{-1}$ — **Whitehead link** $5^2_1$ ($5$ crossings, $\mathrm{lk} = 0$, $\mathrm{Vol} = 4 G_{\mathrm{Catalan}} = 3.6638623767\dots$)
- **Lean 4 Companions (`0 sorry`, `[CommRing R]` / `[OrderedRing]`, `0` `[Field]` binders):**
  - `folio/quantum-observable-universe/lean/QOU/Observations/LeptonTwoColourHabiroRatio.lean`
  - `folio/quantum-observable-universe/lean/QOU/StandardModel/KoideFiniteQSectorDriftExclusion.lean`
- **85-dps Proton-Pinned Witness (`0` `float64`):**
  - `computations/probes/muon_pin_lepton_ladder_rederivation_probe.py`
  - `computations/probes/muon-pin-lepton-ladder-rederivation-probe.witness.json` (`q0Anchor = "proton"`)

---

## Executive Summary

| # | Mechanism / Hypothesis Tested | Verdict | Exact Theorem or 85-dps Proton-Pinned Measurement |
|---|---|---|---|
| **1** | **Proton Pin $q_0^{(p)}$ vs Held Muon Pin $q_0^{(\mu)}$ (`CAL-2` $\mathrm{Vol}(4_1)/\hbar_q^2$)** | **ON HOLD JUSTIFIED (`+211.21 ppb`, `+9.49σ`; zero unproved fix adopted)** | At $q_0^{(p)} = 1.1099785827513808\dots$, $\mathrm{Vol}(4_1)/\hbar_q^2 = 206.76832637067389\dots$ vs CODATA-2022 $206.7682827(46)$ (`+211.21 ppb`, $\Delta q_0 / q_0 = -11.61\;\mathrm{ppb}$). Unadopted scale $-(\alpha_{\mathrm{EM}}/\pi)\hbar_q^4 = -2.2387\times 10^{-7}$ lies within $6\%$ of $\varepsilon_{\mu p} = -2.1121\times 10^{-7}$ without diagram derivation. |
| **2** | **Brannen Rational Phase Conjecture ($\delta = 2/9$ rad)** | **CLEANLY REFUTED (`+9.834 ppm`, `+442σ`)** | $\delta_{\mathrm{CODATA}} = 0.2222220471\dots\;\mathrm{rad}$; exact $\delta = 2/9$ predicts $m_\mu / m_e = 206.77031597\dots$ (`+9.834 ppm = +442.1σ` off CODATA — **$46.6\times$ worse** than proton-pinned $\mathrm{Vol}(4_1)/\hbar_q^2$). |
| **3** | **All-Spin Rosso–Jones $J_\mu$ & Universal Spin-$1/2$ Habiro Ratio $H_{\tau, 1} / H_{\mu, 1}$** | **UNCONDITIONAL `[CommRing R]` THEOREM** | `mu_rosso_jones_two_colour_identities`, `mu_spin_half_all_b_habiro_factorization`, and `universal_spin_half_habiro_ratio_mu_tau` prove $q^2(C_\tau(1, b; q) - 1) = (q^2 - 1)(C_\mu(1, b; q) - 1)$ across all $b \ge 1$, deriving `#9983`'s Casimir jet ratio $\kappa_3(\tau)/\kappa_2(\mu) = (4/3)/(2/3) = 2$ from $1 - q^{-2} \sim 2(q - 1)$. |
| **4** | **Kazhdan–Lusztig $\tau_{\mathrm{sym}}$ vs Dipper–James $\tau_{\mathrm{GenDeg}}$ Duality** | **UNCONDITIONAL `[CommRing R]` THEOREM** | `kazhdan_lusztig_vs_generic_degree_trace_duality` derives $\tau_{\mathrm{sym}}(e) = 0$, $\tau_{\mathrm{sym}}(\tau) = (q - q^{-1})^3$ and $\tau_{\mathrm{GenDeg}}(\mu) = 0$, $\tau_{\mathrm{GenDeg}}(e) = \tau_{\mathrm{GenDeg}}(\tau) = -\tau_{\mathrm{sym}}(\mu)$ from dual Schur weights $(1, q^2(q^2 + 1), q^6)$ vs $(q^6, q^2(q^2 + 1), 1)$. |
| **5** | **Full-Twist Crossover (`1 / \tau_D(\Delta_3^2 W)`) vs Framed GNS Norm** | **UNCONDITIONAL `[OrderedRing]` THEOREM** | `fullTwistTauD_ladder_differences` & `fullTwistMuTauCofactor_sign_inversion_and_bracket` prove that $\tau_D(\Delta_3^2 \mu) - \tau_D(\Delta_3^2 \tau)$ changes sign across $q_* = 1.09614537826\dots \in (109/100, 11/10)$, inverting $\mu \leftrightarrow \tau$ near $q \to 1^+$ (unlike zero-writhe framed GNS $\|\widetilde{W}\|_D^2$, which is monotone for all $q > 1$). |
| **6** | **Finite-$q_0$ `TL_3` $\equiv$ `V^{⊗3}` Koide Sector Drift vs $1 : 1$ Equipartition** | **UNCONDITIONAL `[OrderedRing]` IDENTITY + `-1,402.6σ` EXCLUSION** | `tl3_convD_schur_weyl_sector_ratio_equivalence` & `finite_q_sector_drift_strictly_breaks_koide` prove $2 y_{(2,1)}^D / y_{(3)}^D \equiv 2[2]_q / [4]_q \equiv 2 q^2 / (q^4 + 1)$, yielding $Q(q_0^{(p)}) = 0.65953808\dots$ (**`-1,402.6σ`** vs PDG-2024 `0.66666446(508)`), while `naive_two_to_one_sector_ratio_excluded` proves $R_{\mathrm{sd}} = 2$ (`Q = 1`) is impossible on $R_{>0}^3$. Undressed $1:1$ norm equipartition ($Q = 2/3$, `+0.43σ`) gives $m_\tau / m_e = 3477.4423$ (`+1.21σ` PDG-2024). |

---

## 1. Exact Proton-Pin vs Held Muon-Pin Comparison (`85 dps`, Zero Fitting)

- **Active proton-pinned deformation parameter:**
  $$q_0^{(p)} = 1.10997858275138080759166909561076887987449912187357873607281424\dots$$
- **Held legacy muon-pinned value (`on_hold`, comparison only):**
  $$q_0^{(\mu)} = 1.10997859564273904668179512938000175270006556102901155697404577\dots$$
  $$\Delta q_0 = q_0^{(p)} - q_0^{(\mu)} = -1.2891358239090126\times 10^{-8} \quad (-11.61406\;\mathrm{ppb}).$$
- **Legacy `CAL-2` formula at $q_0^{(p)}$:**
  $$\frac{\mathrm{Vol}(4_1)}{\hbar_{q_0^{(p)}}^2} = 206.7683263706738902896095864\dots \quad (+211.20586\;\mathrm{ppb},\; +9.49\sigma\text{ vs CODATA-2022}).$$
- **Melvin–Morton–Rozansky / Rationality Obstruction on Bare $T(2, 4)$:**
  Both $e = 2^2_1$ and $\mu = T(2, 4) = 4^2_1$ are torus links with hyperbolic volume $\mathrm{Vol} = 0$, and every finite-spin Reshetikhin–Turaev / Hecke / `TL_3` trace on $(e, \mu, \tau)$ evaluates in $\mathbb{Q}(q_0^{(p)})$ (`[2]_{q_0}/\hbar_q^2 = 204.8343`, `-0.935%` vs $m_\mu / m_e$; pre-trace $(1, 1)$-tangle Schur eigenvalues lie in $[2.033, 5.388]$ across $a, b \le 3$). In 3D hyperbolic Dehn surgery, the Whitehead link $\tau = 5^2_1$ ($\mathrm{Vol} = 4 G = 3.663862$) is the universal 2-cusp parent whose $(-1/m)$-fillings on one unknotted component produce $3_1$ ($m = +1$), $4_1$ ($m = -1$, $\mathrm{Vol} = 2.029883$), and $5_2$ ($m = +2$, $\mathrm{Vol} = 2.828122$), isolating why $\mathrm{Vol}(4_1)$ cannot arise from bare finite-spin traces on $\mu = \sigma_0^4 \sigma_1^{-1}$ without a companion-surgery or hyperbolic regulator bridge.

---

## 2. All-Spin Habiro Ratio & Hecke Trace Duality (`LeptonTwoColourHabiroRatio.lean`)

1. **All-Spin Spin-$1/2$ Habiro Factorization on $\mu = T(2, 4)$:**
   Writing $X = q^b$, $J_\mu(V_1, V_b; q) = q^{-2b - 4}[b]_q + q^{2b}[b + 2]_q$ and $[2]_q [b + 1]_q = [b]_q + [b + 2]_q$ reduce $J_\mu(V_1, V_b; q) - [2]_q [b + 1]_q$ to the `[CommRing R]` polynomial identity
   $$(1 - q^4 X^2)(X^2 - 1) + q^2 X^2 (X^2 - 1)(q^4 X^2 - 1) = (X^2 - 1)(q^4 X^2 - 1)(q^2 X^2 - 1),$$
   proving $C_\mu(1, b; q) - 1 = H_{\mu, 1}(q)\,\phi_1(1; q)\,\phi_1(b; q)$ for **every** $b \ge 1$ with
   $$H_{\mu, 1}(q) = \frac{(q^2 - 1)^2}{(q^2 + 1)(q^4 + q^2 + 1)}, \qquad
     H_{\tau, 1}(q) = \frac{(q^2 - 1)^3}{q^2 (q^2 + 1)(q^4 + q^2 + 1)} = (1 - q^{-2})\,H_{\mu, 1}(q).$$
2. **Trace Duality & Full-Twist Crossover:**
   - Kazhdan–Lusztig $\tau_{\mathrm{sym}}$ (`(1, q^2(q^2+1), q^6)`) vanishes at $e$ and equals $(q - q^{-1})^3$ at $\tau$, whereas Dipper–James $\tau_{\mathrm{GenDeg}}$ (`(q^6, q^2(q^2+1), 1)`) vanishes at $\mu$ and equates $e$ with $\tau$ at $+(q^2 - 1)(q^4 - q^2 + 1)/q^3 = -\tau_{\mathrm{sym}}(\mu)$.
   - Full-twist $\tau_D(\Delta_3^2 \mu) - \tau_D(\Delta_3^2 \tau) = \frac{(q^2 - 1) P_{14}(q)}{q^3 (q^2 + 1)^2}$ with $P_{14}(q) = q^{14} + q^{10} - 2 q^8 + q^6 - 2 q^4 + q^2 - 2$ has $P_{14}(1) = -2 < 0$, $P_{14}(109/100) < 0$, and $P_{14}(11/10) > 0$, proving sign inversion across $q_* = 1.09614537826\dots$ and separating it structurally from zero-writhe framed GNS $\|\widetilde{W}\|_D^2$.

---

## 3. Koide Sector-Drift Exclusion (`KoideFiniteQSectorDriftExclusion.lean`)

Over any `[CommRing R]`, `q3SchurWeylSingletDim q * (2 * q ^ 2) = q3SchurWeylDoubletDim q * (q ^ 4 + 1)`, so finite-$q$ `TL_3` Convention-D weights and `V^{⊗3}` Schur–Weyl quantum dimensions produce the **identical** deformed doublet-to-singlet ratio $R_{\mathrm{sd}}(q) = 2 q^2 / (q^4 + 1) < 1$ for every $q^2 \neq 1$:
- At $q_0^{(p)}$, $Q(q_0^{(p)}) = (1 + R_{\mathrm{sd}}(q_0^{(p)}))/3 = 0.6595380803\dots$ (`-7,126.4 ppm` = **`-1,402.6σ`** vs PDG-2024 $Q_{\mathrm{exp}} = 0.66666446(508)$), and its inverse gives $0.67395103\dots$ (`+1,434.1σ`).
- Naive dimension-ratio weighting $R_{\mathrm{sd}} = \dim V_{(2, 1)} / \dim V_{(3)} = 2$ forces $Q = 1$ (`+65,605σ`) and is strictly impossible anywhere on $R_{>0}^3$.
- Therefore Koide's $Q = 2/3$ (`+0.43σ` vs PDG-2024) requires **undressed $q$-independent $1 : 1$ Euclidean norm equipartition** (`KoideSingletDoubletEquipartitionBridge`), which predicts $m_\tau / m_e = 3477.442306\dots$ (`1776.969 MeV`, `+0.44σ` vs PDG-2024 $1776.93(9)\;\mathrm{MeV}$ and `+0.91σ` vs CODATA-2022 $1776.86(12)\;\mathrm{MeV}$) from $(1, r_\mu^{(p)})$ with zero free parameters while leaving the single middle-generation scale $r_\mu = m_\mu / m_e$ open on the held muon-pin rederivation track.
