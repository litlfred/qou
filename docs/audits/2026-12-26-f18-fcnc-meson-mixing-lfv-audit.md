# `F18` Non-Circular Rare FCNC, Neutral Meson Mixing (`ΔM_s`, `ΔM_d`, `ε_K`) & LFV (`K_L → μ e`, `μ → e γ`, `B_s → μ⁺μ⁻`) Structural Audit

**Date:** 2026-12-26
**Row / Scope:** `F18` (`qou-2laq`) coupled to `F9` (Bring-curve CKM), `QOUKaonBagParameterBKAndLargeNcBridge` ($B_K^{\mathrm{QOU}}$), and Volume III rare-FCNC falsifiers (`proton-decay-and-rare-fcnc-falsifiers.md`).
**Formal Artifacts:**
- Stage-`T2` Lean 4: [`QOU.StandardModel.F18FcncMesonMixingAndLfvSuppressionBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/F18FcncMesonMixingAndLfvSuppressionBridge.lean) (registered in `QOU.lean`; **9** constructive theorems, `0 sorry`, `0` custom axioms, `0 Matrix`, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Classical`, `0 by_contra`, `0 grind`, `0` global instances, `0/0/0` lint).
- Dual 400-bit FLINT / 115-dps `mpmath` + exact `SymPy` probe & witness:
  [`f18_fcnc_meson_mixing_lfv_probe.py`](../../computations/standard_model/f18_fcnc_meson_mixing_lfv_probe.py),
  [`f18-fcnc-meson-mixing-lfv.witness.json`](../../computations/standard_model/f18-fcnc-meson-mixing-lfv.witness.json) (`5/5` pure algebraic assertions, `16/16` SymPy zero defects, `< 1e-110` FLINT-vs-`mpmath`, `0` measurement-based pass/fail gates, `0` measured literals in model expressions, `0` new `F22–F30` tags, `fitted_parameters = 0`, `selected = "none"`).

---

## 1. Exact Tree-Level GIM & Pati–Salam `(3B, L)` Selection Rules (Theorems 1–3)

1. **Matrix-Free 3-Family GIM Cancellation (Theorem 1, pure `[CommRing R]`):**
   For any 3-family unitary mixing columns satisfying off-diagonal orthogonality $\sum_i V_{ia}^* V_{ib} = 0$ ($a \neq b$), flavor-universal tree-level $Z$-mediated $\Delta F = 1$ and $\Delta F = 2$ neutral currents vanish identically, any quark-mass-independent loop constant $F_0$ cancels identically, and degenerate quark masses annihilate the full 1-loop FCNC amplitude.
2. **Pati–Salam `SU(4)_C` `(3B, L)` Conservation & Proton Stability (Theorem 2):**
   With charges $(3B_q, L_q) = (1, 0)$, $(3B_\ell, L_\ell) = (0, 1)$, and vector leptoquark $(3B_X, L_X) = (1, -1)$, every tree-level $X_\mu$ four-fermion operator $(\bar q \ell)(\bar\ell q)$ satisfies $\Delta(3B) = 0$, $\Delta L = 0$, and $\Delta(3B + L) = 0$. Because $\Delta B = 1$ proton decay ($p \to e^+\pi^0$, $p \to \bar\nu K^+$) requires $\Delta(3B) = -3, \Delta L = -1$ ($\Delta(3B + L) = -4 \neq 0$), $X_\mu$ exchange at $M_{4C}^{(7)}$ is **identically forbidden** from inducing proton decay while mediating $\Delta(3B) = 0, \Delta L = 0$ LFV ($K_L \to \mu e$, $B_s \to \mu e$) and $B_s \to \mu^+\mu^-$.
3. **Quartic $M_{4C}^{-4}$ LFV Suppression (Theorem 3):**
   On $1109/1000 < q_0 < 1110/1000$ ($0 < 4 s_0 < 1$):
   - $(M_{4C}^{(7)} / M_Z)^4 = s_0^{-28} > 4^{28}$ ($\approx 5.80\times 10^{17}$);
   - $k_{4C} = 7$ vs $k_{4C} = 6$ separates $\mathrm{BR}(K_L \to \mu e)$ by $s_0^{-4} = 344.87\times > 256\times$;
   - Option A ($M_{4C} := M_U^{(20)}$) adds a further $s_0^{-52} = 9.76\times 10^{32}\times > 4^{52}$ suppression;
   - $M_{4C}^{-4}$ cancels identically in the $\mathrm{BR}(B_s \to \mu e) / \mathrm{BR}(K_L \to \mu e)$ ratio.

---

## 2. Neutral Meson Mixing (`ΔM_s / ΔM_d`, `ε_K`), `H_2` MFV Alignment & `N_R` LFV (Theorems 4–6)

1. **Neutral Meson Mixing & Golden MFV Cross-Ratio (Theorem 4):**
   Short-distance Inami–Lim factors cancel identically in both $\Delta M_s / \Delta M_d = (M_{B_s}/M_{B_d})\xi_B^2 \lvert V_{ts}/V_{td}\rvert^2$ and $\mathrm{BR}(B_s \to \mu^+\mu^-)/\mathrm{BR}(B_d \to \mu^+\mu^-)$, combining into the exact CKM-, decay-constant-, and loop-free golden MFV cross-ratio:
   $$\tau_{B_s} B_{B_d}\,\Delta M_s\,\mathrm{BR}(B_d \to \mu^+\mu^-) = \tau_{B_d} B_{B_s}\,\Delta M_d\,\mathrm{BR}(B_s \to \mu^+\mu^-).$$
   Meanwhile $\varepsilon_K$ scales strictly linearly in QOU's kaon bag parameter $B_K^{\mathrm{QOU}}$.
2. **`H_2` (`1.693 TeV`) vs `M_{4C}` (`2.51e6 GeV`) 5-Rung Separation & MFV Boundary (Theorem 5):**
   $M_{4C}^{(7)} / M_{H_2}^{(2)} = s_0^{-5} > 1024$ forces a $> 4^{20}$ ($\approx 4.88\times 10^{12}\times$) quartic rate separation. Under Glashow–Weinberg NFC / MFV alignment ($\Gamma_{sd} = 0$), tree-level $H_2$ $\Delta F = 2$ vanishes identically ($C_4 = 0$); any nonzero $\Gamma_{sd} \neq 0$ produces strict $C_4 < 0$.
3. **Seesaw `N_R` (`M_R^{(14)}`) Quartic `μ → e γ` Lock (Theorem 6):**
   $(M_R^{(14)} / M_{4C}^{(7)})^4 = s_0^{-28} > 4^{28}$ ($\approx 5.80\times 10^{17}\times$ beyond $M_{4C}^4$), locking $4 M_R^4 \eta^2 = v^4 y_\nu^4$ and $\mathrm{BR}(\mu \to e\gamma) \approx 2.28\times 10^{-47}$ (vs MEG II 2024 $< 3.1\times 10^{-13}$).

---

## 3. Honest Residual Boundary (`fake_retirements = 0`)

No edits are made to `scripts/named-choices-baseline.json` or `intro-named-choices.md`. Theorem 7 isolates three explicit open premises behind `F18FcncMesonMixingLfvPremise` (zero global instances):
1. Glashow–Weinberg NFC / MFV Yukawa-basis alignment of the heavy $(2,1)$-hook doublet $H_2$;
2. The UV Pati–Salam quark–lepton mixing angle $\theta_{\mathrm{PS}}$ setting the absolute normalization of $\mathrm{BR}(K_L \to \mu e)$ at $M_{4C}^{(7)}$;
3. Final discrete `F9` CKM ribbon-dressing subset selection (`(0,0,1,0)` vs `(1,1,1,0)`).
