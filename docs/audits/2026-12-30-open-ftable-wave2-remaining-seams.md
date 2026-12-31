# Open F-Table Sweep Wave 2 — Remaining Seams Algebraic Closures & Sharp No-Go Obstructions (`F43`, `F46`, `F47`, `F31`, `F36`, `F26`)

**Date:** 2026-12-30  
**Lean Verification File:** [OpenFTableWave2RemainingSeamsClosureBridge.lean](file:///home/antigravity/worktrees/w10-open-ftable-wave2-remaining/folio/quantum-observable-universe/lean/QOU/StandardModel/OpenFTableWave2RemainingSeamsClosureBridge.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`)  
**Dual-Engine Witness Probe:** [open_ftable_wave2_remaining_seams_probe.py](file:///home/antigravity/worktrees/w10-open-ftable-wave2-remaining/computations/standard_model/open_ftable_wave2_remaining_seams_probe.py)  
**Witness Artifact:** `computations/standard_model/open-ftable-wave2-remaining-seams.witness.json`  
**Audit Posture:** `q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`. Neither `ACCURACY.md` nor `folio/meqou-foundations/introduction/intro-named-choices.md` is modified.

---

## Executive Summary

Building cleanly on Wave 1 (PR `#21969`, which closed the Stage-`T2` algebraic seams of `F48`, `F41`, `F42`, `F44`, `F45`, `F33`, `F38`, and `F49` with a complete `F1`–`F49` Master Ledger), this Wave-2 audit delivers pure Stage-`T2` commutative-ring (`[CommRing R]`) and ordered-ring (`[LinearOrder R] [IsStrictOrderedRing R]`) Lean `v4.35.0` algebraic transfer theorems and sharp constructive no-go obstructions for all six remaining open F-table seams:

- **`F43` (Pion-Cloud / PCAC Axial Dressing & `<r_A^2>` Coupling):** Exact cleared axial lift `g_A - g_A0 = P_π (g_Ac - g_A0)` and dipole axial-radius transfer `M_A^2 M_A0^2 (r_A^2 - r_A0^2) = 12 (M_A0^2 - M_A^2)`, simultaneous sign coupling, and constructive proof that every `P_π ∈ (0, 1)` obeys probability normalization and strict convex bracketing — algebra alone cannot determine `P_π` without the chiral loop integral.
- **`F46` (Fermi Density-of-States / Nuclear Phase-Space `f t_{1/2}` & `Q_β^5` Dominance):** Exact cleared phase-space transfer `Q_1^5 t_1 B_1 = Q_2^5 t_2 B_2`, exact quintic factorisation, strict `5×` superlinear dominance `5 Q_1^4 (Q_2 - Q_1) < Q_2^5 - Q_1^5` with `t_2 < t_1`, paired with an explicit `ℤ` countermodel (`Q_1 = 2, Q_2 = 3, B_1 = 243, B_2 = 32`) showing equal nuclear matrix elements cannot be dropped.
- **`F47` (`qou-d0g7` — Sakurai vs `q`-Deformed vs `q`-Koszul `g_{ργ}` Ordering & `2π` IR Cut Obstruction):** Universal `q > 1` vector-meson coupling trichotomy `gSq_qKoszul < gSq_Sakurai < gSq_qDef` via the exact cleared bulk-gap identity `3 [2]_q - 2 [3]_q = -|Q|(5 + 2|Q|) < 0`, transferred directly to reversed strict orderings for both `Γ(ρ → e⁺e⁻)` and `a_μ^{HVP,LO}`, plus the scale-invariance obstruction `gSq ↦ λ gSq` proving ratio algebra alone cannot fix the IR `2π` normalization cut.
- **`F31` (Baryon Spectral-Action Unit-Weight Seam in `m_p / m_e`):** Exact cleared linear shift `mpRatioCleared w - mpRatioCleared 1 = (w - 1) · 2 Vol(4_1) F_Bor`, exact iff `w = 1`, strict monotonicity in `w`, and constructive `ℤ` non-unit countermodel at `w = 2` (`shift = +24 ≠ 0`).
- **`F36` (Two-Copy Woronowicz Haar Positivity & Non-Unitary Countermodel):** Exact convexity and strict `SU_q(2)` Woronowicz screening suppression `2 (w_1 a + w_2 b) < a + b` for every `a < b`, paired with a non-unitary signed `ℤ` countermodel (`w_1 = 2, w_2 = -1`) preserving `h(1, 1) = 1` while breaking positivity (`h(0, 1) = -1 < 0`).
- **`F26` (Dimensionless Hierarchy Exponential-Sensitivity Transfer `M_Pl / Λ_QCD`):** Exact cleared `-1%` inverse-coupling jump `99 (S_2 - S_1) = S_1`, Bernoulli amplification `r^{Δn} ≥ 1 + Δn δ`, `e > 2.71` `Δn = 3` (`> 19 > 10×`) jump, and `q_0 > 1.09` `Δn = 27` (`> 10×`) jump.

Together with Wave 1 (`#21969`), **100% of `F41`–`F49`** now have pure Stage-`T2` Lean `v4.35.0` algebraic closure and explicit no-go obstruction theorems, with `fake_retirements = 0`.

---

## Literature

Prior local corpus index (`library/INDEX.md`) and primary references consulted before formalization:

1. **Wave 1 Master Ledger & Companion Bridges:**
   - PR `#21969` (`docs/audits/2026-12-30-open-ftable-bridges-algebraic-closure-and-obstructions.md`) — Wave-1 Stage-`T2` closures of `F48`, `F41`, `F42`, `F44`, `F45`, `F33`, `F38`, `F49` and the complete `F1`–`F49` Master Ledger.
   - PR `#21859` & PR `#21872` — `F26` dimensional transmutation, induced gravity, and RG hierarchy bridge.
   - PR `#21883` — `F47` (`qou-d0g7`) Fricke `S`-duality & vector-meson `g_{ργ}` / HVP audit.
2. **`F43` (Pion-Cloud / PCAC Axial Dressing & Dipole Axial Radius):**
   - A. W. Thomas, *Chiral Symmetry and the Bag Model: A New Starting Point for Nuclear Physics*, Adv. Nucl. Phys. 13 (1984) 1–137 (Cloudy Bag Model `g_A` & pion-cloud fraction `P_π`).
   - W. N. Cottingham, *The neutron-proton mass difference and electron scattering experiments*, Ann. Phys. 25 (1963) 424–432; J. Gasser, H. Leutwyler, A. Rusetsky, *Sum rule for the Compton amplitude and implications for the proton-neutron mass difference*, Eur. Phys. J. C 80 (2020) 1121.
   - V. Bernard, L. Elouadrhiri, U.-G. Meißner, *Axial structure of the nucleon*, J. Phys. G 28 (2002) R1 (`<r_A^2> = 12 / M_A^2` dipole relation).
3. **`F46` (Fermi Density-of-States / Nuclear Phase-Space & `Q_β^5` Scaling):**
   - E. Fermi, *Versuch einer Theorie der β-Strahlen. I*, Z. Phys. 88 (1934) 161–177.
   - H. Behrens & W. Bühring, *Electron Radial Wave Functions and Nuclear Beta-Decay* (Clarendon Press, Oxford, 1982); J. C. Hardy & I. S. Towner, *Superallowed `0^+ → 0^+` nuclear β decays*, Phys. Rev. C 102 (2020) 045501 (`f t_{1/2}` & Sargent `Q_β^5` scaling).
4. **`F47` (`qou-d0g7` — Vector Meson Dominance, `Γ(ρ → e⁺e⁻)` & `a_μ^{HVP,LO}`):**
   - J. J. Sakurai, *Theory of Strong Interactions*, Ann. Phys. 11 (1960) 1–48; *Currents and Mesons* (Univ. Chicago Press, 1969) (`g_{ργ} = √(8π)` benchmark).
   - M. A. Shifman, A. I. Vainshtein, V. I. Zakharov, *QCD and Resonance Physics*, Nucl. Phys. B 147 (1979) 385–447 (SVZ dispersion sum rules).
   - T. Aoyama et al. (Muon `g-2` Theory Initiative), *The anomalous magnetic moment of the muon in the Standard Model*, Phys. Rep. 887 (2020) 1–166 (LO HVP dispersion kernel).
5. **`F31` (Hyperbolic Knot Volume & Spectral-Action Unit-Weight Seam):**
   - F. Guéritaud (with appendix by D. Futer), *On canonical triangulations of once-punctured torus bundles and two-bridge link complements*, Geom. Topol. 10 (2006) 1239–1284.
   - D. Futer, E. Kalfagianni, J. S. Purcell, *Guts of Surfaces and the Colored Jones Polynomial*, LNM 2069 (Springer, 2013) (`Vol(4_1)` & Borromean/figure-eight spectral normalization).
6. **`F36` (Compact Quantum Group `SU_q(2)` & Woronowicz Haar State Positivity):**
   - S. L. Woronowicz, *Twisted `SU(2)` group. An example of a non-commutative differential calculus*, Publ. RIMS 23 (1987) 117–181; *Compact matrix pseudogroups*, Comm. Math. Phys. 111 (1987) 613–665.
7. **`F26` (Dimensional Transmutation & Exponential RG Hierarchy Sensitivity):**
   - D. J. Gross & F. Wilczek, *Ultraviolet Behavior of Non-Abelian Gauge Theories*, Phys. Rev. Lett. 30 (1973) 1343–1346; H. D. Politzer, *Reliable Perturbative Results for Strong Interactions?*, Phys. Rev. Lett. 30 (1973) 1346–1349.

---

## Stage-`T2` Lean `v4.35.0` Theorem Ledger

All theorems reside in `QOU.StandardModel.OpenFTableWave2RemainingSeamsClosureBridge`, compile cleanly under `lean -DautoImplicit=false -DwarningAsError=true` with zero warnings, zero global typeclass instances, `0/0/0` `lean-best-practices-lint --fail-on minor` findings, and zero forbidden tokens:

| F-Item | Lean Theorem(s) | Proved Algebraic Closure | Irreducible Open Seam (`fake_retirements = 0`) |
| --- | --- | --- | --- |
| **`F43`** | `f43_pion_cloud_axial_dressing_and_radius_transfer`, `f43_sign_coupling_and_pion_weight_obstruction` | Exact axial lift `g_A - g_A0 = P_π (g_Ac - g_A0)`, dipole radius shift `M_A^2 M_A0^2 (r_A^2 - r_A0^2) = 12 (M_A0^2 - M_A^2)`, simultaneous sign coupling, and universal convex bracketing for all `P_π ∈ (0, 1)`. | Dynamical chiral pion-cloud weight `P_π` requires the non-perturbative chiral loop integral. |
| **`F46`** | `f46_ft_phase_space_q5_transfer`, `f46_q5_strict_dominance_and_halflife_order`, `f46_nonredundancy_int_countermodel` | Exact cleared `f t_{1/2}` transfer, quintic factorisation, `5×` superlinear dominance `5 Q_1^4 (Q_2 - Q_1) < Q_2^5 - Q_1^5`, `t_2 < t_1`, and `ℤ` countermodel (`Q_1 = 2, Q_2 = 3, B_1 = 243, B_2 = 32`). | Full nuclear Gamow–Teller / shell-model matrix element `B(GT)` & Coulomb Fermi function `F(Z, E)`. |
| **`F47`** | `f47_vmd_coupling_cleared_identities`, `f47_vmd_coupling_trichotomy_and_hvp_ordering`, `f47_ir_normalization_cut_free_obstruction` | Universal `q > 1` strict trichotomy `gSq_qKoszul < gSq_Sakurai < gSq_qDef` via `3 [2]_q - 2 [3]_q = -|Q|(5 + 2|Q|) < 0`, reversed strict `Γ(ρ → e⁺e⁻)` and `a_μ^{HVP,LO}` orderings, and `gSq ↦ λ gSq` scale-invariance obstruction. | Continuum IR `2π` normalization cut fixing the absolute scale of `g_{ργ}` (`qou-d0g7`). |
| **`F31`** | `mpRatioCleared`, `f31_unit_weight_linear_shift_and_uniqueness`, `f31_nonunit_weight_int_countermodel` | Exact cleared linear shift `(w - 1) · 2 Vol(4_1) F_Bor`, exact iff `w = 1`, strict monotonicity, and `ℤ` countermodel at `w = 2` (`shift = +24 ≠ 0`). | Dynamical spectral-action derivation forcing `w = 1` uniquely for the baryon `4_1` / Borromean cavity term. |
| **`F36`** | `f36_haar_positivity_convexity_and_screening_suppression`, `f36_nonunitary_signed_haar_obstruction` | Normalization `w_1 + w_2 = 1`, positivity `0 < w_2 < w_1 < 1`, convexity, strict `SU_q(2)` screening suppression `2 (w_1 a + w_2 b) < a + b`, and signed `ℤ` countermodel (`w_1 = 2, w_2 = -1`, `h(0, 1) = -1 < 0`). | Continuum Hilbert-space / `C*`-algebraic state positivity selecting the Woronowicz Haar state over non-unitary signed functionals. |
| **`F26`** | `bernoulli_pow_ge`, `f26_hierarchy_exponential_sensitivity` | Exact cleared `-1%` coupling jump `99 (S_2 - S_1) = S_1`, Bernoulli amplification `r^{Δn} ≥ 1 + Δn δ`, `e > 2.71` `Δn = 3` (`> 10×`) and `q_0 > 1.09` `Δn = 27` (`> 10×`) sensitivity bounds. | First-principles UV completion fixing `b_0 / α_GUT` to sub-per-mille precision across the `M_Pl / Λ_QCD` hierarchy. |
| **Bundle** | `open_ftable_wave2_nonvacuity_int_witness`, `open_ftable_wave2_remaining_seams_master_certificate` | Constructive `ℤ` non-vacuity and zero-global-instance Master Certificate uniting all six Wave-2 seams. | Preserves `fake_retirements = 0` across every entry. |

---

## Symbolic & Dual-Engine Witness Summary (`120 / 115 / 85` dps)

The paired script `computations/standard_model/open_ftable_wave2_remaining_seams_probe.py` checks:

1. **Exact SymPy Verification:** `10 / 10` polynomial/rational identities simplify identically to `0` (`allZero = True`).
2. **Dual-Engine Evaluation (`120`-dps `python-flint` `arb` vs `115`-dps `mpmath`, `85`-dps output, `0` numerical quadrature calls, `0` raw JSON floats):**
   - `16` quantities evaluated at canonical proton-anchored `q_0`, including all three `F47` VMD couplings (`gSq_qKoszul < gSq_Sakurai < gSq_qDef`), `F31` unit-weight slope, `F36` Woronowicz Haar weights & screening gap, and `F26` exponential sensitivity multipliers (`exp(251/99) ≈ 12.62×`, `e^3 ≈ 20.09×`, `q_0^27 ≈ 11.46×`).
   - Maximum FLINT vs `mpmath` relative discrepancy: `3.21744845184e-115` (`< 1e-110`).
   - Maximum FLINT certified ball radius: `8.41551211148e-118` (`< 1e-112`).
   - `6 / 6` witness assertions pass with `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.

---

## Combined `F41`–`F49` Coverage Status (`#21969` + Wave 2)

| Range | Wave 1 (`#21969`) | Wave 2 (this audit) | Coverage |
| --- | --- | --- | --- |
| **`F41`–`F49`** | `F41`, `F42`, `F44`, `F45`, `F48` (15-orbit `Cl(A_4^*)`), `F49` | `F43`, `F46`, `F47` (`qou-d0g7`) | **9 / 9 (`100%`) Stage-`T2` Lean + No-Go Obstructions** |
| **Remaining Open Seams** | `F33`, `F38` | `F31`, `F36`, `F26` | **Complete algebraic separation of open continuum/dynamical seams (`fake_retirements = 0`)** |
