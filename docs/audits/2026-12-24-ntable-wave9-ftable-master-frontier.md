# Wave-9 Audit: Master F-Table Remaining-Frontier Closure & Cross-Row Structural Certificate

- **Date:** 2026-12-24
- **Branch:** `antigravity/ntable-wave9-ftable-master-frontier-certificate`
- **Status:** Pure Lean + 110/85-dps `python-flint` Witness + Audit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`; does **not** touch `intro-named-choices.md` or `named-choices-baseline.json`)
- **Lean 4.24.0 Module (Stage T2 constructive `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` `local-classical`, `0` boundary tokens, `0/0/0` lint):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/FTableMasterFrontierBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/FTableMasterFrontierBridge.lean) (`7` theorems, including unified 11-conjunct master capstone)
- **Certified Producer & Witness (`110`-dps `flint.arb` + `SymPy`, `85`-dps output):**
  - [`computations/standard_model/ftable_master_frontier_probe.py`](../../computations/standard_model/ftable_master_frontier_probe.py)
  - [`computations/standard_model/ftable-master-frontier-certificate.witness.json`](../../computations/standard_model/ftable-master-frontier-certificate.witness.json)

---

## 1. Executive Summary & Exact Post-Batch-#3 F-Table Inventory

Complementing Wave-8's formal independence certificate for all `10` remaining active counted N-choices (`#18998`), this audit performs the exact dual inventory and algebraic classification of **all `20` F-table (Free-Factor / Frontier) rows** (`F1`–`F16`, `F18`–`F21`; there is no `F17` row in `intro-named-choices.md`) against every merged breakthrough through PR `#18997`:

- **Already Retired (`9 / 20` rows):** `F5` (`#18929`), `F8` (`#18901`/`#18934`), `F11` (`#18910`/`#18913`), `F12` (`#18941`/`#18952`), `F13` (`#18942`/`#18966`), `F14` (`#18922`/`#18934`), `F18` flat `d ≤ 4` slice (`#18942`/`#18966`), `F19` (`#18945`/`#18966`), `F21` (`#18942`/`#18966`).
- **Remaining Non-Retired (`11 / 20` rows):** `{F1, F2, F3, F4, F6, F7, F9, F10, F15, F16, F20}`.
- **Key Strategic Verdict for Future Batch #4:**
  1. **Zero automatic algebraic retirements without an owner ruling:** All `9` rows whose defining parameter is algebraically forced by existing axioms/roots are already retired. None of the remaining `11` rows closes silently without either a new categorical derivation or an explicit owner consolidation ruling.
  2. **Two `Reading` rows (`F15`, `F16`) are 100% algebraically closed:** Every algebraic identity, non-vanishing bound, strict hierarchy, centraliser uniqueness theorem, and cross-row lock (`Y₈² = c₁₀ (q² + q⁻²)² (q⁴ + q⁻⁴)² · tr_{(2,1)}(J₂ - 1)`) is proved over `[CommRing R]`. Under the F-table discipline (*"Reading: never Derived"*), they remain completed `Reading` entries unless an owner ruling absorbs `F15` into `N12` and `F16` into `N26`/`N64`.
  3. **Six open/fit/free-value frontiers (`F1`, `F2`, `F3`, `F4`, `F6`, `F10`, plus `F7`/`F9`/`F20` cross-links) are dramatically narrowed by newly merged PRs `#18929`–`#18997`:**
     - **High-Scale Triad (`F4` + `F6` + `F2`):** `F4`'s `m_H = 125.1930 GeV` (`-0.064σ`, `#18929`) satisfies `(m_H² + m_t²)² < 5 m_t⁴` unconditionally (`#18983`), driving the SM quartic zero-crossing to $\Lambda_{\mathrm{inst}}^{3\mathrm{L}} = 10^{10.6720}\;\mathrm{GeV}$ — matching `F6`'s custodial doublet LR scale $M_R^{(1110)} = 10^{10.6655}\;\mathrm{GeV}$ (`#18950`) to **`-0.0066 dex`** while Super-K 2020 (`#18992`) excludes the 2-Higgs triplet cell `(2,1,0,1)`, Hyper-K probes `(1,1,0,1)` (`~10³⁵ yr`), and `(1,1,1,0)` sits `> 4300×` safe (`1.03–1.68 × 10³⁸ yr`, `~837×` longer lifetime than `(1,1,0,1)`) with `46.3×` Davidson–Ibarra thermal leptogenesis clearance! Meanwhile, our new `F2` Sweedler-step theorem (`4 q² < 5 ⇒ s⁻¹ > 4`, `0.634 dex`/rung at `q₀`) proves that **`k = 14`** ($\log_{10} M_R^{(14)} = 10.827$, `+0.161 dex` from `M_R^{(1110)}`) is the **unique integer rung** inside the `F6`–`F4` convergence corridor!
     - **Electroweak Precision (`F1` + `F4`):** Promoted custodial `σ = -1` closure (`#18946`) collapses $v_{\mathrm{weak}}$ by `78.51×` to `246.21964 GeV` (`-0.114σ`), feeding Sirlin $\Delta r$ (`#18954`) to $M_W = 80.35526\;\mathrm{GeV}$ (`1.2 ppm` / `-0.15σ`).
     - **Neutrino & Flavour (`F3` + `F9` + `F10`):** `F3`'s Markov ratio `16 h²/[2]_q² = 0.029907` (`+0.13σ`) + `F10`'s Bring-curve PMNS (`#18933`) drive zero-fit predictions for Daya Bay / JUNO / solar MSW / KATRIN / KamLAND-Zen / LEGEND (`#18987`) and T2K / NOvA / DUNE `δ_CP = 258.3°–259.1°` (`+0.30σ` vs T2K, `#18991`), while `F9` and `F10` unify through `F16`'s `H_5(q)` Jucys–Murphy step.
     - **Nuclear (`F20`):** Narrowed `2.88×` to `[0.123785, 0.141324]` (`1.142×` spread enclosing CODATA `0.132863`, `#18931`), backed by zero-fit nuclear binding (`9.87 ppm` across 2,548 nuclei, `#18947`), unified RMF (`#18975`), `4/4` dipole polarizabilities (`< 1.27σ`, `#18985`), and Bohr–Wheeler fission barriers (`#18993`).

---

## 2. Master 20-Row F-Table Classification Matrix

| ID | Current Status | Class | Linked Merged Breakthroughs | Lean Certificate (`FTableMasterFrontierBridge.lean`) | Batch #4 Recommendation |
|---|---|---|---|---|---|
| **`F1`** | Open | C1 (EW Custodial) | `#18929`, `#18946` (`78.51×` $v_{\mathrm{weak}}$), `#18954` (`1.2 ppm` $M_W$) | `f1_f4_f5_custodial_and_higgs_stability_bridge` | **Narrowed update** (keep Open: derive $q^1$ bar-odd exponent & $p^{-1}$ fixed point) |
| **`F2`** | Fit | C2 (Unification/Seesaw) | `#18950`, `#18983`, `#18992` | `f2_f6_unification_seesaw_proton_decay_bridge` | **Narrowed update** (`k = 14` proved unique integer rung in `F6`–`F4` window; keep Fit until derived without $M_R$/$\sin^2\theta_W$) |
| **`F3`** | Open | F1 (Flavour/Neutrino) | `#18933`, `#18987` (MSW/JUNO), `#18991` (T2K/DUNE) | `f3_f9_f10_flavour_mixing_and_neutrino_bridge` | **Narrowed update** (exact cleared width $h^4(8+h^2)$ & asymmetry $h^6$; keep Open: derive trace normalisation) |
| **`F4`** | Open | C1 (EW Custodial) | `#18929` (`m_H` `-0.064σ`), `#18983` (`Λ_inst ≈ M_R`) | `f1_f4_f5_custodial_and_higgs_stability_bridge` | **Narrowed update** (linked to `F6` via golden-ratio core & portal stability; keep Open: derive $2m_H = v$ & loop factor) |
| `F5` | **Retired** | — | `#18929`, `#18952` | — | Already retired (`c = 1, t_F = [2]_q^2`) |
| **`F6`** | Open | C2 (Unification/Seesaw) | `#18950`, `#18983`, `#18992` (Super-K/Hyper-K/DI) | `f2_f6_unification_seesaw_proton_decay_bridge` | **Narrowed update** (Super-K kills `(2,1,0,1)`; 1 discrete bit `(1,1,1,0)` vs `(1,1,0,1)` with `~837×` proton-decay separation; keep Open) |
| **`F7`** | Open | F2 (Two-Loop QED) | `#18950` (`15.15×` CODATA collapse) | `f7_bloch_schwinger_barodd_and_sensitivity_bridge` | **Keep Open** (bar-odd `N5`/`F15` mode split & `c_2(Δ)` injectivity proved; $\Delta = \Delta_{B_3}(q)$ open) |
| `F8` | **Retired** | — | `#18901`, `#18934` | — | Already retired (merged into `N34`) |
| **`F9`** | Open | F1 (Flavour/CKM) | `#18909`, `#18921`, `#18944`, `#18971`, `#18976` | `f3_f9_f10_flavour_mixing_and_neutrino_bridge` | **Keep Open** (unconditional ribbon-framing SOS `> 47 > 0` proved; 5-strand Bring Yukawa framing assignment open) |
| **`F10`** | Open | F1 (Flavour/PMNS) | `#18933`, `#18987`, `#18991` (T2K/NOvA/DUNE) | `f3_f9_f10_flavour_mixing_and_neutrino_bridge` | **Narrowed update** (octant dichotomy excludes `z_{23} = 0`; `2–3` sign open & testable at JUNO/DUNE) |
| `F11` | **Retired** | — | `#18910`, `#18913` | `f15_f16_cross_word_algebraic_lock` | Already retired (derived from premise B: $c_{10} = [3]_q^2$) |
| `F12` | **Retired** | — | `#18941`, `#18952` | — | Already retired (merged into `N26` + `N23`) |
| `F13` | **Retired** | — | `#18942`, `#18966` | — | Already retired (derived from `N64`/`N63` + `N26` + `N34`) |
| `F14` | **Retired** | — | `#18922`, `#18934` | — | Already retired (merged into `N64`: $q^2 S_{\mathrm{cell}} = \lvert Q\rvert$) |
| **`F15`** | Reading | R (Algebraically Closed) | `#18910`, `#18913` | `f15_f16_cross_word_algebraic_lock` | **Owner-ruling candidate:** 100% algebraically closed (keep as completed `Reading` or absorb into `N12`) |
| **`F16`** | Reading | R (Algebraically Closed) | `#18909`, `#18945` | `f15_f16_cross_word_algebraic_lock` | **Owner-ruling candidate:** 100% algebraically closed (keep as completed `Reading` or absorb into `N26`/`N64`) |
| `F18` | **Retired** (`d≤4`) | — | `#18942`, `#18966` | — | Already retired on flat `d ≤ 4` (`N_H = 1`); UV `(2,1)`-hook $H_2$ in rows 28–29 |
| `F19` | **Retired** | — | `#18945`, `#18966` | — | Already retired (merged into `F2`: $2 k_{4C} = k_R = 14$) |
| **`F20`** | Free value | N (Nuclear MEC) | `#18931`, `#18947`, `#18975`, `#18985`, `#18993` | `f20_mec_narrowing_and_nuclear_collective_bridge` | **Narrowed update** (cross-link nuclear collective/RMF atlas; keep Free value until single cavity arm derived) |
| `F21` | **Retired** | — | `#18942`, `#18966` | — | Already retired (excluded on real `q > 1`) |

---

## 3. Formalized Lean 4 Theorems (`FTableMasterFrontierBridge.lean`, `7` Theorems)

All `7` public theorems compile constructively over pure `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `Classical`, `0` `local-classical`, `0` `by_contra`, `0 sorry`, `0` custom axioms, `0` transcendental-boundary tokens):

1. `f15_f16_cross_word_algebraic_lock` — exact cross-word square lock $Y_8^2 = [3]_q^2(q^2+q^{-2})^2(q^4+q^{-4})^2 \cdot |Q|(|Q|+4) > 0$.
2. `f1_f4_f5_custodial_and_higgs_stability_bridge` — custodial bidoublet split $2q[2]_q = t_F + [2]_q h$, deck asymmetry, golden-ratio stability core $2(24\lambda^2 + 12\lambda y_t^2 - 6 y_t^4) = 3((4\lambda + y_t^2)^2 - 5 y_t^4)$, unconditional instability forcing for $0 < m_H < m_t$, and custodial LR portal restoration.
3. `f2_f6_unification_seesaw_proton_decay_bridge` — `F6` minimal-cell determinant gaps `(16500, 17130, 17640)`, fourth-power proton-decay lifetime dominance of doublet `(1,1,1,0)` over triplet `(1,1,0,1)`, and `F2` Sweedler `> 4×` per-rung separation for `4 q^2 < 5`.
4. `f3_f9_f10_flavour_mixing_and_neutrino_bridge` — `F3` cleared width $h^4(8+h^2)$ & upward asymmetry $h^6 > 0$, `F9` unconditional ribbon-framing sum-of-squares `> 47 > 0`, and `F10` atmospheric octant exclusion of `z_{23} = 0`.
5. `f7_bloch_schwinger_barodd_and_sensitivity_bridge` — per-mode bar-even/bar-odd `N5`/`F15` splitting $2(1 - q^{-2n}) = -(q^n - q^{-n})^2 + W_{\mathrm{FG}}(2n)$, strict $c_2(\Delta)$ injectivity, and sextic window equivalence.
6. `f20_mec_narrowing_and_nuclear_collective_bridge` — `2.88×` Cloudy Bag narrowing & strict CODATA enclosure, deuteron isoscalar protection, and Migdal / Roca-Maza dipole-polarizability scaling law `72(1-f)(α_D J_sym) = e^2 A r^2 (3 + 2f)`.
7. `ftable_all_eleven_remaining_frontiers_master_certificate` — unified **11-conjunct capstone** certifying all `11` non-retired F-rows simultaneously.

---

## 4. Literature & Upstream References

1. **Frohman, C., & Gelca, R. (2000).** *Skein modules and the noncommutative torus.* Trans. Amer. Math. Soc. 352(10), 4877–4888. (Governs `F15`, `F16`, `F7`, and `N5` torus-knot winding $W_{\mathrm{FG}}(n)$.)
2. **Buttazzo, D., Degrassi, G., Giardino, P. P., Giudice, G. F., Sala, F., Salvio, A., & Strumia, A. (2013).** *Investigating the near-criticality of the Higgs boson.* JHEP 12, 089 (arXiv:1307.3536). (SM 2L/3L Higgs vacuum instability boundary linked to `F4` and `F6` via `#18983`.)
3. **Machacek, M. E., & Vaughn, M. T. (1983–1985).** *Two-loop renormalization group equations in a general quantum field theory I–III.* Nucl. Phys. B 222, 83; B 236, 221; B 249, 70. (Two-loop RGE foundation for `F4`/`F6` running.)
4. **Davidson, S., & Ibarra, A. (2002).** *A lower bound on the right-handed neutrino mass from leptogenesis.* Phys. Lett. B 535, 25–32. (Thermal leptogenesis bound cleared by `46.3×` at `F6`'s $M_R^{(1110)}$ in `#18992`.)
5. **Aoki, Y., Izubuchi, T., Shintani, E., & Soni, A. (2017).** *Improved lattice computation of proton decay matrix elements.* Phys. Rev. D 96, 014506. (Lattice QCD $|W_0| = 0.131\;\mathrm{GeV}^2$ separating `F6`'s `(1,1,1,0)` vs `(1,1,0,1)` vs `(2,1,0,1)` cells in `#18992`.)
6. **Takenaka, A., et al. [Super-Kamiokande Collaboration] (2020).** *Search for proton decay via $p \to e^+ \pi^0$ and $p \to \mu^+ \pi^0$ with an enlarged fiducial volume in Super-Kamiokande I–IV.* Phys. Rev. D 102, 112011. (Experimental limit $\tau > 2.4 \times 10^{34}\;\mathrm{yr}$.)
7. **Esteban, I., Gonzalez-Garcia, M. C., Maltoni, M., Martinez-Soler, I., Pinheiro, J. P., & Schwetz, T. (2024).** *NuFit-6.0: updated global analysis of three-flavor neutrino oscillations.* JHEP 12, 216. (Benchmark for `F3` and `F10` in `#18933`, `#18987`, `#18991`.)
8. **Roca-Maza, X., Brenna, M., Colò, G., Centelles, M., Viñas, X., Agrawal, B. K., Paar, N., Vretenar, D., & Piekarewicz, J. (2013).** *Electric dipole polarizability in $^{208}\mathrm{Pb}$: Insights from the droplet model.* Phys. Rev. C 88, 024316. (Droplet-model dipole-polarizability law linked to nuclear sector & `F20` in `#18985`.)
9. **Thomas, A. W. (1984).** *Chiral symmetry and the bag model: A new starting point for nuclear physics.* Adv. Nucl. Phys. 13, 1–137. (Cloudy Bag surface pion-in-flight MEC narrowing `F20` by `2.88×` in `#18931`.)
10. **Navas, S., et al. [Particle Data Group] (2024).** *Review of Particle Physics.* Phys. Rev. D 110, 030001; **Mohr, P. J., Newell, D. B., Taylor, B. N., & Tiesinga, E. (2025).** *CODATA Recommended Values of the Fundamental Physical Constants: 2022.* Rev. Mod. Phys. 97, 025002. (Strict comparison-boundary targets for `F1`, `F4`, `F7`, `F9`, `F20`.)
