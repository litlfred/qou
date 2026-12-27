# Audit: `F10` Final Binary-Pair Symmetry (`A_4 ⊂ S_5`, `N32`, `N37`) & Flavored Thermal Leptogenesis (`η_B > 0`) Closure

**Date:** 2026-12-25  
**Scope:** Active `F`-Table row **`F10`** (PMNS mixing & neutrino sector) surviving discrete binary pair `(Branch A, Branch B)`  
**Discipline:** `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, **zero measurement-based pass/fail gates** (`#19239` §4)  
**Companion Artifacts:**
- Pure Stage-`T2` Lean 4 module: `folio/quantum-observable-universe/lean/QOU/StandardModel/F10OctantLeptogenesisSymmetryBridge.lean`
- Dual-engine 115/85-dps FLINT (`arb`/`acb`) + `mpmath` + exact `SymPy` probe: `computations/standard_model/f10_octant_leptogenesis_symmetry_probe.py`
- Certified 85-dps witness: `computations/standard_model/f10-octant-leptogenesis-symmetry.witness.json`

---

## Executive Verdict

1. **Part A — Algebraic Symmetry Status (`A_4 ⊂ S_5`, `N32`, `N37`):**  
   **`F10`'s surviving binary pair (Branch A upper octant vs Branch B lower octant) is NOT protected by, and NOT isomorphic under, ANY symmetry in `⟨A_4, P_{μτ}, N32, N37⟩`.**  
   Over every commutative ring (`F10OctantLeptogenesisSymmetryBridge`, Theorems 1–3):
   - Pure $\mu \leftrightarrow \tau$ row exchange $P_{\mu\tau} \in S_5 \setminus A_4$ (the odd transposition inducing the outer automorphism of $A_4 \subset S_5$) **simultaneously negates BOTH** $\Delta_{23} = \sin^2\theta_{23} - \tfrac12 \mapsto -\Delta_{23}$ **AND** $J_{\mathrm{PMNS}} \mapsto -J_{\mathrm{PMNS}}$, leaving $\Delta_{23} \cdot J_{\mathrm{PMNS}}$ strictly invariant.
   - `N37` charge conjugation ($U \mapsto U^*$) leaves $\Delta_{23}$ invariant while negating $J_{\mathrm{PMNS}} \mapsto -J_{\mathrm{PMNS}}$.
   - $\mu$–$\tau$ reflection ($P_{\mu\tau} \circ \mathrm{N37}$, $U \mapsto P_{\mu\tau} U^*$) negates $\Delta_{23}$ and preserves $J_{\mathrm{PMNS}}$, **but** flips $\cos\delta_{\mathrm{CP}} \mapsto -\cos\delta_{\mathrm{CP}}$ and preserves $|U_{e3}|^2, |U_{e2}|^2$, and $\Delta_{23}^A + \Delta_{23}^B = 0$ — ALL FIVE of which are strictly broken between Branch A and Branch B.
   - `N32` deck involution ($q \leftrightarrow q^{-1}$) simultaneously flips all four PMNS signatures (including $J_{\mathrm{PMNS}} < 0 \mapsto J_{\mathrm{PMNS}} > 0$ and $\sin^2\theta_{12} < \tfrac13 \mapsto \sin^2\theta_{12} > \tfrac13$).
   - **Conclusion:** Branch A $(k_e = 0, \varepsilon_{23} = +1, c_e)$ and Branch B $(k_e = +1, \varepsilon_{23} = -1, c_e/2)$ are two genuinely distinct, non-isomorphic skew-Cayley realizations whose reactor angles happen to compensate to `0.210%` via the $O((v-1)^2)$ accidental quadratic cancellation proved in `#19254`.

2. **Part B — Dynamical Thermal Leptogenesis Status (`η_B > 0` at `F6` `k_med = 15`):**  
   **`η_B > 0` from thermal leptogenesis DOES NOT unconditionally split Branch A from Branch B — instead, under pure low-energy Dirac CP (real Casas–Ibarra $R$), it aligns with QOU's `N32`-locked $\sin\delta_{\mathrm{CP}} < 0$ sign on BOTH branches simultaneously!**  
   At QOU's unique `k_med = 15` seesaw scale ($M_1 = \Lambda_{13} = 1.612 \times 10^{10}\;\mathrm{GeV}$ pure ladder; $M_1^{2\mathrm{L}} = 3.567 \times 10^{10}\;\mathrm{GeV}$ 2-loop), $10^9 \ll M_1 \ll 10^{12}\;\mathrm{GeV}$ sits squarely in the **2-flavor ($\tau$ vs $a = e + \mu$) flavored leptogenesis regime**:
   - **`R = I_3` (diagonal real `R`):** $\varepsilon_{1\alpha} = 0$ identically for every flavor $\alpha$ and every PMNS phase (Theorem 4).
   - **Pure Dirac CP (`α_{21} = α_{31} = 0`), arbitrary real `R ∈ SO(3, ℝ)`:** Total unflavored $\varepsilon_1 = 0$ identically, while flavored 2-flavor $\eta_B$ is dominated by the **even-in-$(R_{12} R_{13})$** interference term $4\sqrt{m_2 m_3}(R_{12} R_{13})^2(-\mathrm{Re}(U_{\tau 2}^* U_{\tau 3})) > 0$ (Theorems 5–6). Because $-\sin\delta_{\mathrm{CP}} > 0$ and $-\mathrm{Re}(U_{\tau 2}^* U_{\tau 3}) \approx +0.404 > 0$ on **BOTH** branches:
     - **Branch A (upper octant):** $1 - 2|U_{\tau 3}|^2 = +0.13475 > 0$ locks $\eta_B > 0$ unconditionally across the entire $R_{12} R_{13} > 0$ quadrant, peaking at **`+4.818 × 10⁻¹⁰` (`0.789×` Planck 2018)** for thermal initial $N_1$ (`+2.694 × 10⁻¹¹` = `0.044×` Planck for zero initial $N_1$).
     - **Branch B (lower octant):** $1 - 2|U_{\tau 3}|^2 = -0.06743 < 0$ creates a tiny negative sliver near $\theta_R \to 90^\circ$ (`-8.63 × 10⁻¹⁵`), **yet** Branch B's larger $c_{23}^2$ (`+23.3%` larger $|\mathrm{Im}(U_{\tau 2}^* U_{\tau 3})|$) yields a **`+19.7%` higher** positive peak of **`+5.766 × 10⁻¹⁰` (`0.945×` Planck 2018)** for thermal initial $N_1$ (`+3.493 × 10⁻¹¹` = `0.057×` Planck for zero initial $N_1$).
     - **Sharp `N32` orientation cross-check:** Flipping QOU's `N32` deck sheet ($\sin\delta_{\mathrm{CP}} \mapsto -\sin\delta_{\mathrm{CP}} > 0$) negates the pure-Dirac real-$R$ peak to **antimatter** (`-6.02 × 10⁻¹⁰` / `-5.70 × 10⁻¹⁰`)!
     - **Magnitude shortfall under pure Dirac + real $R$:** Even at 2-loop $M_1 = 3.567 \times 10^{10}\;\mathrm{GeV}$ and optimal thermal initial $N_1$, BOTH branches fall modestly short of Planck 2018 `6.104 × 10⁻¹⁰` (`0.789×` and `0.945×`, and `0.357×` / `0.427×` at pure-ladder $\Lambda_{13}$), requiring either a low-energy Majorana phase $\alpha_{32}$ or complex Casas–Ibarra $R$.
   - **Low-energy Majorana phase (`α_{32} ∈ [0, 2π)`, real `R`):** Rotating $U_{\tau 2}^* U_{\tau 3}$ by $e^{i\alpha_{32}/2}$ projects the $O(1)$ real part $p_\tau \approx -0.404$ into $\mathrm{Im}(\cdot)$ (Theorem 7), giving $\eta_B \in [-2.31, +2.30] \times 10^{-9}$ (`3.76×` Planck) on **BOTH** Branch A and Branch B!
   - **General complex Casas–Ibarra `R` (`z = x ± iy`, `α_{32} = 0`):** Conjugation $R \mapsto R^*$ negates $\varepsilon_1$ and $\eta_B$ independently of PMNS octant and $\delta_{\mathrm{CP}}$, easily matching Planck 2018 on **BOTH** branches (e.g., Branch A `z = π/4 - 0.5i → +6.173 × 10⁻¹⁰`, `1.011×` Planck; Branch B `z = π/12 - 0.5i → +6.110 × 10⁻¹⁰`, `1.001×` Planck; reversing $+0.5i$ gives `-6.854 × 10⁻¹⁰` and `-6.222 × 10⁻¹⁰`).

3. **Bottom-Line `F`-Table Ruling (`fake_retirements = 0`):**  
   `F10`'s surviving binary pair `(Branch A, Branch B)` **cannot be retired** by `S_5/A_4`, `N32`, `N37`, or `η_B > 0` thermal leptogenesis. It remains a **clean, symmetry-unprotected, single-bit empirical discriminator** directly falsifiable by **DUNE & Hyper-Kamiokande** (`> 5σ` octant separation, opposite-sign $\Delta_{23}\sin\delta_{\mathrm{CP}}$, `+22.5%` $\nu_e$ appearance rate split) and **JUNO** (`0.94%` shift in $\sin^2\theta_{12}$).

---

## 1. Exact Klein Four-Group `V_4 = ⟨P_{μτ}, N37⟩` & `N32` Action Table

| Transformation | Origin in QOU | $\Delta_{23}$ | $J_{\mathrm{PMNS}}$ | $\Delta_{23} \cdot J_{\mathrm{PMNS}}$ | $\cos\delta_{\mathrm{CP}}$ | $|U_{e3}|^2, |U_{e2}|^2$ | Maps Branch A $\leftrightarrow$ Branch B? |
|---|---|---|---|---|---|---|---|
| $\mathrm{id}$ | Identity | $+\Delta_{23}$ | $+J$ | $+$ | $+\cos\delta$ | Fixed | **NO** ($\Delta_{23}^A > 0 > \Delta_{23}^B$) |
| $P_{\mu\tau}$ ($U \mapsto P_{\mu\tau} U$) | $S_5 \setminus A_4$ outer aut of $A_4$ | $-\Delta_{23}$ | $-J$ | $+$ | $-\cos\delta$ | Fixed | **NO** ($J^A, J^B < 0$; opposite $\Delta_{23} J$) |
| `N37` ($U \mapsto U^*$) | Charge conjugation convention | $+\Delta_{23}$ | $-J$ | $-$ | $+\cos\delta$ | Fixed | **NO** (preserves octant; flips $J$) |
| $P_{\mu\tau} \circ \mathrm{N37}$ ($U \mapsto P_{\mu\tau} U^*$) | $\mu$–$\tau$ reflection | $-\Delta_{23}$ | $+J$ | $-$ | $-\cos\delta$ | Fixed | **NO** (breaks $\cos\delta < 0$, $s_{13}^2$, $s_{12}^2$, mirror $\Delta_{23}$) |
| `N32` ($q \leftrightarrow q^{-1}$) | Deck involution ($h \mapsto -h$) | Flipped | $-J$ | Flipped | Shifted | Shifted | **NO** (flips $J > 0$ & solar $\sin^2\theta_{12} > \tfrac13$) |

---

## 2. Flavored & Unflavored 2-Flavor Thermal Leptogenesis (`k_med = 15`, `M_1^{2L} = 3.567 × 10^{10} GeV`)

All values certified to 115 dps in dual FLINT (`arb`/`acb`) + `mpmath` (`max rel diff = 1.16 × 10⁻¹¹²`, `max arb rad = 2.90 × 10⁻¹¹²`). Post-hoc comparison target: Planck 2018 $\eta_B = (6.104 \pm 0.058) \times 10^{-10}$ (isolated in `comparison_boundary_experimental`).

| Leptogenesis Regime | Branch A (Upper Octant) $\eta_B$ | Branch B (Lower Octant) $\eta_B$ | Splits A vs B? |
|---|---|---|---|
| **Regime 0:** $R = I_3$ (diagonal real $R$) | `0` identically | `0` identically | **NO** |
| **Regime 1a:** Real $R$, $\alpha_{32} = 0$ (pure Dirac, thermal init, $M_1^{2\mathrm{L}}$) | `[-6.27e-12, +4.82e-10]` (`0.789×` Planck); strictly `> 0` on $R_{12} R_{13} > 0$ | `[-1.73e-11, +5.77e-10]` (`0.945×` Planck, `+19.7%` higher); `-8.6e-15` sliver near $90^\circ$ | **NO** (same `+` sign; both `< 1×` Planck) |
| **Regime 1b:** Real $R$, $\alpha_{32} = 0$ (zero initial $N_1$, $M_1^{2\mathrm{L}}$) | max `+2.69e-11` (`0.044×` Planck) | max `+3.49e-11` (`0.057×` Planck) | **NO** (both `~20×` below Planck) |
| **Regime 1c:** Real $R$, $\alpha_{32} = 0$, **`N32` opposite sheet** | min `-6.02e-10` (antimatter!) | min `-5.70e-10` (antimatter!) | Confirms `N32` $\sin\delta < 0$ lock |
| **Regime 2:** Real $R$, Majorana $\alpha_{32} \in [0, 2\pi)$ (thermal init, $M_1^{2\mathrm{L}}$) | `[-2.31e-9, +2.30e-9]` (`3.76×` Planck) | `[-2.29e-9, +2.29e-9]` (`3.76×` Planck) | **NO** (both signs & exact Planck on both) |
| **Regime 3:** Complex $R$ ($z = x \pm 0.5i$, $\alpha_{32} = 0$, $M_1^{2\mathrm{L}}$) | `z = π/4 ∓ 0.5i`: `+6.17e-10` / `-6.85e-10` (`1.011×` Planck) | `z = π/12 ∓ 0.5i`: `+6.11e-10` / `-6.22e-10` (`1.001×` Planck) | **NO** (exact `R ↦ R*` flips sign on both) |

---

## 3. Pre-Registered 85-dps DUNE / Hyper-K / JUNO / `0ν2β` / Cosmology Falsifier Table

| Observable | Branch A (Upper Octant, $k_e = 0, \varepsilon_{23} = +1$) | Branch B (Lower Octant, $k_e = +1, \varepsilon_{23} = -1$) | Discriminator / Facility |
|---|---|---|---|
| $\sin^2\theta_{12}$ | `0.29911511` | `0.29630132` | `Δ = +0.002814` (`+0.94%`, **JUNO** `0.5%` precision) |
| $\sin^2\theta_{13}$ | `0.02257495` | `0.02262231` | `Δ = -4.736 × 10⁻⁵` (`-0.210%`, accidental $O((v-1)^2)$) |
| **$\sin^2\theta_{23}$** | **`0.55738241` (upper)** | **`0.45393063` (lower)** | **`Δ = +0.10345` (`> 5σ` DUNE & Hyper-K!)** |
| $\Delta_{23} = \sin^2\theta_{23} - \tfrac12$ | `+0.05738241` | `-0.04606937` | Opposite sign (`s23A + s23B - 1 = +0.01131`) |
| $\delta_{\mathrm{CP}}$ | `258.285°` ($\sin = -0.9792$, $\cos = -0.2030$) | `259.064°` ($\sin = -0.9818$, $\cos = -0.1897$) | Both 3rd quadrant (`cos δ < 0`) |
| $J_{\mathrm{PMNS}}$ | `-0.03270302` | `-0.03281328` | Same sign (`J < 0`) |
| **$\Delta_{23}\sin\delta_{\mathrm{CP}}$** | **`-0.05618706`** | **`+0.04523266`** | **Strict opposite sign (DUNE & Hyper-K)** |
| $\sin^2\theta_{23}\sin^2(2\theta_{13})$ | `0.04919528` | `0.04014661` | **`+22.54%` higher $\nu_\mu \to \nu_e$ appearance rate on Branch A** |
| $1 - 2|U_{\tau 3}|^2$ | `+0.13474896` | `-0.06743204` | Opposite sign (2-flavor $\tau$ washout balance) |
| $\Sigma m_\nu^{\mathrm{NO}}$ (`m_1 = 0`) | `59.271 meV` | `59.271 meV` | DESI / Euclid / CMB-S4 |
| $m_\beta$ (KATRIN / Project 8) | `8.943 meV` | `8.938 meV` | Direct kinematic $\beta$-decay |
| $|m_{\beta\beta}|^{\mathrm{NO}}$ (`0ν2β`) | `[1.414, 3.696] meV` | `[1.388, 3.674] meV` | Unconditional non-zero floor (LEGEND-1000 / nEXO) |

---

## 4. Verification Summary

- **Stage-`T2` Lean 4 (`F10OctantLeptogenesisSymmetryBridge.lean`):** 9 theorems + `F10OctantLeptogenesisPremise` (`§3b-cond`, zero global instances, constructively inhabited over `ℤ` via `nonvacuous_f10_octant_leptogenesis_int`); `0 sorry`, `0` custom axioms, `0 [Field]/ℝ/ℂ/ℚ/Matrix/Classical`, `0/0/0` `lean-best-practices-lint`.
- **115/85-dps Dual-Engine Certification:** `6/6` exact SymPy identities, `6/6` pure-math witness assertions passed (`0` measurement-based gates), max PMNS/Klein-$V_4$/Casas–Ibarra algebraic residual `0`, max FLINT-vs-`mpmath` relative difference `1.163 × 10⁻¹¹²`, max FLINT `arb` relative radius `2.900 × 10⁻¹¹²`.
