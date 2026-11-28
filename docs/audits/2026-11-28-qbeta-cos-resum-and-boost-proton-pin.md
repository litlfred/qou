# Audit: 85-dps Proton-Pinned Convention-D Resolution of `qou-zuva` ($\mathfrak{Q}_\beta$ Cos-Resummation Extensions) & `qou-zuk4` (Geometric Meridian Boost $u(q_0) = \ln q_0$)

- **Date:** `2026-11-28`
- **Beans Addressed:** `qou-zuva` (Epic `qou-wxhi`) and `qou-zuk4` (Epic `qou-avtq`)
- **Lean 4 Companion (`0 sorry`, `[CommRing R]` / `[OrderedRing]`, `0` `[Field]` binders):**
  - `folio/quantum-observable-universe/lean/QOU/Nuclear/QBetaCosResummationAndBoostD.lean`
- **85-dps Proton-Pinned Producers & Witnesses (`q0Anchor = "proton"`, `0` `float64`, `0` `q_muon_at`):**
  - `computations/qbeta/qbeta_cos_resummation_d_probe.py` (`computations/qbeta/qbeta-cos-resummation-d.witness.json`)
  - `computations/qbeta/qbeta_geometric_boost_udeform_probe.py` (`computations/qbeta/qbeta-geometric-boost-udeform.witness.json`)
  - `computations/qbeta/qbeta_c3_geometry_derived_argument_probe.py` (`computations/qbeta/qbeta-c3-geometry-derived-argument.witness.json`)

---

## 1. Bean `qou-zuva` — Convention-D $\mathfrak{Q}_\beta$ Cos-Resummation, $q$-Cosine, & 3-Irrep Extension

Upgrades `qbeta_cos_resummation_d_probe.py` from 50-digit `Q_50_DIGIT_STR` to live `q_at(85)` (`mp.dps = 85`) and closes both previously unmeasured Convention-D questions recorded in `q-beta-cos-resummation.ts`:

1. **Symmetric $q$-Cosine $\cos_q(\alpha_D)$ vs Classical $\cos(\alpha_D)$ under Convention D:**
   - Algebraically (`quad_qcos_gt_classical_and_lt_one` in `QBetaCosResummationAndBoostD.lean`), since $[2]_q = (q^2 + 1)/q > 2$ for $q > 0, q \neq 1$, the quadratic truncation $1 - \alpha^2 / [2]_q$ strictly exceeds $1 - \alpha^2 / 2$ by $\alpha^2 (q - 1)^2 / (2(q^2 + 1)) > 0$ while remaining strictly $< 1$.
   - At $q_0^{(p)}$ (`85 dps`), $\alpha_D = -0.0404857773406\dots$, $\cos(\alpha_D) = 0.9991805628539\dots$, and $\cos_q(\alpha_D) = 0.999185006\dots$ (`+4.443 ppm` higher than classical $\cos\alpha_D$, vs `~7 ppm` under retired Convention C). Both lie strictly below $1$ and move the ruled $z_D$ base (`0.4447004085 MeV`, `-431571.9 ppm`) and scored $V^3$ base (`0.325434 MeV`, `-584021.5 ppm`) away from CODATA `0.78233355931 MeV`.

2. **Full 3-Irrep Convention-D Wedderburn Extension on `TL_3(q)`:**
   - In `TL_3(q)` Convention D (`tl3_three_irrep_contraction_worsens_below_ref_base`), the 3-row antisymmetric sector $(1, 1, 1)$ has weight $y_{(1, 1, 1)}^D = 0$ identically, while $(y_{(3)}^D, 2 y_{(2, 1)}^D) = \bigl(\frac{q^4 + 1}{(q^2 + 1)^2}, \frac{2 q^2}{(q^2 + 1)^2}\bigr)$ sum to $1$.
   - Hence $F_{\mathrm{3\text{-}irrep}}^D(q_0^{(p)}) = y_{(3)}^D \cdot 1 + 2 y_{(2, 1)}^D \cos(\alpha_D) = 0.99959467\dots < 1$ is strictly independent of $V_{(1, 1, 1)}$ and still contracts both the ruled $z_D$ base and the scored $V^3$ base away from CODATA.

---

## 2. Bean `qou-zuk4` — Proton-Pinned Convention-D Resolution of `EVIDENCE-UNRELIABLE` Audit

Resolves the `2026-10-10` `EVIDENCE-UNRELIABLE` flag on `qbeta_geometric_boost_udeform_probe.py` and upgrades its sibling `qbeta_c3_geometry_derived_argument_probe.py` (simultaneously draining 2 unstamped witnesses from the `q0-anchor` refill ratchet and 1 `q0-hardcoded-pin-audit` entry, and removing all `float64` casts and `q_muon_at` calls):

1. **Convention-Free Geometric Kernel (`imV41Scaled_boost_diagonal_and_sp1_exclusion`):**
   - At $q_0^{(p)}$, the derived meridian boost $u = \ln q_0^{(p)} = 0.104340720320\dots > 0$ yields $\mathrm{Im}\,\mathfrak{V}_{4_1}(\ln q_0^{(p)}) = \frac{\sqrt{3}}{4}(\ln q_0^{(p)})^2 = +0.004714203187\dots > 0$ (refuting the superseded bilinear $\sqrt{3}\,\mathrm{Re}(u)\,\mathrm{Im}(u)$ claim that real $u$ is silent), while every phase-$e^{\pm i\pi/4}$ ansatz lies on the null diagonal $|\mathrm{Re}\,u| = |\mathrm{Im}\,u|$ where $\mathrm{Im}\,\mathfrak{V}_{4_1} = 0$ identically.
   - Smooth SP1 half-angle fibre spin $u = \ln q_0^{(p)}(1 + i/2)$ gives $\frac{3}{4}\,\mathrm{Im}\,\mathfrak{V}_{4_1}(\ln q_0^{(p)}) = +0.00353565\dots > 0$ (stays boost-dominated), whereas the cusp-torus longitude geodesic $(0, 1)$ gives $-\frac{1}{2}\,\mathrm{Im}\,\mathfrak{V}_{4_1}(\ln q_0^{(p)}) = -0.00235710\dots < 0$ arithmetically via $G(0, 1) = -2 < 0$ (`cuspWindingNormForm_sign_flip_and_pell`).

2. **Retirement of the Excised Convention-C Cross-Anchor Swing:**
   - The July 2026 claims *"muon-sign-correct ($S_\mu = +0.010$)"* and *"cross-anchor sign-flip"* relied on the excised Convention-C Form-A crossing (`S_C(proton) = -0.039459`) and the held muon pin.
   - Under **Convention D** at the active proton pin $q_0^{(p)}$, Form-A-with-$\alpha_D$ gives $c_3^{(D)}(q_0^{(p)}) = -974.123\dots$ and $S_D(q_0^{(p)}) = -972.093\dots < 0$ (opposite sign and $2.06\times 10^5\times$ larger than $+0.004714$), while the ruled $z_D$ base (`0.444700 MeV`) has an $O(1)$ deficit (`+75.92%`) rather than an $O(u^3)$ residual — cleanly refuting pure real boost $u = \ln q_0$ as the full $S$-channel map at the proton pin alone.
