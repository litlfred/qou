# `F18` + `N63` Residual Atoms: Heavy `(2,1)`-Hook Doublet `H_2` Decoupling & `N28` Curved-`q(x)` Palatini `ξ R |H|²` Audit

**Date:** 2026-12-26
**Rows:** `F18` (`qou-2laq`) + `N63` (`qou-4ty0`), coupled to `N28` (central-metric Palatini) & `N32` (bar-evenness).
**Formal Artifacts:**
- Stage-`T2` Lean 4: [`QOU.StandardModel.F18N63HeavyDoubletDecouplingAndPalatiniXiBridge`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/F18N63HeavyDoubletDecouplingAndPalatiniXiBridge.lean) (registered in `QOU.lean`; **9** constructive theorems, `0 sorry`, `0` custom axioms, `0 Matrix`, `0 [Field]`, `0 ℝ/ℂ/ℚ`, `0 Classical`, `0 by_contra`, `0` global instances, `0/0/0` lint).
- Dual 400-bit FLINT / 115-dps `mpmath` + exact `SymPy` probe & witness:
  [`f18_n63_h2_decoupling_palatini_xi_probe.py`](../../computations/standard_model/f18_n63_h2_decoupling_palatini_xi_probe.py),
  [`f18-n63-h2-decoupling-palatini-xi.witness.json`](../../computations/standard_model/f18-n63-h2-decoupling-palatini-xi.witness.json) (`6/6` pure algebraic assertions, `22/22` SymPy zero defects, `< 1e-110` FLINT-vs-`mpmath`, `0` measurement-based pass/fail gates, `0` measured literals in model expressions, `fitted_parameters = 0`, `selected = "none"`).

---

## 1. Pillar 1 — Dynamical Heavy `(2,1)`-Hook Doublet `H_2` Decoupling (`M_{H_2}^{(2)} ≈ 1.7 TeV ≫ v`)

1. **Exact Tree + 1-Loop Oblique `(S, T, U)` & Mass-Splitting Lock (Theorem 1):**
   - Tree level: $\Delta\rho_{\mathrm{tree}} = \Delta T_{\mathrm{tree}} = \Delta S_{\mathrm{tree}} = \Delta U^{(d=6)} = 0$.
   - Physical $H_2$ mass splittings obey the exact division-free identity
     $$4\,(m_{H^\pm}^2 - m_H^2)(m_{H^\pm}^2 - m_A^2) = v^4 (\lambda_4^2 - \lambda_5^2),$$
     directly locking 1-loop oblique shifts to $12 L_{16} M_2^2 \Delta\rho_{1\mathrm{L}} = v^2(\lambda_4^2 - \lambda_5^2)$ and $6\alpha L_{16} M_2^2 \Delta S_{1\mathrm{L}} = s_W c_W g_1 g_2 v^2 \lambda_4$, with exact twisted-custodial ($\lambda_4 = \pm\lambda_5 \Rightarrow \Delta\rho_{1\mathrm{L}} = 0$) and full $\mathrm{SO}(4)$ custodial ($\lambda_4 = \lambda_5 = 0 \Rightarrow \Delta\rho_{1\mathrm{L}} = \Delta S_{1\mathrm{L}} = 0$) protection, plus unconditional SOS non-positivity $c_{H\Box}^{1\mathrm{L}} \le 0$.
2. **Exact Higgs Couplings `h → WW*/ZZ*`, `h → γγ` & `κ_λ` Minimization (Theorem 2):**
   - Universal vector-boson coupling lock: $\Delta\kappa_W - \Delta\kappa_Z = -\Delta\rho$, with custodial $\Delta\kappa_W = \Delta\kappa_Z \le 0$.
   - Heavy charged-Higgs $h \to \gamma\gamma$ decoupling: $6 A_{\mathrm{SM}} M_2^2 \Delta\kappa_\gamma^{H^\pm} = \lambda_3 v^2$.
   - Exact $d = 6$ potential minimization ($V'(v) = 0, V''(v) = m_h^2 \implies v V'''(v) = 3 m_h^2 - 6 c_H v^4$): proves $m_h^2 \Delta\kappa_\lambda = -2 c_H v^4$, yielding tree-level $\Delta\kappa_\lambda^{\mathrm{tree}} \le 0$ ($m_h^2 M_2^2 \Delta\kappa_\lambda^{\mathrm{tree}} = -2\lambda_6^2 v^4$) and 1-loop custodial Coleman–Weinberg $3 L_{16} m_h^2 M_2^2 \Delta\kappa_\lambda^{1\mathrm{L}} = 2 \lambda_3^3 v^4$.
3. **Pure-$q_0$ `N63` Suppression at Rung $k = 2$ (Theorem 3):**
   - On $1109/1000 < q_0 < 1110/1000$, $16 M_Z < M_2$ and $256 M_Z^2 < M_2^2$ ($M_{H_2}^{(2)} / M_Z = s_0^{-2} = 18.571 \implies M_{H_2}^{(2)} \approx 1.693\;\mathrm{TeV}$), with strict $d = 4 + 2n$ suppression $\varepsilon^{2(n+1)} < \varepsilon^{2n}$.
   - Even at non-custodial $O(1)$ portal Benchmark B ($\lambda_3 = 1, \lambda_4 = 0.2$): $|\Delta T| \approx 6.11\times 10^{-5}$, $|\Delta S| \approx 5.61\times 10^{-5}$, $|\Delta\kappa_V| \approx 2.72\times 10^{-5}$, $|\Delta\kappa_\gamma| \approx 5.42\times 10^{-4}$, $|\Delta\kappa_\lambda^{1\mathrm{L}}| \approx 3.57\times 10^{-4}$ — orders of magnitude below LHC Run 2/3 and well inside HL-LHC projections!

---

## 2. Pillar 2 — Curved-`q(x)` Non-Minimal `ξ R |H|²` on `N28`'s Central-Metric Palatini Branch

1. **Exact Palatini vs Metric Weyl-Frame Kinetic Separation (Theorem 4):**
   Under $g_E = \Omega^2 g_J$ with $M_{\mathrm{Pl}}^2 \Omega^2 = M_{\mathrm{Pl}}^2 - \xi_c \phi^2$:
   $$M_{\mathrm{Pl}}^2 \Omega^4 K_\delta(\phi) = M_{\mathrm{Pl}}^2 - \xi_c (1 - 6\delta\xi_c)\phi^2 \qquad (\delta = 0\;\text{Palatini},\;\delta = 1\;\text{Metric}).$$
   Because Palatini treats $\Gamma$ as independent of $g$, $R_{\mu\nu}(\Gamma)$ is Weyl-invariant and **eliminates** the $+6\xi_c^2\phi^2/(M_{\mathrm{Pl}}^2 \Omega^4)$ conformal-mode kinetic boost:
   $$M_{\mathrm{Pl}}^2 \Omega^4 (K_{\mathrm{Met}} - K_{\mathrm{Pal}}) = 6\xi_c^2\phi^2 \ge 0,$$
   with $K_{\mathrm{Pal}} = K_{\mathrm{Met}} \iff \xi_c = 0 \lor \phi = 0$ and strict $K_{\mathrm{Pal}} < K_{\mathrm{Met}}$ whenever $\xi_c \neq 0, \phi \neq 0$.
2. **Benchmarks $\xi_c \in \{0, 1/12, 1/6\}$ & Higgs-Inflation Dichotomy (Theorem 5):**
   - At $\xi_c = 1/6$: Metric cancels $\phi^2$ identically ($M^2 \Omega^4 K_{\mathrm{Met}} = M^2$), whereas Palatini retains $M^2 - \phi^2/6 < M^2$ with gap $6 M^2 \Omega^4 (K_{\mathrm{Met}} - K_{\mathrm{Pal}}) = \phi^2$.
   - At Chamseddine–Connes $\xi_{\mathrm{SA}} = 1/12$: $24 M^2 \Omega^4 (K_{\mathrm{Met}} - K_{\mathrm{Pal}}) = \phi^2$.
   - At Higgs inflation ($\xi_H = -\xi_c > 0$): exact Palatini-vs-Metric dichotomy $6\xi_H r_{\mathrm{Pal}} = r_{\mathrm{Met}}$ (suppressing $r$ by $6\xi_H$), $\Lambda_{\mathrm{Pal}}^2 = \xi_H \Lambda_{\mathrm{Met}}^2$ (raising unitarity cutoff by $\sqrt{\xi_H}$), and strict Einstein-frame plateau ceiling $4\xi_H^2 V_E < \lambda M_{\mathrm{Pl}}^4$.
3. **`N32` Bar-Even Curved-`q(x)` Protection (Theorem 6):**
   `N32` parity ($h \mapsto -h$) kills linear $\xi_1 h = 0$ in $\xi(q) = \xi_0 + \xi_2 h^2$ and preserves $\Omega^2, K_{\mathrm{Pal}}, K_{\mathrm{Met}}, V_E$ identically under $(h, \phi) \mapsto (-h, -\phi)$.

---

## 3. Honest Residual Verdict (`fake_retirements = 0`)

**`F18` and `N63` remain honestly `Open`** (no edits to `scripts/named-choices-baseline.json` or `intro-named-choices.md`). Theorem 7 certifies why two genuine dynamical inputs remain open:
1. Flat-space $R = 0$ degeneracy hides both Palatini and Metric $\xi R |H|^2$ from flat-space SM observables, so fixing $\xi_0$ requires non-perturbative curved-$q(x)$ Palatini spectral-action matching (coupled to `N28` / `F26`);
2. Although all $d \ge 6$ observables decouple cleanly at $M_{H_2}^{(2)} \approx 1.69\;\mathrm{TeV}$, deriving the two-scale ratio $M_{H_2}^{(2)} / v$ dynamically remains an `N63` Obstruction-1 hierarchy datum.
